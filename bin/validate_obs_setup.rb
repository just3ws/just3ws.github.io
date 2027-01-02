#!/usr/bin/env ruby
# frozen_string_literal: true

# ---
# name: validate_obs_setup.rb
# domain: validate
# purpose: ==============================================================================
# usage: ruby bin/validate_obs_setup.rb
# ---

# ==============================================================================
# Automated OBS Setup & Hardware Contract Validator
# Validates repository artifacts, macOS Golden Gate capabilities, and OBS runtime
# ==============================================================================

require 'json'
require 'yaml'
require 'date'
require 'fileutils'
require 'socket'
require 'optparse'

ROOT = File.expand_path('..', __dir__)
OBS_DIR = File.join(ROOT, 'obs')
APP_SUPPORT_OBS = File.expand_path('~/Library/Application Support/obs-studio')

class ObsSetupValidator
  REQUIRED_SCENES = [
    '01. Starting Soon',
    '02. Monologue / Full Camera',
    '03. Reaction - Video Focus',
    '04. Split Screen - Video & Research',
    '05. Workbench - Code & Terminal',
    '06. Guest & Co-Host Discussion',
    '07. Intermission / BRB',
    '08. Outro & Next Stream'
  ].freeze

  REQUIRED_OVERLAYS = %w[
    lower-third.html
    now-watching.html
    stream-starting.html
    stream-brb.html
    stream-outro.html
    overlay-state.json
    css/craftsmanship-theme.css
    js/overlay-controller.js
  ].freeze

  REQUIRED_SCRIPTS = %w[
    install-obs-config.sh
    update-overlay-state.sh
    test-audio-routing.sh
  ].freeze

  def initialize(live_mode: false, app_support_obs: APP_SUPPORT_OBS)
    @live_mode = live_mode
    @app_support_obs = app_support_obs
    @errors = []
    @warnings = []
    @passes = 0
  end

  def run
    puts '=================================================================='
    puts ' 🔍 AUTOMATED OBS SETUP & CONTRACT VALIDATOR'
    puts '=================================================================='

    validate_repo_scenes
    validate_repo_profile
    validate_overlays_and_theme
    validate_curation_manifest
    validate_scripts
    validate_path_portability
    if RUBY_PLATFORM.include?('darwin') && !ENV['CI']
      validate_macos_environment
      validate_installed_state
    else
      pass('Skipped macOS-only OBS app and ~/Library checks on non-macOS/CI runner')
    end
    probe_live_obs if @live_mode

    print_summary
    @errors.empty?
  end

  private

  def pass(msg)
    @passes += 1
    puts "  [PASS] #{msg}"
  end

  def fail(msg)
    @errors << msg
    puts "  [FAIL] #{msg}"
  end

  def warn(msg)
    @warnings << msg
    puts "  [WARN] #{msg}"
  end

  def validate_repo_scenes
    puts "\n1. Validating Scene Collection Contract..."
    scene_path = File.join(OBS_DIR, 'scenes', 'ugtastic-sound-above.json')

    unless File.file?(scene_path)
      fail("Scene collection file missing: #{scene_path}")
      return
    end

    begin
      data = JSON.parse(File.read(scene_path))
      pass('Scene collection JSON syntax is valid')

      # Check Scene Collection Name
      if data['name'] == 'The Sound Above - UGtastic Rewatch'
        pass("Scene collection name matches: '#{data['name']}'")
      else
        fail("Unexpected scene collection name: '#{data['name']}'")
      end

      # Check Required Scenes
      scene_names = data['scene_order'].map { |s| s['name'] }
      missing_scenes = REQUIRED_SCENES - scene_names
      if missing_scenes.empty?
        pass("All #{REQUIRED_SCENES.size} production scenes defined in scene_order")
      else
        fail("Missing scenes: #{missing_scenes.join(', ')}")
      end

      # Check Audio Devices
      if data['AuxAudioDevice1'] && data['AuxAudioDevice1']['name'] == 'Mic/Aux'
        pass('AuxAudioDevice1 (Host Mic) is configured with audio filters')
      else
        fail('AuxAudioDevice1 is missing or improperly configured')
      end

      if data.dig('AuxAudioDevice1', 'mixers') == 3
        pass('Host microphone is routed to the composite and isolated vocal tracks')
      else
        fail('Host microphone must be routed to Tracks 1 and 2 only (mixers=3)')
      end

      if data['DesktopAudioDevice1']
        pass('DesktopAudioDevice1 (macOS Desktop Audio) is configured for Golden Gate')
      else
        warn('DesktopAudioDevice1 not configured in root of scene collection')
      end

      if data.dig('DesktopAudioDevice1', 'mixers') == 0 && data.dig('DesktopAudioDevice1', 'enabled') == false
        pass('Global desktop audio is disabled to prevent duplicate Chromium and system audio')
      else
        fail('Global desktop audio must be disabled with no assigned tracks in the rewatch collection')
      end

      # Check ScreenCaptureKit Audio source in sources
      sources = data['sources'] || []
      sck_source = sources.find { |s| s['id'] == 'sck_audio_capture' }
      if sck_source
        pass("ScreenCaptureKit Application Audio capture configured for '#{sck_source['name']}'")
        if sck_source['mixers'] == 5
          pass('Chromium audio is routed to the composite and isolated interview tracks')
        else
          fail('Chromium audio must be routed to Tracks 1 and 3 only (mixers=5)')
        end
      else
        fail('No ScreenCaptureKit audio source (sck_audio_capture) found in scene sources')
      end

      guest_audio_sources = sources.select do |source|
        source['id'] == 'sck_audio_capture' && (source['mixers'].to_i & 8).positive?
      end
      if guest_audio_sources.empty?
        pass('Track 4 is reserved and unassigned; dialogue sessions require explicit guest app routing')
      else
        pass('A ScreenCaptureKit guest audio source is assigned to Track 4')
      end

      # Check Workbench Terminal window capture binding
      workbench_source = sources.find { |s| s['name'] == 'Workbench Terminal' }
      if workbench_source && workbench_source.dig('settings', 'owner_name') == 'iTerm2'
        pass("Workbench Terminal window capture owner set to 'iTerm2'")
      else
        fail("Workbench Terminal source missing or owner_name is not 'iTerm2'")
      end

      reaction_scene = sources.find { |source| source['name'] == '03. Reaction - Video Focus' }
      reaction_camera = reaction_scene&.dig('settings', 'items')&.find { |item| item['name'] == 'Host Camera' }
      if reaction_camera&.dig('pos') == { 'x' => 1380.0, 'y' => 750.0 } &&
          reaction_camera&.dig('bounds') == { 'x' => 480.0, 'y' => 270.0 }
        pass('Reaction camera inset is 16:9 and inset from the canvas edges')
      else
        fail('Reaction camera inset must be 480x270 at x=1380, y=750 on the 1920x1080 canvas')
      end

    rescue JSON::ParserError => e
      fail("JSON syntax error in scene collection: #{e.message}")
    end
  end

  def validate_repo_profile
    puts "\n2. Validating Hardware Profile & Encoding Contracts..."
    profile_dir = File.join(OBS_DIR, 'profiles', 'The Sound Above')
    ini_path = File.join(profile_dir, 'basic.ini')
    service_path = File.join(profile_dir, 'service.json')

    unless File.file?(ini_path)
      fail("Profile basic.ini missing: #{ini_path}")
      return
    end

    ini_content = File.read(ini_path)
    pass('Profile basic.ini is present')

    # Video contract: 1080p60
    if ini_content.include?('BaseCX=1920') && ini_content.include?('BaseCY=1080')
      pass('Canvas resolution locked at 1920x1080')
    else
      fail('Base canvas resolution is not 1920x1080')
    end

    if ini_content.include?('OutputCX=1920') && ini_content.include?('OutputCY=1080')
      pass('Output resolution locked at 1920x1080 (1:1 unscaled crispness)')
    else
      fail('Output resolution is not 1920x1080')
    end

    if ini_content.include?('FPSCommon=60')
      pass('Framerate set to 60 fps for smooth terminal and video playback')
    else
      warn('Framerate is not set to 60 fps')
    end

    # Encoder contract: Apple VT Hardware Encoder
    if ini_content.include?('Encoder=com.apple.videotoolbox.videoencoder.ave.avc') || ini_content.include?('Encoder=apple_h264')
      pass('Video encoder set to Apple VideoToolbox H264 (Apple Silicon M4 hardware acceleration)')
    else
      fail('Video encoder is not set to Apple VideoToolbox H264 (com.apple.videotoolbox.videoencoder.ave.avc)')
    end

    # Audio contract: 48 kHz & Multitrack recording
    if ini_content.include?('SampleRate=48000')
      pass('Audio sample rate locked to broadcast standard 48,000 Hz')
    else
      fail('Audio sample rate is not 48000')
    end

    if ini_content.include?('RecTracks=15')
      pass('Multi-track recording enabled for 4 independent synchronized audio tracks')
    else
      fail('Multi-track recording (RecTracks=15) is not enabled')
    end

    if ini_content.include?('Track1Bitrate=320')
      pass('Program mix recording bitrate is 320 kbps AAC')
    else
      fail('Program mix recording bitrate must be 320 kbps AAC')
    end

    if ini_content.include?('RecSplitFileTime=0') && ini_content.include?('RecSplitFileSize=0')
      pass('Automatic time and size splits are disabled for single-session masters')
    else
      fail('Recording time and size splits must be disabled for single-session masters')
    end

    if ini_content.include?('DesktopAudioDevice1=disabled')
      pass('Global desktop audio is disabled in the recording profile')
    else
      fail('DesktopAudioDevice1 must be disabled to prevent duplicate Chromium audio and system sounds')
    end

    # Secret check
    if File.file?(service_path)
      service_data = JSON.parse(File.read(service_path))
      key = service_data.dig('settings', 'key').to_s
      if key.empty? || key == 'YOUR_STREAM_KEY'
        pass('Service configuration is secret-free (no stream key committed)')
      else
        fail('Potential stream key found in service.json! Remove credentials from git.')
      end
    end
  end

  def validate_overlays_and_theme
    puts "\n3. Validating Interactive Overlays & Assets..."
    overlays_dir = File.join(OBS_DIR, 'overlays')

    REQUIRED_OVERLAYS.each do |rel_path|
      full_path = File.join(overlays_dir, rel_path)
      if File.file?(full_path)
        pass("Overlay asset exists: #{rel_path}")
      else
        fail("Missing overlay asset: #{rel_path}")
      end
    end

    state_path = File.join(overlays_dir, 'overlay-state.json')
    if File.file?(state_path)
      begin
        state = JSON.parse(File.read(state_path))
        if state['episode'] && state['stream']
          pass('overlay-state.json schema is valid')
        else
          fail('overlay-state.json missing required top-level keys')
        end
      rescue JSON::ParserError => e
        fail("overlay-state.json JSON syntax error: #{e.message}")
      end
    end

    validate_theme_parity_with_site
  end

  # The stream theme and the website share one palette. These tokens must be
  # identical hex values in _sass/_p_variables.scss and the OBS theme CSS.
  SHARED_THEME_TOKENS = %w[paper-canvas ink-main ink-heading teal-craftsman amber-accent].freeze

  def validate_theme_parity_with_site
    scss_path = File.join(ROOT, '_sass', '_p_variables.scss')
    css_path = File.join(OBS_DIR, 'overlays', 'css', 'craftsmanship-theme.css')
    unless File.file?(scss_path) && File.file?(css_path)
      fail('Theme parity check cannot run: site variables or OBS theme CSS is missing')
      return
    end

    scss = File.read(scss_path)
    css = File.read(css_path)

    SHARED_THEME_TOKENS.each do |token|
      site_hex = scss[/^\$#{Regexp.escape(token)}:\s*(#[0-9a-fA-F]{6})/, 1]
      obs_hex = css[/--#{Regexp.escape(token)}:\s*(#[0-9a-fA-F]{6})/, 1]
      if site_hex.nil? || obs_hex.nil?
        fail("Theme token '#{token}' not found in both site SCSS and OBS CSS")
      elsif site_hex.downcase == obs_hex.downcase
        pass("Theme token '#{token}' matches site (#{site_hex.downcase})")
      else
        fail("Theme drift on '#{token}': site #{site_hex} vs OBS #{obs_hex}")
      end
    end

    typ_theme_path = File.join(ROOT, 'presentations', '_theme', 'digital-patina.typ')
    if File.file?(typ_theme_path)
      typ = File.read(typ_theme_path)
      SHARED_THEME_TOKENS.each do |token|
        site_hex = scss[/^\$#{Regexp.escape(token)}:\s*(#[0-9a-fA-F]{6})/, 1]
        typ_hex = typ[/^#let #{Regexp.escape(token)}\s*=\s*rgb\("(#[0-9a-fA-F]{6})"\)/, 1]
        if site_hex.nil? || typ_hex.nil?
          fail("Theme token '#{token}' missing in site SCSS or presentations/_theme/digital-patina.typ")
        elsif site_hex.downcase == typ_hex.downcase
          pass("Typst theme token '#{token}' matches site (#{site_hex.downcase})")
        else
          fail("Typst theme drift on '#{token}': site #{site_hex} vs Typst #{typ_hex}")
        end
      end
    else
      fail("Shared Typst theme missing: #{typ_theme_path}")
    end

    retired_hex = /#(?:10212a|162c38|162d39|5eead4)/i
    deck_files = Dir.glob(File.join(ROOT, 'presentations', '**', '*.{typ,py}')) +
                 [File.join(ROOT, 'assets', 'diagrams', '2026-retrospective', 'executive-swimlane-board.html')]
    leaks = deck_files.select { |p| File.file?(p) && File.read(p).match?(retired_hex) }
    if leaks.empty?
      pass("Zero retired off-brand palette hex codes in presentations/ and executive swimlane board")
    else
      fail("Retired off-brand palette found in: #{leaks.map { |p| p.sub("#{ROOT}/", '') }.join(', ')}")
    end
  end

  def validate_curation_manifest
    puts "\n4. Validating Episode Curation Manifest..."
    manifest_path = File.join(OBS_DIR, 'curation', 'sequence-manifest.json')

    unless File.file?(manifest_path)
      fail("Sequence manifest missing: #{manifest_path}")
      return
    end

    begin
      manifest = JSON.parse(File.read(manifest_path))
      episodes = manifest['episodes'] || []

      if episodes.size == 35 && manifest['season_one_target'] == 17 && manifest['status'] == 'working_plan'
        pass("Manifest retains 35 archive records with a 17-interview Season One working target")
      else
        fail("Expected 35 archive records and a 17-interview working target, found #{episodes.size}")
      end

      numbers = episodes.map { |e| e['number'] }
      if numbers == (1..35).to_a
        pass('Archive record numbering is sequential (1 to 35)')
      else
        fail('Archive record numbers are not sequential 1 to 35')
      end

      codas = manifest['codas'] || []
      if codas.size == 2 && codas.all? { |c| c['kind'] == 'coda' }
        pass('Manifest contains 2 codas (non-interview closing broadcasts) kept separate from episodes')
      else
        fail("Expected 2 codas with kind 'coda', found #{codas.size}")
      end

      interviews_path = File.join(ROOT, '_data', 'interviews.yml')
      if File.file?(interviews_path)
        known = YAML.safe_load(File.read(interviews_path), permitted_classes: [Date, Time], aliases: true)['items'].map { |i| i['id'] }
        missing = episodes.reject { |e| known.include?(e['slug']) }.map { |e| "##{e['number']} #{e['slug']}" }
        if missing.empty?
          pass('Every episode maps to a real UGtastic interview in _data/interviews.yml')
        else
          fail("Episodes that are not archive interviews: #{missing.join(', ')}")
        end
      end

      sample_ep = episodes.first
      if sample_ep['sound_above_inquiry'] && sample_ep['interviewee'] && sample_ep['conference']
        pass('Episode metadata contains required Sound Above inquiry and context fields')
      else
        fail('Episodes missing required metadata fields')
      end
    rescue JSON::ParserError => e
      fail("sequence-manifest.json syntax error: #{e.message}")
    end
  end

  def validate_scripts
    puts "\n5. Validating Operator Scripts & Executability..."
    scripts_dir = File.join(OBS_DIR, 'scripts')

    REQUIRED_SCRIPTS.each do |script|
      path = File.join(scripts_dir, script)
      if File.file?(path)
        if File.executable?(path)
          pass("Script is executable: #{script}")
        else
          fail("Script is not executable (chmod +x required): #{script}")
        end
      else
        fail("Missing script: #{script}")
      end
    end
  end

  def validate_path_portability
    puts "\n6. Validating Path Portability across Configuration & Schemas..."
    # Check overlays, schemas, and curation manifests for hardcoded user paths
    scan_patterns = [
      File.join(OBS_DIR, 'schemas', '*.json'),
      File.join(OBS_DIR, 'curation', '*.json'),
      File.join(OBS_DIR, 'overlays', 'overlay-state.json')
    ]

    hardcoded_found = []
    Dir.glob(scan_patterns).each do |file|
      content = File.read(file)
      if content.match?(%r{/Users/[a-zA-Z0-9._-]+})
        hardcoded_found << File.basename(file)
      end
    end

    if hardcoded_found.empty?
      pass('All OBS schemas, states, and manifests are free of hardcoded user directory paths')
    else
      fail("Hardcoded user home path (/Users/<user>) detected in: #{hardcoded_found.join(', ')}")
    end
  end

  def validate_macos_environment
    puts "\n7. Validating macOS Golden Gate & Hardware Environment..."

    # Check OBS App
    if File.directory?('/Applications/OBS.app')
      pass('/Applications/OBS.app is installed')
    else
      fail('/Applications/OBS.app not found. Install via Homebrew: brew install --cask obs')
    end

    # Check OS version
    os_version = `sw_vers -productVersion 2>/dev/null`.strip
    if os_version.start_with?('27.')
      pass("Detected macOS Golden Gate (Version #{os_version}) with native sound capture")
    elsif !os_version.empty?
      pass("Detected macOS Version #{os_version}")
    else
      warn('Unable to determine macOS version via sw_vers')
    end

    # Check CPU architecture
    arch = `uname -m 2>/dev/null`.strip
    if arch == 'arm64'
      pass('Apple Silicon ARM64 architecture verified')
    else
      warn("Architecture is #{arch}")
    end
  end

  def validate_installed_state
    puts "\n8. Validating Installed State in ~/Library/Application Support/..."
    installed_scene = File.join(@app_support_obs, 'basic', 'scenes', 'The Sound Above - UGtastic Rewatch.json')
    installed_profile = File.join(@app_support_obs, 'basic', 'profiles', 'The Sound Above', 'basic.ini')
    iterm2_profile_repo = File.join(OBS_DIR, 'iterm2', 'the-sound-above.json')
    iterm2_support = File.expand_path('~/Library/Application Support/iTerm2')
    iterm2_installed_profile = File.join(iterm2_support, 'DynamicProfiles', 'the-sound-above.json')

    if File.file?(iterm2_profile_repo)
      pass("iTerm2 profile definition exists in obs/iterm2/the-sound-above.json")
    else
      fail("iTerm2 profile definition missing: #{iterm2_profile_repo}")
    end

    if File.file?(installed_scene)
      pass("Scene collection installed in OBS: 'The Sound Above - UGtastic Rewatch.json'")
      begin
        repo_scene_data = JSON.parse(File.read(File.join(OBS_DIR, 'scenes', 'ugtastic-sound-above.json')))
        installed_scene_data = JSON.parse(File.read(installed_scene))
        repo_reaction = repo_scene_data['sources'].find { |source| source['name'] == '03. Reaction - Video Focus' }
        installed_reaction = installed_scene_data['sources'].find { |source| source['name'] == '03. Reaction - Video Focus' }
        repo_chromium_audio = repo_scene_data['sources'].find { |source| source['id'] == 'sck_audio_capture' }
        installed_chromium_audio = installed_scene_data['sources'].find { |source| source['id'] == 'sck_audio_capture' }
        repo_camera = repo_reaction&.dig('settings', 'items')&.find { |item| item['name'] == 'Host Camera' }
        installed_camera = installed_reaction&.dig('settings', 'items')&.find { |item| item['name'] == 'Host Camera' }
        audio_matches = installed_scene_data.dig('DesktopAudioDevice1', 'enabled') == false &&
          installed_scene_data.dig('DesktopAudioDevice1', 'mixers') == 0 &&
          installed_scene_data.dig('AuxAudioDevice1', 'mixers') == repo_scene_data.dig('AuxAudioDevice1', 'mixers') &&
          installed_chromium_audio&.dig('mixers') == repo_chromium_audio&.dig('mixers')
        camera_matches = installed_camera&.dig('pos') == repo_camera&.dig('pos') &&
          installed_camera&.dig('bounds') == repo_camera&.dig('bounds')
        if audio_matches && camera_matches
          pass('Installed scene matches the repository audio and reaction-layout contracts')
        else
          fail('Installed scene is out of date. Close OBS, run obs/scripts/install-obs-config.sh, then reopen OBS')
        end
      rescue JSON::ParserError => e
        fail("Installed scene collection is invalid JSON: #{e.message}")
      end
    else
      fail("Scene collection not installed in OBS Application Support. Run: ./obs/scripts/install-obs-config.sh")
    end

    if File.file?(installed_profile)
      pass("Profile installed in OBS: 'The Sound Above'")
      validate_installed_profile('The Sound Above')
    else
      fail("Profile not installed in OBS Application Support. Run: ./obs/scripts/install-obs-config.sh")
    end

    staging_profile = File.join(@app_support_obs, 'basic', 'profiles', 'The Sound Above - Staging', 'basic.ini')
    if File.file?(staging_profile)
      validate_installed_profile('The Sound Above - Staging')
    else
      fail("Staging profile not installed in OBS Application Support. Run: ./obs/scripts/install-obs-config.sh")
    end

    if Dir.exist?(iterm2_support)
      if File.file?(iterm2_installed_profile)
        pass("iTerm2 Dynamic Profile installed: 'the-sound-above.json'")
      else
        warn("iTerm2 Dynamic Profile not yet copied to #{iterm2_installed_profile}")
      end
    end
  end

  def validate_installed_profile(profile_name)
    profile_path = File.join(@app_support_obs, 'basic', 'profiles', profile_name, 'basic.ini')
    profile_lines = File.readlines(profile_path, chomp: true).map(&:strip)
    required_settings = %w[
      DesktopAudioDevice1=disabled
      Track1Bitrate=320
      RecSplitFileTime=0
      RecSplitFileSize=0
    ]
    missing_settings = required_settings - profile_lines

    if missing_settings.empty?
      pass("Installed profile '#{profile_name}' matches recording and audio-routing contracts")
    else
      fail("Installed profile '#{profile_name}' is out of date. Close OBS and run obs/scripts/install-obs-config.sh")
    end
  end

  def probe_live_obs
    puts "\n9. Probing Running OBS Studio Instance (Live Mode)..."
    obs_pids = `pgrep -x OBS 2>/dev/null`.strip.split("\n")

    if obs_pids.empty?
      warn('OBS Studio is not currently running (launch /Applications/OBS.app to test live socket)')
      return
    end

    pass("OBS Studio process is running (PID: #{obs_pids.join(', ')})")

    # Probe WebSocket port (default 4455)
    begin
      socket = TCPSocket.new('127.0.0.1', 4455)
      socket.close
      pass('OBS WebSocket server is reachable on port 4455')
    rescue StandardError => e
      warn("OBS WebSocket port 4455 not open or server disabled (#{e.message})")
    end
  end

  def print_summary
    puts "\n=================================================================="
    if @errors.empty?
      puts "✅ OBS Setup Validation PASSED! (#{@passes} assertions verified cleanly)"
      puts "   Warnings: #{@warnings.size}" unless @warnings.empty?
    else
      puts "❌ OBS Setup Validation FAILED with #{@errors.size} error(s):"
      @errors.each { |err| puts "   - #{err}" }
    end
    puts '=================================================================='
  end
end

if __FILE__ == $PROGRAM_NAME
  options = { live: false }
  parser = OptionParser.new do |opts|
    opts.banner = 'Usage: bin/validate_obs_setup.rb [options]'
    opts.separator ''
    opts.separator 'Description:'
    opts.separator '  Validates OBS Studio configuration, scenes, hardware profiles,'
    opts.separator '  interactive overlays, episode manifests, and macOS Golden Gate contracts.'
    opts.separator ''
    opts.separator 'Options:'
    opts.on('-l', '--live', 'Probe running OBS Studio process and WebSocket socket on port 4455') do
      options[:live] = true
    end
    opts.on('-h', '--help', 'Show this help message') do
      puts opts
      exit 0
    end
  end

  parser.parse!

  validator = ObsSetupValidator.new(live_mode: options[:live])
  success = validator.run
  exit(success ? 0 : 1)
end
