# frozen_string_literal: true

require 'jekyll'
require_relative '../src/generators/core/meta'

module Jekyll
  class SeriesEpisodeGenerator < Generator
    safe true
    priority :low

    def generate(site)
      sequence_data = site.data['sound_above_sequence']
      return unless sequence_data && sequence_data['episodes']

      episodes = sequence_data['episodes']
      total_episodes = episodes.size

      episodes.each_with_index do |ep, index|
        num = ep['number']
        formatted_num = sprintf('%02d', num)
        slug = "episode-#{formatted_num}"
        dossier = site.data.dig('episodes', slug)

        # Auto-generate the data-driven 3-Pane Broadcast Workbench for EVERY episode with a YAML dossier (including Ep 1!)
        if dossier
          site.pages << SeriesWorkbenchPage.new(site, site.source, slug, {
            'title' => "Live Broadcast Workbench | The Sound Above Ep #{formatted_num}: #{dossier['title'] || ep['title']}",
            'episode' => ep,
            'dossier' => dossier,
            'episode_number_formatted' => formatted_num,
          })
        end

        # Episode 1 has a dedicated bespoke editorial page at series/the-sound-above/episode-01.html
        next if num == 1

        prev_ep = index > 0 ? episodes[index - 1] : nil
        next_ep = index < total_episodes - 1 ? episodes[index + 1] : nil

        title = Generators::Core::Meta.clamp(
          "The Sound Above: Episode #{num} · #{ep['interviewee']} on #{ep['conference']}",
          70
        )
        description = Generators::Core::Meta.clamp(
          "Rewatch and commentary with #{ep['interviewee']} (#{ep['title']}). Recorded at #{ep['conference']} (#{ep['year']}). #{ep['sound_above_inquiry']}",
          160
        )

        site.pages << SeriesEpisodePage.new(site, site.source, slug, {
          'title' => title,
          'description' => description,
          'breadcrumb' => "Episode #{formatted_num}",
          'breadcrumb_parent_name' => 'The Sound Above',
          'breadcrumb_parent_url' => '/series/the-sound-above/',
          'episode' => ep,
          'dossier' => dossier,
          'episode_number_formatted' => formatted_num,
          'prev_episode' => prev_ep,
          'next_episode' => next_ep,
        })
      end

      # Generate 3-Pane Broadcast Workbench and Episode pages for post-archive episodes (e.g. Ep 36-38)
      sequence_numbers = episodes.map { |ep| ep['number'].to_i }
      Array(site.data['episodes']).each do |key, dossier|
        next unless key.start_with?('episode-') && dossier.is_a?(Hash)

        num = dossier['episode'].to_i
        next if num <= 0 || sequence_numbers.include?(num)

        formatted_num = sprintf('%02d', num)
        slug = "episode-#{formatted_num}"
        ep_payload = dossier.merge(
          'number' => num,
          'sound_above_inquiry' => dossier.dig('narrative', 'core_inquiry') || dossier['key_claim'],
          'chicago_context' => dossier.dig('narrative', 'chicago_context')
        )
        site.pages << SeriesWorkbenchPage.new(site, site.source, slug, {
          'title' => "Live Broadcast Workbench | The Sound Above Ep #{formatted_num}: #{dossier['title']}",
          'episode' => ep_payload,
          'dossier' => dossier,
          'episode_number_formatted' => formatted_num,
        })
        site.pages << SeriesEpisodePage.new(site, site.source, slug, {
          'title' => Generators::Core::Meta.clamp("The Sound Above: Episode #{num} · #{dossier['title']}", 70),
          'description' => Generators::Core::Meta.clamp(dossier['key_claim'] || dossier.dig('narrative', 'core_inquiry').to_s, 160),
          'breadcrumb' => "Episode #{formatted_num}",
          'breadcrumb_parent_name' => 'The Sound Above',
          'breadcrumb_parent_url' => '/series/the-sound-above/',
          'episode' => ep_payload,
          'dossier' => dossier,
          'episode_number_formatted' => formatted_num,
          'prev_episode' => nil,
          'next_episode' => nil,
        })
      end

      # Generate Episode & Workbench pages for Studio Workbench / Panoramic View dossiers without static pages
      existing_wb_permalinks = site.pages.filter_map { |p| p.data['permalink'] }.to_set
      Array(site.data['episodes']).each do |key, dossier|
        next unless key.start_with?('workbench-') && dossier.is_a?(Hash)

        slug = dossier['slug'].to_s.strip
        next if slug.empty?

        ep_permalink = "/series/studio-workbench/#{slug}/"
        ep_payload = dossier.merge(
          'sound_above_inquiry' => dossier.dig('narrative', 'core_inquiry') || dossier['key_claim'],
          'chicago_context' => dossier.dig('narrative', 'chicago_context')
        )

        unless existing_wb_permalinks.include?(ep_permalink)
          site.pages << GenericSeriesPage.new(
            site, site.source, File.join('series', 'studio-workbench', slug), ep_permalink, 'series_episode',
            {
              'title' => Generators::Core::Meta.clamp("#{dossier['series']}: #{dossier['title']}", 70),
              'description' => Generators::Core::Meta.clamp((dossier['key_claim'] || dossier.dig('narrative', 'core_inquiry')).to_s, 160),
              'breadcrumb' => dossier['title'],
              'breadcrumb_parent_name' => dossier['series'] || 'Studio Workbench',
              'breadcrumb_parent_url' => '/series/studio-workbench/',
              'episode' => ep_payload,
              'dossier' => dossier,
              'dossier_key' => key,
              'episode_number_formatted' => key,
              'prev_episode' => nil,
              'next_episode' => nil,
            }
          )
        end

        wb_permalink = "/series/studio-workbench/#{slug}/workbench/"
        unless existing_wb_permalinks.include?(wb_permalink)
          site.pages << GenericSeriesPage.new(
            site, site.source, File.join('series', 'studio-workbench', slug, 'workbench'), wb_permalink, 'series_workbench',
            {
              'title' => "Live Broadcast Workbench | #{dossier['series']}: #{dossier['title']}",
              'episode' => ep_payload,
              'dossier' => dossier,
              'dossier_key' => key,
              'episode_number_formatted' => key,
            }
          )
        end
      end

      site.data['published_episodes'] = build_published_episodes_sequence(site)
    end

    private

    def workbench_episode_url(key, dossier)
      case key
      when 'workbench-hello-world'
        '/series/studio-workbench/'
      when 'workbench-ship-of-theseus'
        '/series/studio-workbench/ship-of-theseus/'
      when 'workbench-coderwall-open-source-transition'
        '/series/studio-workbench/the-lost-coderwall-guides/'
      when 'workbench-fluffle-cluster'
        '/series/studio-workbench/fluffle-cluster/'
      else
        slug = dossier['slug'].to_s.strip
        slug.empty? ? '/series/studio-workbench/' : "/series/studio-workbench/#{slug}/"
      end
    end

    def build_published_episodes_sequence(site)
      assets = Array(site.data.dig('video_assets', 'items') || site.data.dig('video_assets', 'assets'))
      asset_by_yt = {}
      assets.each do |asset|
        Array(asset['platforms']).each do |plat|
          next unless plat['platform'] == 'youtube' && plat['asset_id']

          asset_by_yt[plat['asset_id'].to_s] = asset
        end
      end

      by_yt = {}

      # 1. Include published episode dossiers (The Sound Above, Studio Workbench, Panoramic View, Errata)
      Array(site.data['episodes']).each do |key, dossier|
        next unless dossier.is_a?(Hash)

        vid = (dossier['recorded_video_id'] || dossier['youtube_id']).to_s.strip
        next if vid.empty?

        asset = asset_by_yt[vid]
        pub_date = (asset && asset['published_date'] || dossier['recorded_date']).to_s.strip
        next if pub_date.empty?

        ep_num = dossier['episode']
        ep_fmt = ep_num ? sprintf('%02d', ep_num.to_i) : nil
        series_name = dossier['series'].to_s.strip
        series_name = 'The Sound Above' if series_name.empty?

        if key.start_with?('workbench-')
          episode_url = workbench_episode_url(key, dossier)
          slug = dossier['slug'].to_s.strip
          workbench_url = slug.empty? ? nil : "/series/studio-workbench/#{slug}/workbench/"
          cockpit_url = "/obs/cockpit/?ep=#{key}"
        else
          episode_url = ep_fmt ? "/series/the-sound-above/episode-#{ep_fmt}/" : '/series/'
          workbench_url = ep_fmt ? "/series/the-sound-above/episode-#{ep_fmt}/workbench/" : nil
          cockpit_url = ep_num ? "/obs/cockpit/?ep=#{ep_num.to_i}" : '/obs/cockpit/'
        end

        by_yt[vid] = {
          'youtube_id' => vid,
          'youtube_url' => "https://youtu.be/#{vid}",
          'published_date' => pub_date,
          'series' => series_name,
          'title' => dossier['title'].to_s,
          'summary' => (dossier['key_claim'] || dossier.dig('narrative', 'theme')).to_s,
          'dossier_key' => key,
          'episode_number' => ep_num,
          'episode_url' => episode_url,
          'video_page_url' => asset ? "/videos/#{asset['id']}/" : nil,
          'workbench_url' => workbench_url,
          'cockpit_url' => cockpit_url
        }
      end

      # 2. Include genuine 2026 Studio Workbench / Panoramic View series videos from video_assets
      excluded_control_ids = %w[Qqv9QcAb1M0 jCUW7LK0bB0].freeze
      assets.each do |asset|
        pub_date = asset['published_date'].to_s.strip
        next if pub_date < '2026-11-01'

        id = asset['id'].to_s
        next if id.start_with?('the-sound-above-')

        tags = Array(asset['tags']).map(&:to_s)
        title = asset['title'].to_s
        next if tags.any? { |t| t =~ /shorts/i } || title.include?('#Shorts')
        next unless tags.any? { |t| t =~ /\A(Studio Workbench|Panoramic View)\z/i }

        vid = asset.dig('platforms', 0, 'asset_id').to_s.strip
        next if vid.empty? || excluded_control_ids.include?(vid) || by_yt.key?(vid)

        series_name = tags.any? { |t| t.casecmp?('Panoramic View') } && !title.include?('Studio Workbench') ? 'Panoramic View' : 'Studio Workbench'

        by_yt[vid] = {
          'youtube_id' => vid,
          'youtube_url' => "https://youtu.be/#{vid}",
          'published_date' => pub_date,
          'series' => series_name,
          'title' => title,
          'summary' => asset['description'].to_s.split("\n").first.to_s,
          'dossier_key' => nil,
          'episode_number' => nil,
          'episode_url' => "/videos/#{id}/",
          'video_page_url' => "/videos/#{id}/",
          'workbench_url' => nil,
          'cockpit_url' => '/obs/cockpit/'
        }
      end

      ordered = by_yt.values.sort_by { |item| [item['published_date'].to_s, item['title'].to_s] }
      total = ordered.size
      ordered.each_with_index do |item, idx|
        item['seq'] = idx + 1
        item['total'] = total
        prev_item = idx > 0 ? ordered[idx - 1] : nil
        next_item = idx < total - 1 ? ordered[idx + 1] : nil
        item['prev_url'] = prev_item ? prev_item['episode_url'] : nil
        item['prev_title'] = prev_item ? "##{prev_item['seq']}: #{prev_item['title']}" : nil
        item['next_url'] = next_item ? next_item['episode_url'] : nil
        item['next_title'] = next_item ? "##{next_item['seq']}: #{next_item['title']}" : nil
      end

      ordered
    end
  end

  class GenericSeriesPage < PageWithoutAFile
    def initialize(site, base, directory, permalink, layout, custom_data)
      super(site, base, directory, 'index.html')
      self.content = ''
      self.data.merge!(custom_data)
      self.data['layout'] = layout
      self.data['permalink'] = permalink
    end
  end

  class SeriesEpisodePage < PageWithoutAFile
    def initialize(site, base, dir_slug, custom_data)
      directory = File.join('series', 'the-sound-above', dir_slug)
      super(site, base, directory, 'index.html')
      self.content = ''
      self.data.merge!(custom_data)
      self.data['layout'] = 'series_episode'
      self.data['permalink'] = "/series/the-sound-above/#{dir_slug}/"
    end
  end

  class SeriesWorkbenchPage < PageWithoutAFile
    def initialize(site, base, dir_slug, custom_data)
      directory = File.join('series', 'the-sound-above', dir_slug, 'workbench')
      super(site, base, directory, 'index.html')
      self.content = ''
      self.data.merge!(custom_data)
      self.data['layout'] = 'series_workbench'
      self.data['permalink'] = "/series/the-sound-above/#{dir_slug}/workbench/"
    end
  end
end
