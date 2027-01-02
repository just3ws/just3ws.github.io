#!/usr/bin/env ruby
# frozen_string_literal: true

# ---
# name: episode_workbench.rb
# domain: media
# role: Episode Semantic Dossier & Production Workbench CLI
# description: Manages structured episode dossiers (narrative, lexicon, human stories,
#   research attachments, workflow tasks) and compiles blended teleprompter
#   rundowns and local recording packages for OBS.
# usage: bin/pipeline media episode <list|show|compile|prepare|iterate|workshop|stage|validate|cue> [options]
# ---

require 'json'
require 'yaml'
require 'fileutils'
require 'optparse'
require 'erb'

class EpisodeWorkbench
  ROOT_DIR = File.expand_path('..', __dir__)
  EPISODES_DIR = File.join(ROOT_DIR, '_data', 'episodes')
  TEMPLATES_DIR = File.join(ROOT_DIR, 'bin', 'templates', 'teleprompter')
  SEQUENCE_PATH = File.join(ROOT_DIR, '_data', 'sound_above_sequence.json')
  TRANSCRIPTS_DIR = File.join(ROOT_DIR, '_data', 'transcripts')
  OVERLAY_STATE_PATH = File.join(ROOT_DIR, 'obs', 'overlays', 'overlay-state.json')

  def initialize
    FileUtils.mkdir_p(EPISODES_DIR)
    @sequence_data = load_sequence
  end

  def run(args = ARGV)
    command = args.shift || 'help'

    case command
    when 'list', 'status'
      list_episodes
    when 'init', 'scaffold'
      init_dossiers(args)
    when 'show', 'view'
      show_dossier(args.first)
    when 'compile', 'render', 'script'
      compile_episode(args)
    when 'prepare', 'package'
      prepare_episodes(args)
    when 'iterate', 'next'
      iterate_episode(args)
    when 'validate', 'audit'
      validate_dossiers
    when 'workshop'
      workshop_episode(args)
    when 'stage', 'rehearse'
      stage_episode(args)
    when 'cue'
      cue_episode(args.first)
    when 'help', '--help', '-h'
      print_help
    else
      warn "Unknown command: #{command}"
      print_help
      exit 1
    end
  end

  # Lists the archive dossiers with narrative completeness, human story status, and attachments
  def list_episodes
    puts '=================================================================='
    puts ' 🎙️ THE SOUND ABOVE: EPISODE SEMANTIC DOSSIERS'
    puts '=================================================================='
    printf "%-4s %-24s %-28s %-10s %-8s %s\n", 'EP', 'INTERVIEWEE', 'CONFERENCE', 'STATUS', 'STORIES', 'ATTACHMENTS'
    puts '------------------------------------------------------------------'

    episodes = @sequence_data['episodes'] || []
    pilot_dossier = load_dossier(0)
    if pilot_dossier
      p_status = pilot_dossier['status'] || 'scheduled'
      p_stories = pilot_dossier.dig('human_marginalia', 'host_recollections') ? pilot_dossier['human_marginalia']['host_recollections'].size : 0
      p_attach = pilot_dossier['research_attachments'] ? pilot_dossier['research_attachments'].size : 0
      p_badge = case p_status
                when 'published' then '[PUB]'
                when 'cued' then '[CUED]'
                when 'scheduled' then '[SCHED]'
                when 'workshop' then '[WORK]'
                else '[PLAN]'
                end
      printf "%02d   %-24s %-28s %-10s %-8s %s\n",
             0,
             pilot_dossier['interviewee'].to_s[0..22],
             "#{pilot_dossier['conference']} (#{pilot_dossier['year']})"[0..26],
             p_badge,
             "#{p_stories} note#{p_stories == 1 ? '' : 's'}",
             "#{p_attach} link#{p_attach == 1 ? '' : 's'}"
    end

    episodes.each do |ep|
      num = ep['number']
      dossier = load_dossier(num)

      status = dossier ? dossier['status'] : ep['status'] || 'planned'
      stories_count = dossier && dossier.dig('human_marginalia', 'host_recollections') ? dossier['human_marginalia']['host_recollections'].size : 0
      attach_count = dossier && dossier['research_attachments'] ? dossier['research_attachments'].size : 0

      interviewee = ep['interviewee'].to_s[0..22]
      conf = "#{ep['conference']} (#{ep['year']})"[0..26]

      status_badge = case status
                     when 'published' then '[PUB]'
                     when 'cued' then '[CUED]'
                     when 'scheduled' then '[SCHED]'
                     when 'workshop' then '[WORK]'
                     else '[PLAN]'
                     end

      printf "%02d   %-24s %-28s %-10s %-8s %s\n",
             num,
             interviewee,
             conf,
             status_badge,
             "#{stories_count} note#{stories_count == 1 ? '' : 's'}",
             "#{attach_count} link#{attach_count == 1 ? '' : 's'}"
    end

    codas = @sequence_data['codas'] || []
    codas.each_with_index do |coda, idx|
      num = 35 + idx + 1
      dossier = load_dossier(num)
      status = dossier ? dossier['status'] : coda['status'] || 'planned'
      stories_count = dossier && dossier.dig('human_marginalia', 'host_recollections') ? dossier['human_marginalia']['host_recollections'].size : 0
      attach_count = dossier && dossier['research_attachments'] ? dossier['research_attachments'].size : 0

      interviewee = coda['interviewee'].to_s[0..22]
      conf = "#{coda['conference']} (#{coda['year']})"[0..26]

      status_badge = case status
                     when 'published' then '[PUB]'
                     when 'cued' then '[CUED]'
                     when 'scheduled' then '[SCHED]'
                     when 'workshop' then '[WORK]'
                     else '[PLAN]'
                     end

      printf "%02d   %-24s %-28s %-10s %-8s %s\n",
             num,
             interviewee,
             conf,
             status_badge,
             "#{stories_count} note#{stories_count == 1 ? '' : 's'}",
             "#{attach_count} link#{attach_count == 1 ? '' : 's'}"
    end
    puts '=================================================================='
    puts "Archive catalog: #{episodes.size} interview records and #{codas.size} possible codas."

    wb_files = Dir.glob(File.join(EPISODES_DIR, 'workbench-*.yml')).sort
    if wb_files.any?
      puts ''
      puts ' 🎬 STUDIO WORKBENCH & PANORAMIC VIEW ITERATIONS'
      puts '------------------------------------------------------------------'
      printf "%-46s %-14s %-12s %s\n", 'WORKBENCH KEY', 'STATUS', 'DATE', 'ITERATES ON'
      puts '------------------------------------------------------------------'
      wb_files.each do |wf|
        wd = YAML.safe_load(File.read(wf), permitted_classes: [Date, Time], aliases: true) || {}
        wkey = File.basename(wf, '.yml')
        wdate = wd['recorded_date'] || wd['scheduled_date'] || wd['year'] || ''
        printf "%-46s %-14s %-12s %s\n",
               wkey,
               "[#{wd['status'] || 'draft'}]",
               wdate.to_s[0..10],
               (wd['iterates_on'] || '(root)').to_s
      end
    end

    puts "Season One working target: 17 interviews. The archive list is not a release commitment."
    puts "Run `bin/episode_workbench.rb show <ep_or_slug>` to inspect an episode dossier."
    puts "Run `bin/episode_workbench.rb compile <ep_or_slug>` to generate a teleprompter rundown."
    puts "Run `bin/episode_workbench.rb prepare <ep_or_slug> [<ep> ...]` to create scripts and Textream files."
    puts "Run `bin/episode_workbench.rb iterate <prev> --slug <slug>` to scaffold a recursive successor."
    puts "Run `bin/episode_workbench.rb stage <ep>` to verify in staging mode."
    puts '=================================================================='
  end

  # Scaffolds or initializes episode dossiers from sequence manifest
  def init_dossiers(args)
    target = args.first
    episodes = @sequence_data['episodes'] || []

    if target && target != '--all'
      num = target.to_i
      ep = episodes.find { |e| e['number'] == num }
      if ep
        init_single_dossier(ep, overwrite: args.include?('--force'))
      else
        warn "Error: Episode #{num} not found in sequence manifest."
      end
    else
      episodes.each do |ep|
        init_single_dossier(ep, overwrite: args.include?('--force'))
      end
      puts "Successfully initialized dossiers in #{EPISODES_DIR}."
    end
  end

  # Displays the detailed semantic dossier for a given episode or workbench key
  def show_dossier(target)
    unless target
      warn 'Usage: bin/episode_workbench.rb show <episode_number_or_workbench_slug>'
      exit 1
    end

    key, dossier, _num = resolve_dossier_target(target)

    unless dossier
      warn "Error: Episode #{target} not found."
      exit 1
    end

    header_label = dossier['episode'] ? "EPISODE #{dossier['episode']}" : key.upcase
    puts '=================================================================='
    puts " 📜 SEMANTIC DOSSIER: #{header_label}: #{dossier['title']}"
    puts '=================================================================='
    puts "Interviewee: #{dossier['interviewee']} (#{dossier['conference']}, #{dossier['year']})"
    puts "Era:         #{dossier['era_name']}"
    puts "Status:      #{dossier['status']}"
    puts "Target Date: #{dossier['recorded_date'] || dossier['scheduled_date'] || dossier['target_broadcast_date'] || 'Unscheduled'}"
    puts "Iterates On: #{dossier['iterates_on']}" if dossier['iterates_on']
    puts '------------------------------------------------------------------'
    puts '📖 NARRATIVE ANATOMY'
    puts "  Theme:        #{dossier.dig('narrative', 'theme')}"
    puts "  Tone:         #{dossier.dig('narrative', 'tone')}"
    puts "  Topic:        #{dossier.dig('narrative', 'topic')}"
    puts "  Core Inquiry: #{dossier.dig('narrative', 'core_inquiry')}"
    puts "  Modern Echo:  #{dossier.dig('narrative', 'ai_era_parallel')}"
    puts '------------------------------------------------------------------'
    puts '🏷️ SEMANTIC LEXICON'
    concepts = dossier.dig('lexicon', 'key_concepts') || []
    triggers = dossier.dig('lexicon', 'trigger_words') || []
    puts "  Key Concepts:  #{concepts.join(', ')}"
    puts "  Trigger Words: #{triggers.join(', ')}"
    puts '------------------------------------------------------------------'
    puts '📝 HUMAN MARGINALIA & RECOLLECTIONS'
    stories = dossier.dig('human_marginalia', 'host_recollections') || []
    if stories.empty?
      puts '  (No personal stories added yet. Edit file to add memories/reflections.)'
    else
      stories.each_with_index do |s, idx|
        puts "  [#{idx + 1}] #{s['scene']}: #{s['story']}"
      end
    end
    prompts = dossier.dig('human_marginalia', 'workshop_prompts') || []
    if prompts.any?
      puts '  Workshop Prompts:'
      prompts.each { |p| puts "    • #{p}" }
    end
    puts '------------------------------------------------------------------'
    puts '📎 RESEARCH ATTACHMENTS & CITATIONS'
    attachments = dossier['research_attachments'] || []
    if attachments.empty?
      puts '  (No research attachments linked yet.)'
    else
      attachments.each do |att|
        puts "  • [#{att['type']}] #{att['title']}: #{att['url'] || att['path']}"
      end
    end
    puts '=================================================================='
  end

  # Compiles the blended 6-act teleprompter script
  def compile_episode(args)
    target = args.first
    unless target
      warn 'Usage: bin/episode_workbench.rb compile <episode_number_or_workbench_slug> [--markdown|--json]'
      exit 1
    end

    key, dossier, _num = resolve_dossier_target(target)
    format = args.include?('--json') ? :json : (args.include?('--markdown') ? :markdown : :text)

    unless dossier
      warn "Error: Episode #{target} not found."
      exit 1
    end

    rundown = generate_rundown(dossier, fallback_key: key)

    case format
    when :json
      puts JSON.pretty_generate(rundown)
    when :markdown
      output_markdown_rundown(rundown)
    else
      output_text_rundown(rundown)
    end
  end

  # Creates a complete local script package for one or more episode or workbench dossiers.
  # Existing packages are preserved unless --force is supplied.
  def prepare_episodes(args)
    default_out = File.join(ROOT_DIR, 'obs', 'teleprompter', 'prepared')
    options = { force: false, cue: false, output_dir: default_out, custom_output_dir: false }
    parser = OptionParser.new do |opts|
      opts.banner = 'Usage: bin/episode_workbench.rb prepare <N_or_slug> [...] [options]'
      opts.on('--all', 'Prepare every numbered episode dossier') { options[:all] = true }
      opts.on('--force', 'Replace existing generated script packages') { options[:force] = true }
      opts.on('--cue', 'Cue the single prepared episode in OBS after generating its package') { options[:cue] = true }
      opts.on('--output-dir PATH', 'Write packages under PATH instead of obs/teleprompter/prepared') do |path|
        options[:output_dir] = File.expand_path(path)
        options[:custom_output_dir] = true
      end
      opts.on('-h', '--help', 'Show preparation options') do
        puts opts
        exit 0
      end
    end

    targets = parser.parse(args)
    if options[:all]
      if targets.any?
        warn 'Use --all by itself, without episode numbers.'
        exit 1
      end
      targets = Dir.glob(File.join(EPISODES_DIR, 'episode-*.yml')).filter_map do |path|
        File.basename(path, '.yml')[/\Aepisode-(\d+)\z/, 1]&.to_i
      end.sort
    end

    if targets.empty?
      warn parser
      exit 1
    end

    resolved_targets = targets.uniq.map do |target|
      key, dossier, num = resolve_dossier_target(target)
      unless dossier
        warn "Episode #{target.inspect} was not found in the archive dossiers or sequence manifest."
        exit 1
      end
      [key, dossier, num]
    end

    if options[:cue] && resolved_targets.size != 1
      warn '--cue can only be used when preparing one episode because OBS has one active episode cue.'
      exit 1
    end

    packages = resolved_targets.map do |key, dossier, number|
      rundown = generate_rundown(dossier, fallback_key: key)
      custom_scripts = dossier['teleprompter_script'] || {}
      pages = rundown[:acts].map do |act|
        custom_act = custom_scripts["act_#{act[:act_number]}"].to_s
        custom_act.strip.empty? ? act[:teleprompter_script] : custom_act
      end
      if number
        package_dir = File.join(options[:output_dir], format('episode-%02d', number))
        md_path = File.join(package_dir, 'script.md')
        textream_path = File.join(package_dir, 'episode.textream')
      else
        teleprompter_root = options[:custom_output_dir] ? options[:output_dir] : File.join(ROOT_DIR, 'obs', 'teleprompter')
        md_path = File.join(teleprompter_root, "#{key}-rundown.md")
        textream_path = File.join(teleprompter_root, "#{key}.textream")
      end
      files = [md_path, textream_path]
      existing = files.select { |path| File.exist?(path) }
      if existing.any? && !options[:force]
        warn "#{key} package already exists. Use --force to replace it."
        exit 1
      end
      if pages.size != 6 || pages.any? { |page| page.to_s.strip.empty? }
        warn "#{key} did not produce six non-empty script acts."
        exit 1
      end

      { key: key, number: number, rundown: rundown, pages: pages, md_path: md_path, textream_path: textream_path }
    end

    packages.each do |package|
      FileUtils.mkdir_p(File.dirname(package[:md_path]))
      File.write(package[:md_path], markdown_rundown(package[:rundown]))
      File.write(package[:textream_path], JSON.pretty_generate(package[:pages]) + "\n")
      label = package[:number] ? "Episode #{package[:number]}" : package[:key]
      puts "Prepared #{label}: #{package[:rundown][:title]}"
      puts "  Script:   #{package[:md_path]}"
      puts "  Textream: #{package[:textream_path]}"
    end

    return unless options[:cue]

    first_key, _, first_num = resolved_targets.first
    if first_num
      success = system(File.join(ROOT_DIR, 'bin', 'broadcast'), '--rewatch', first_num.to_s)
      exit 1 unless success
    else
      cue_episode(first_key)
    end
  end

  # Recursively scaffolds a successor Studio Workbench / Panoramic View dossier from a previous episode
  def iterate_episode(args)
    options = { slug: nil, title: nil, date: Date.today.next_day.iso8601, force: false, episodes_dir: EPISODES_DIR, teleprompter_dir: File.join(ROOT_DIR, 'obs', 'teleprompter') }
    parser = OptionParser.new do |opts|
      opts.banner = 'Usage: bin/episode_workbench.rb iterate <prev_ep_or_slug> --slug <new_slug> [options]'
      opts.on('--slug SLUG', 'Required slug for the new successor episode (writes workbench-<slug>.yml)') { |v| options[:slug] = v.strip }
      opts.on('--title TITLE', 'Episode title') { |v| options[:title] = v.strip }
      opts.on('--date YYYY-MM-DD', 'Scheduled recording date (defaults to tomorrow)') { |v| options[:date] = v.strip }
      opts.on('--episodes-dir PATH', 'Write YAML dossier under PATH (for testing)') { |v| options[:episodes_dir] = File.expand_path(v) }
      opts.on('--teleprompter-dir PATH', 'Write rundown/Textream/OBS run sheet under PATH') { |v| options[:teleprompter_dir] = File.expand_path(v) }
      opts.on('--force', 'Overwrite existing successor dossier and prompter files') { options[:force] = true }
      opts.on('-h', '--help', 'Show iterate options') { puts opts; exit 0 }
    end

    rest = parser.parse(args)
    prev_target = rest.first
    unless prev_target && options[:slug] && !options[:slug].empty?
      warn parser
      exit 1
    end

    prev_key, prev_dossier, prev_num = resolve_dossier_target(prev_target)
    unless prev_dossier
      warn "Error: Preceding episode #{prev_target} not found."
      exit 1
    end

    clean_slug = options[:slug].sub(/\Aworkbench-/, '')
    wb_key = "workbench-#{clean_slug}"
    dossier_out = File.join(options[:episodes_dir], "#{wb_key}.yml")
    if File.exist?(dossier_out) && !options[:force]
      warn "Successor dossier already exists: #{dossier_out}. Use --force to overwrite."
      exit 1
    end

    prev_url = prev_num ? "/series/the-sound-above/episode-#{format('%02d', prev_num)}/" : "/series/studio-workbench/#{prev_dossier['slug'] || prev_key.sub(/\Aworkbench-/, '')}/"
    prev_video_id = (prev_dossier['recorded_video_id'] || prev_dossier['youtube_video_id']).to_s
    prev_video_url = prev_dossier['recorded_video_url'].to_s
    prev_video_url = "https://youtu.be/#{prev_video_id}" if prev_video_url.empty? && !prev_video_id.empty?

    title = options[:title] || "#{prev_dossier['title']} (Next Iteration)"
    year = Integer(options[:date][0, 4], 10) rescue Date.today.year
    related = ([prev_key] + Array(prev_dossier['related_episodes'])).uniq
    concepts = Array(prev_dossier['concepts']).uniq
    key_concepts = Array(prev_dossier.dig('lexicon', 'key_concepts')).uniq

    successor = {
      'workbench_slug' => wb_key,
      'series' => prev_dossier['series'] || 'Panoramic View',
      'title' => title,
      'status' => 'in_production',
      'scheduled_date' => options[:date],
      'iterates_on' => prev_key,
      'interviewee' => prev_dossier['interviewee'] || 'Mike Hall (Host Iteration & Reaction Watch)',
      'conference' => 'Studio Workbench · Recursive Iteration',
      'year' => year,
      'location' => prev_dossier['location'] || 'Crystal Lake, IL',
      'slug' => clean_slug,
      'related_episodes' => related,
      'era_id' => prev_dossier['era_id'] || 'observable-control-plane',
      'era_name' => prev_dossier['era_name'] || 'The AI Horizon & The Observable Control Plane',
      'youtube_broadcast_id' => '',
      'youtube_video_id' => '',
      'recorded_video_id' => '',
      'recorded_video_url' => '',
      'source_video_id' => prev_video_id,
      'source_video_url' => prev_video_url.empty? ? prev_url : prev_video_url,
      'concepts' => concepts,
      'recording_goal' => "Iterate directly on #{prev_key}: harvest what surfaced in the prior recording's spoken transcript, isolate refined concepts, pair them with verified reaction watches and visual models, and leave clean ground for the next session.",
      'audience' => prev_dossier['audience'] || 'Engineers, operators, product partners, and AI collaborators building shared system understanding.',
      'key_claim' => "Each recorded iteration converts implicit habits from the prior session into inspectable words, reaction-watch evidence, and visual models that anchor both human teams and AI sessions.",
      'narrative' => {
        'theme' => prev_dossier.dig('narrative', 'theme') || title,
        'tone' => 'Reflective, plainspoken, honest, and candid in reaction',
        'topic' => "#{options[:date]} iteration continuing #{prev_dossier['title']}",
        'plot_arc' => {
          'inciting_incident' => "Review what surfaced unscripted in #{prev_key} and check where terminology or visual intuition still left gaps.",
          'rising_action' => 'Reiterate core concepts from the prior session, then inspect verified articles and archive interview clips in isolation.',
          'climax' => 'Walk concrete diagrams, interactive perspectives, or terminal proofs showing where hidden gaps live.',
          'resolution' => 'Refine the working conceptual scaffolding for both human teams and AI collaborators, leaving hooks for the next iteration.'
        },
        'core_inquiry' => "What surfaced in #{prev_dossier['title']} that needs clearer examples, visual angles, and reaction watches today?",
        'chicago_context' => prev_dossier.dig('narrative', 'chicago_context') || 'Studio Workbench iteration connecting historical software craftsmanship interviews with modern system cartography.',
        'ai_era_parallel' => prev_dossier.dig('narrative', 'ai_era_parallel') || 'Recursive conceptual clarity keeps AI collaborators grounded in the exact actor paths and decision intersections discovered in prior sessions.'
      },
      'guardrails' => [
        "Start by reiterating insights that genuinely surfaced in #{prev_key} rather than inventing fake continuity.",
        'Isolate each discrete concept with a primary article, interview clip, or inspectable diagram before tying them together.',
        'Verify every quote, URL, and timestamp against hosted site files before recording.'
      ],
      'lexicon' => {
        'key_concepts' => key_concepts,
        'trigger_words' => Array(prev_dossier.dig('lexicon', 'trigger_words')),
        'hashtags' => Array(prev_dossier.dig('lexicon', 'hashtags'))
      },
      'human_marginalia' => {
        'host_recollections' => [],
        'workshop_prompts' => [
          "Harvest 3-5 spoken breakthroughs from #{prev_key}'s finished transcript before finalizing Act 1.",
          'Select 1 hosted article and 1 interview clip per isolated concept for Acts 2-5.',
          'Capture one clear next-step question in Act 6 for the following recording.'
        ]
      },
      'research_attachments' => [
        {
          'title' => "Preceding Iteration (#{prev_key}): #{prev_dossier['title']}",
          'type' => 'episode',
          'url' => prev_url
        }
      ],
      'workflow_tasks' => {
        'human' => [
          { 'task' => "Mine #{prev_key} transcript for unscripted discoveries and open questions", 'status' => 'pending' },
          { 'task' => 'Attach reaction-watch articles, interview clips, and interactive diagrams', 'status' => 'pending' },
          { 'task' => "Record #{options[:date]} iteration and wire recorded_video_id back into #{wb_key}.yml", 'status' => 'pending' }
        ]
      },
      'teleprompter_script' => {
        'act_1' => "[SCENE: Full camera]\nToday I am building directly on what surfaced in the preceding session (#{prev_dossier['title']}). Before adding anything new, let me reiterate the practical handles that emerged live last time.",
        'act_2' => "[SCENE: Split Screen / Reaction]\nLet me take the first isolated concept from last session and put it alongside a concrete article and interview passage from the archive.",
        'act_3' => "[SCENE: Reaction - Video Focus]\nNext, look closely at where decisions intersect across real teams and tools when perspectives stay fragmented.",
        'act_4' => "[SCENE: Split Screen - Visual Lab]\nLet's inspect the same system or visual artifact from two competing angles so the hidden assumptions and negative space show up cleanly.",
        'act_5' => "[SCENE: Reaction - Video & Article]\nNow connect those viewing angles back to survivorship bias and what dashboards leave unspoken in production.",
        'act_6' => "[SCENE: Full camera]\nThis is one more recursive step pulling lived habits into clear shared handles for human teams and AI collaborators. I'll link every source and leave open questions for the next session."
      }
    }

    FileUtils.mkdir_p(options[:episodes_dir])
    yaml_out = YAML.dump(successor).gsub("\u2014", ' - ')
    File.write(dossier_out, yaml_out)

    FileUtils.mkdir_p(options[:teleprompter_dir])
    rundown = generate_rundown(successor, fallback_key: wb_key)
    pages = rundown[:acts].map { |act| successor.dig('teleprompter_script', "act_#{act[:act_number]}").to_s }
    md_out = File.join(options[:teleprompter_dir], "#{wb_key}-rundown.md")
    textream_out = File.join(options[:teleprompter_dir], "#{wb_key}.textream")
    run_sheet_out = File.join(options[:teleprompter_dir], "#{wb_key}-obs-run-sheet.md")

    File.write(md_out, markdown_rundown(rundown))
    File.write(textream_out, JSON.pretty_generate(pages) + "\n")
    if options[:force] || !File.exist?(run_sheet_out)
      run_sheet = <<~MD
        # #{title} OBS Run Sheet

        - **Working title:** #{title}
        - **Scheduled date:** #{options[:date]}
        - **Iterates on:** `#{prev_key}`
        - **Companion dossier:** `_data/episodes/#{wb_key}.yml`

        ## Prepare OBS

        1. Run `./bin/broadcast --preflight` and verify `iTerm2` and active overlay state.
        2. Open `/obs/cockpit/?ep=#{wb_key}` in Chromium (`The Sound Above` studio profile).
        3. Cue reaction-watch articles and interview videos in Chromium and check `Video Application Audio (Chromium)`.
        4. After recording, stage via `bin/stage_workbench` and wire `recorded_video_id` back into `_data/episodes/#{wb_key}.yml`.
      MD
      File.write(run_sheet_out, run_sheet)
    end

    puts "Scaffolded recursive iteration #{wb_key} from #{prev_key}:"
    puts "  Dossier:   #{dossier_out}"
    puts "  Rundown:   #{md_out}"
    puts "  Textream:  #{textream_out}"
    puts "  Run Sheet: #{run_sheet_out}"
  end

  # Validates all dossiers against schemas and invariants (e.g. zero em dashes)
  def validate_dossiers
    puts '=================================================================='
    puts ' 🔍 VALIDATING EPISODE SEMANTIC DOSSIERS'
    puts '=================================================================='

    violations = []
    em_dash_violations = []
    dossier_files = Dir.glob(File.join(EPISODES_DIR, 'episode-*.yml')).sort

    if dossier_files.empty?
      puts '[WARN] No dossier files found in _data/episodes/. Run `bin/episode_workbench.rb init`.'
      return
    end

    dossier_files.each do |f|
      content = File.read(f)
      rel_path = f.sub("#{ROOT_DIR}/", '')

      if content.include?("\u2014") || content.match?(/ -- /)
        em_dash_violations << rel_path
      end

      data = YAML.safe_load(content, permitted_classes: [Date, Time], aliases: true) rescue nil
      unless data && data.is_a?(Hash)
        violations << "#{rel_path}: Invalid YAML formatting"
        next
      end

      # Required top-level fields
      %w[episode title interviewee conference era_name narrative].each do |req|
        violations << "#{rel_path}: Missing required field '#{req}'" unless data[req]
      end
    end

    if em_dash_violations.any?
      puts "[FAIL] Em-dash violations found in: #{em_dash_violations.join(', ')}"
    else
      puts "[PASS] 100% em-dash clean across all #{dossier_files.size} episode dossiers."
    end

    if violations.any?
      puts "[FAIL] Schema validation issues:"
      violations.each { |v| puts "  • #{v}" }
    else
      puts "[PASS] All #{dossier_files.size} episode dossiers conform to semantic schema."
    end

    wb_files = Dir.glob(File.join(EPISODES_DIR, 'workbench-*.yml')).sort
    wb_violations = []
    wb_em_dash = []
    wb_files.each do |wf|
      content = File.read(wf)
      rel_path = wf.sub("#{ROOT_DIR}/", '')
      wb_em_dash << rel_path if content.include?("\u2014") || content.match?(/ -- /) || content.include?('&mdash;')
      data = YAML.safe_load(content, permitted_classes: [Date, Time], aliases: true) rescue nil
      unless data && data.is_a?(Hash)
        wb_violations << "#{rel_path}: Invalid YAML formatting"
        next
      end
      %w[series title slug narrative].each do |req|
        wb_violations << "#{rel_path}: Missing required field '#{req}'" unless data[req]
      end
    end

    if wb_em_dash.any?
      puts "[FAIL] Em-dash violations in workbench dossiers: #{wb_em_dash.join(', ')}"
    elsif wb_violations.any?
      puts "[FAIL] Workbench schema validation issues:"
      wb_violations.each { |v| puts "  • #{v}" }
    else
      puts "[PASS] All #{wb_files.size} workbench dossiers conform to workbench schema and zero em-dash rules."
    end
    puts '=================================================================='

    exit 1 if em_dash_violations.any? || violations.any? || wb_em_dash.any? || wb_violations.any?
  end

  # Cues the episode or workbench session into OBS overlay state
  def cue_episode(target)
    unless target
      warn 'Usage: bin/episode_workbench.rb cue <episode_number_or_workbench_slug>'
      exit 1
    end

    key, dossier, num = resolve_dossier_target(target)
    unless dossier
      warn "Error: Episode #{target} not found."
      exit 1
    end

    if File.exist?(OVERLAY_STATE_PATH)
      state = JSON.parse(File.read(OVERLAY_STATE_PATH))
      if num
        state['active_archetype'] = 'THE_SOUND_ABOVE'
        state['active_series'] = 'The Sound Above'
        state['stream_title'] = "Episode #{dossier['episode']}: #{dossier['title']}"
        state['sound_above_episode'] = dossier['episode']
        state['episode'] ||= {}
        state['episode']['number'] = dossier['episode']
      else
        state['active_archetype'] = 'STUDIO_WORKBENCH'
        state['active_series'] = dossier['series'] || 'Studio Workbench'
        state['stream_title'] = dossier['title']
        state['episode'] ||= {}
        state['episode']['number'] = state['episode']['number'] || 38
      end
      state['interviewee_name'] = dossier['interviewee']
      state['conference_name'] = "#{dossier['conference']} (#{dossier['year']})"
      state['interview_topic'] = dossier.dig('narrative', 'theme') || dossier['title']
      state['sound_above_prompt'] = dossier.dig('narrative', 'core_inquiry') || ''
      state['sound_above_movement'] = dossier['era_name']
      state['episode']['title'] = dossier['title']
      state['episode']['interviewee'] = dossier['interviewee']
      state['episode']['conference'] = dossier['conference']
      state['episode']['year'] = dossier['year']
      state['episode']['movement'] = dossier['era_name']
      state['episode']['era_name'] = dossier['era_name']

      File.write(OVERLAY_STATE_PATH, JSON.pretty_generate(state) + "\n")
      puts "Successfully cued #{num ? "Episode #{num}" : key} into OBS overlay state (#{OVERLAY_STATE_PATH})."
    else
      warn "Overlay state not found at #{OVERLAY_STATE_PATH}."
    end
  end

  # Workshops an episode with custom prompt guidance and re-evaluates teleprompter copy
  def workshop_episode(args)
    target = args.first
    unless target
      warn 'Usage: bin/episode_workbench.rb workshop <episode_number> [--prompt "..." | --regenerate]'
      exit 1
    end

    num = target.to_i
    dossier = load_or_build_dossier(num)
    unless dossier
      warn "Error: Episode #{num} not found."
      exit 1
    end

    prompt_idx = args.index('--prompt')
    if prompt_idx && args[prompt_idx + 1]
      new_prompt = args[prompt_idx + 1]
      dossier['human_marginalia'] ||= {}
      dossier['human_marginalia']['workshop_prompts'] ||= []
      unless dossier['human_marginalia']['workshop_prompts'].include?(new_prompt)
        dossier['human_marginalia']['workshop_prompts'] << new_prompt
      end
      puts "Added workshop prompt to Episode #{num}: \"#{new_prompt}\""
    end

    # Save updated dossier preserving all recollections and attachments
    path = dossier_path(num)
    yaml_str = YAML.dump(dossier).gsub("\u2014", ' - ')
    File.write(path, yaml_str)

    # Recompile rundown
    rundown = generate_rundown(dossier)
    puts '=================================================================='
    puts " 🛠️ WORKSHOP REGENERATED: EPISODE #{num} TELEPROMPTER RUNDOWN"
    puts '=================================================================='
    output_text_rundown(rundown)
  end

  # Exercises the staging and rehearsal workflow for an episode
  def stage_episode(args)
    require_relative 'stage_episode_workflow'
    StageEpisodeWorkflow.new.run(args)
  end

  private

  def resolve_dossier_target(target)
    raw = target.to_s.strip
    if raw.match?(/\A\d+\z/)
      num = Integer(raw, 10)
      return [format('episode-%02d', num), load_or_build_dossier(num), num]
    end

    candidates = [raw]
    candidates << "workbench-#{raw}" unless raw.start_with?('workbench-')
    candidates.each do |key|
      path = File.join(EPISODES_DIR, "#{key}.yml")
      next unless File.exist?(path)

      data = YAML.safe_load(File.read(path), permitted_classes: [Date, Time], aliases: true)
      return [key, data, nil]
    end

    [raw, nil, nil]
  end

  def load_sequence
    unless File.exist?(SEQUENCE_PATH)
      warn "Sequence manifest missing at #{SEQUENCE_PATH}"
      return { 'episodes' => [] }
    end
    JSON.parse(File.read(SEQUENCE_PATH))
  end

  def dossier_path(episode_num)
    formatted = sprintf('%02d', episode_num.to_i)
    File.join(EPISODES_DIR, "episode-#{formatted}.yml")
  end

  def load_dossier(episode_num)
    path = dossier_path(episode_num)
    return nil unless File.exist?(path)

    YAML.safe_load(File.read(path), permitted_classes: [Date, Time], aliases: true)
  end

  def load_or_build_dossier(episode_num)
    dossier = load_dossier(episode_num)
    return dossier if dossier

    episodes = @sequence_data['episodes'] || []
    ep = episodes.find { |e| e['number'] == episode_num }
    return nil unless ep

    build_default_dossier(ep)
  end

  def build_default_dossier(ep)
    num = ep['number']
    formatted = sprintf('%02d', num)

    {
      'episode' => num,
      'series' => 'The Sound Above',
      'title' => ep['title'],
      'status' => ep['status'] || 'planned',
      'interviewee' => ep['interviewee'],
      'conference' => ep['conference'],
      'year' => ep['year'],
      'location' => ep['location'],
      'slug' => ep['slug'],
      'era_id' => ep['era_id'],
      'era_name' => ep['era_name'],
      'youtube_video_id' => ep['resolved_youtube_id'] || ep['youtube_video_id'],
      'narrative' => {
        'theme' => derive_theme(ep),
        'tone' => 'Plainspoken, curious, and grounded in the source',
        'topic' => ep['title'],
        'plot_arc' => {
          'inciting_incident' => "The technical context and friction in #{ep['year']}",
          'rising_action' => 'The grassroots gathering or breakthrough hallway discussion',
          'climax' => 'The core insight or shift in engineering discipline',
          'resolution' => 'The lasting influence on software craft and practice'
        },
        'core_inquiry' => ep['sound_above_inquiry'],
        'chicago_context' => ep['chicago_context'],
        'ai_era_parallel' => ep['ai_era_parallel']
      },
      'lexicon' => {
        'key_concepts' => derive_concepts(ep),
        'trigger_words' => [ep['interviewee'].split.last, ep['conference'].split.first, 'Craftsmanship'].compact,
        'hashtags' => ['#SoftwareCraftsmanship', '#TheSoundAbove', '#TechnicalRewatch', '#SystemCartography']
      },
      'human_marginalia' => {
        'host_recollections' => [],
        'workshop_prompts' => [
          'What moment from the recording is worth revisiting?',
          'What context does a viewer need to understand it?',
          'Is there a present-day connection that follows naturally?'
        ]
      },
      'research_attachments' => [
        {
          'title' => "#{ep['interviewee']} Interview Profile",
          'type' => 'site_archive_page',
          'url' => "https://just3ws.com/interviews/#{ep['slug']}/"
        }
      ],
      'workflow_tasks' => {
        'human' => [
          { 'task' => 'Check the episode against the source recording', 'status' => 'pending' },
          { 'task' => 'Prepare and rehearse the OBS recording', 'status' => 'pending' }
        ]
      }
    }
  end

  def derive_theme(ep)
    inquiry = ep['sound_above_inquiry'].to_s
    if inquiry.include?('monolith') || inquiry.include?('enterprise')
      'Practical Autonomy, Open Tools & Grassroots Craftsmanship'
    elsif inquiry.include?('apprenticeship') || inquiry.include?('mentor')
      'Apprenticeship, Deliberate Practice & Engineering Lineage'
    elsif inquiry.include?('hospitality') || inquiry.include?('community')
      'Community Hospitality & Radical Practitioner Inclusion'
    elsif inquiry.include?('testing') || inquiry.include?('feedback')
      'Sub-Second Feedback Loops & The Discipline of Testing'
    elsif inquiry.include?('simplicity') || inquiry.include?('architecture')
      'Deconstructing Complexity & Architectures of Simplicity'
    else
      ep['title']
    end
  end

  def derive_concepts(ep)
    concepts = ['Software Craftsmanship', ep['era_name']]
    inquiry = ep['sound_above_inquiry'].to_s.downcase
    concepts << 'Deliberate Practice' if inquiry.include?('practice') || inquiry.include?('kata')
    concepts << 'Apprenticeship' if inquiry.include?('apprenticeship') || inquiry.include?('mentor')
    concepts << 'Sub-Second Feedback' if inquiry.include?('feedback') || inquiry.include?('test')
    concepts << 'Simplicity' if inquiry.include?('simple') || inquiry.include?('complexity')
    concepts << 'Community Hospitality' if inquiry.include?('community') || inquiry.include?('hospitality')
    concepts.uniq
  end

  def init_single_dossier(ep, overwrite: false)
    path = dossier_path(ep['number'])
    if File.exist?(path) && !overwrite
      puts "Skipping existing dossier: #{path}"
      return
    end

    dossier = build_default_dossier(ep)
    yaml_str = YAML.dump(dossier)
    # Ensure zero em dashes
    yaml_str = yaml_str.gsub("\u2014", ' - ')
    File.write(path, yaml_str)
    puts "Created dossier: #{path}"
  end

  def generate_rundown(dossier, fallback_key: nil)
    ep_num = dossier['episode'] || fallback_key || dossier['workbench_slug']
    stories = dossier.dig('human_marginalia', 'host_recollections') || []
    attachments = dossier['research_attachments'] || []
    custom_scripts = dossier['teleprompter_script'] || {}

    act1_story = stories.find { |s| s['scene']&.include?('Act 1') || s['scene']&.include?('Moment') }
    act2_story = stories.find { |s| s['scene']&.include?('Act 2') || s['scene']&.include?('Context') }
    act4_story = stories.find { |s| s['scene']&.include?('Act 4') || s['scene']&.include?('Source') }
    act5_story = stories.find { |s| s['scene']&.include?('Act 5') || s['scene']&.include?('Change') }

    act1_default = custom_scripts['act_1'] || "Start with one detail from the recording or a memory you can describe plainly. Introduce #{dossier['interviewee']} and say why you chose this conversation."
    act1_default += " [YOUR RECOLLECTION: #{act1_story['story']}]" if act1_story && !act1_default.include?(act1_story['story'].to_s)

    act2_default = custom_scripts['act_2'] || "Give only the context a viewer needs: #{dossier.dig('narrative', 'chicago_context')}"
    act2_default += " [CONTEXT TO CHECK: #{act2_story['story']}]" if act2_story && !act2_default.include?(act2_story['story'].to_s)

    act3_default = custom_scripts['act_3'] || "Ask the episode's main question in your own words: #{dossier.dig('narrative', 'core_inquiry')}"

    act4_default = custom_scripts['act_4'] || "Play the selected source passage. Let #{dossier['interviewee']}'s answer carry the point. Pause when you have a specific response."
    act4_default += " [SOURCE NOTE: #{act4_story['story']}]" if act4_story && !act4_default.include?(act4_story['story'].to_s)

    act5_default = custom_scripts['act_5'] || 'Say what you noticed or understand differently after watching. Add a present-day connection only if it follows from the conversation.'
    act5_default += " [FOLLOW-UP: #{act5_story['story']}]" if act5_story && !act5_default.include?(act5_story['story'].to_s)
    if attachments.any? && !act5_default.include?('Source notes:')
      act5_default += " Source notes: " + attachments.map { |a| "#{a['title']} (#{a['url'] || a['path']})" }.join('; ')
    end

    act6_default = custom_scripts['act_6'] || 'Close with what you are taking away, thank the guest and viewer, and mention another episode only when its place in the plan is settled.'

    b = binding
    act1_script = render_template_act('act_01_cold_open.erb', b, act1_default)
    act2_script = render_template_act('act_02_setting.erb', b, act2_default)
    act3_script = render_template_act('act_03_inquiry.erb', b, act3_default)
    act4_script = render_template_act('act_04_rewatch.erb', b, act4_default)
    act5_script = render_template_act('act_05_workbench.erb', b, act5_default)
    act6_script = render_template_act('act_06_outro.erb', b, act6_default)

    {
      episode_number: ep_num,
      era: dossier['era_name'],
      title: dossier['title'],
      interviewee: dossier['interviewee'],
      conference: "#{dossier['conference']} (#{dossier['year']})",
      location: dossier['location'],
      status: dossier['status'],
      theme: dossier.dig('narrative', 'theme'),
      acts: [
        {
          act_number: 1,
          name: 'Start with the moment',
          scene_target: '01. Starting Soon -> 02. Monologue / Full Camera',
          timing: 'Flexible',
          host_lead: 'Start with a moment from the recording or a clear personal memory.',
          teleprompter_script: act1_script
        },
        {
          act_number: 2,
          name: 'Set the context',
          scene_target: '02. Monologue / Full Camera',
          timing: 'Flexible',
          host_lead: "Give the viewer the context they need about #{dossier['year']} in #{dossier['location']}.",
          teleprompter_script: act2_script
        },
        {
          act_number: 3,
          name: 'Name the question',
          scene_target: '02. Monologue / Full Camera -> 04. Split Screen',
          timing: 'Flexible',
          host_lead: 'State the question this rewatch is following.',
          teleprompter_script: act3_script
        },
        {
          act_number: 4,
          name: 'Watch the source',
          scene_target: '03. Reaction - Video Focus',
          timing: 'Flexible',
          host_lead: 'Play the interview and respond to what is there.',
          teleprompter_script: act4_script
        },
        {
          act_number: 5,
          name: 'Follow the evidence',
          scene_target: '05. Workbench - Code & Terminal',
          timing: 'Flexible',
          host_lead: 'Say what you noticed. A present-day connection is optional.',
          teleprompter_script: act5_script
        },
        {
          act_number: 6,
          name: 'Close with what changed',
          scene_target: '08. Outro & Next Stream',
          timing: 'Flexible',
          host_lead: 'Close with what changed for you, thank the guest, and finish plainly.',
          teleprompter_script: act6_script
        }
      ]
    }
  end

  def output_text_rundown(rundown)
    puts '=================================================================='
    puts ' 🎙️ THE SOUND ABOVE: TELEPROMPTER & PRODUCTION RUNDOWN'
    puts '=================================================================='
    puts "Episode:     ##{rundown[:episode_number]}: #{rundown[:title]}"
    puts "Interviewee: #{rundown[:interviewee]}"
    puts "Conference:  #{rundown[:conference]} (#{rundown[:location]})"
    puts "Era:         #{rundown[:era]}"
    puts "Theme:       #{rundown[:theme]}"
    puts '------------------------------------------------------------------'
    rundown[:acts].each do |act|
      puts ''
      puts "▶ ACT #{act[:act_number]}: #{act[:name].upcase} [#{act[:timing]}]"
      puts "  Scene Cue: #{act[:scene_target]}"
      puts "  Prompt:    #{act[:teleprompter_script]}"
    end
    puts '=================================================================='
  end

  def output_markdown_rundown(rundown)
    puts markdown_rundown(rundown)
  end

  def markdown_rundown(rundown)
    lines = [
      "# Teleprompter Rundown: Episode #{rundown[:episode_number]}",
      "## #{rundown[:title]}",
      "**Era:** #{rundown[:era]} | **Guest:** #{rundown[:interviewee]} | **Provenance:** #{rundown[:conference]}",
      "**Theme:** #{rundown[:theme]}",
      ''
    ]
    rundown[:acts].each do |act|
      lines << "### Act #{act[:act_number]}: #{act[:name]} (#{act[:timing]})"
      lines << "*Target Scene:* `#{act[:scene_target]}`"
      lines << "> **Lead:** #{act[:host_lead]}"
      lines << act[:teleprompter_script].to_s
      lines << ''
    end
    lines.join("\n")
  end

  def render_template_act(filename, ctx, fallback)
    path = File.join(TEMPLATES_DIR, filename)
    if File.exist?(path)
      ERB.new(File.read(path)).result(ctx).strip
    else
      fallback
    end
  rescue StandardError => e
    warn "Template render error for #{filename}: #{e.message}. Using fallback."
    fallback
  end

  def print_help
    puts <<~HELP
      Usage: bin/episode_workbench.rb <command> [options]

      Commands:
        list        List all curriculum episodes with narrative completeness and story counts
        show <N>    Display semantic dossier for episode N
        compile <N> Compile 6-act teleprompter script (--markdown, --json)
        prepare <N_or_slug> [...] Create a Markdown script and matching Textream file
        prepare --all             Prepare every numbered episode dossier; use --force to replace files
        iterate <prev> --slug <s> Scaffold a recursive successor Studio Workbench dossier and files
        workshop <N>              Workshop episode prompts and regenerate copy (--prompt "...")
        stage <N>                 Verify local episode materials and OBS cue shape
        init                      Scaffold missing episode dossiers from sequence manifest
        validate                  Validate all episode and workbench dossiers and zero em-dash rules
        cue <N_or_slug>           Cue episode or workbench session into live OBS overlay state
        help        Show this message
    HELP
  end
end

if __FILE__ == $PROGRAM_NAME
  EpisodeWorkbench.new.run(ARGV)
end
