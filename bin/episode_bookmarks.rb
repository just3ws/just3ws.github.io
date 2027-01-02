#!/usr/bin/env ruby
# frozen_string_literal: true

# Generates a Netscape bookmark file and updates Chromium browser bookmarks
# for Localhost (*.localhost), Phalanx Duel, The Sound Above, Studio Workbench,
# and Ramblin' & Amblin' series and platform surfaces.

require 'cgi'
require 'date'
require 'fileutils'
require 'json'
require 'optparse'
require 'securerandom'
require 'yaml'

class EpisodeBookmarks
  ROOT = File.expand_path('..', __dir__)
  SEQUENCE = File.join(ROOT, '_data', 'sound_above_sequence.json')
  EPISODES = File.join(ROOT, '_data', 'episodes')
  DEFAULT_OUTPUT = File.join(ROOT, 'obs', 'bookmarks', 'the-sound-above-rewatch.html')
  CHROMIUM_BOOKMARKS = File.expand_path('~/Library/Application Support/Chromium/Default/Bookmarks')
  STUDIO_CHROMIUM_BOOKMARKS = File.expand_path('~/Library/Application Support/Chromium-TheSoundAbove/Default/Bookmarks')
  SITE = 'https://www.just3ws.localhost'
  HISTORIAN = 'https://nogon.localhost'

  PRESERVED_BAR_ITEMS = [
    'LAN System Map',
    'Media Pipeline Cockpit',
    'Nogon · Software Craftsmanship & Oral History Portal',
    'Mike Hall | Software Engineer - Mike Hall Technical Archive',
    'YouTube Publishing Pipeline & Overview Dashboard',
    'Episode Launch Control Cockpit (/obs/cockpit/)'
  ].freeze

  def initialize(output = DEFAULT_OUTPUT)
    @output = File.expand_path(output)
    @sequence = JSON.parse(File.read(SEQUENCE))
  end

  def build_localhost_ecosystem
    folders = []
    folders << folder('Core Platforms', [
      link('zdots.localhost (Platform Bus & Control Plane)', 'https://zdots.localhost/'),
      link('just3ws.localhost (Public CareerOS & Archive)', "#{SITE}/")
    ])

    folders << folder('Operational Cockpits', [
      link('media-pipeline.localhost (Media Pipeline)', 'https://media-pipeline.localhost/'),
      link('nogon.localhost (Search Engine)', HISTORIAN),
      link('dehum Cockpit (Acoustic Forensics)', "#{SITE}/dehum/dashboard.html"),
      link('LAN System Map (Topology)', 'https://lan.just3ws.com/map')
    ])

    folders << folder('Realtime & Gaming', [
      link('play.phalanxduel.localhost (Game Client)', 'https://play.phalanxduel.localhost/'),
      link('admin.phalanxduel.localhost (Admin Console)', 'https://admin.phalanxduel.localhost/'),
      link('phalanxduel.localhost (Rules & Architecture)', 'https://phalanxduel.localhost/'),
      link('phalanxduel.localhost/demo/ (Demo Cockpit)', 'https://phalanxduel.localhost/demo/')
    ])

    folders << folder('AI & Inference', [
      link('llama.localhost (Local LLM Inference)', 'https://llama.localhost/'),
      link('embed.localhost (Vector Embeddings)', 'https://embed.localhost/')
    ])

    folders << folder('Observability & Telemetry', [
      link('o2.localhost (OpenObserve Telemetry)', 'https://o2.localhost/'),
      link('jaeger.localhost (Distributed Tracing)', 'https://jaeger.localhost/')
    ])

    folders << folder('Datalake & Forensics', [
      link('Words That Let Us Steer (SCMC AI Talk)', "#{SITE}/2026/12/28/words-that-let-us-steer-software-craftsmanship-with-ai.html"),
      link('Words Talk Live Script & Notes', "#{SITE}/presentations/ai-craft-vocabulary/live-talk-script/"),
      link('Knowledge Graph & Intelligence', "#{SITE}/intelligence/"),
      link('Concept Registry Index (JSON)', "#{SITE}/assets/data/concepts/index.json"),
      link('career_datalake.json (JSON Manifest)', "#{SITE}/career_datalake.json"),
      link('career_datalake.jsonl (JSONL Stream)', "#{SITE}/career_datalake.jsonl"),
      link('Full Career & Project Timeline (1997-2026)', "#{SITE}/timeline/"),
      link('Chicago Community Timeline (17-Year History)', "#{SITE}/timeline/community/"),
      link('Software Craftsmanship McHenry County (SCMC)', "#{SITE}/scmc/"),
      link('Software Craftsmanship Forensics', "#{SITE}/reports/software-craftsmanship-forensics/"),
      link('Panoramic View 4D Cartography', "#{SITE}/panoramic-view/"),
      link('Signatory Network (SCM x UGtastic x SCMC)', "#{SITE}/reports/software-craftsmanship-forensics/signatory-network/"),
      link('Agile Manifesto & Craftsmanship Intersection', "#{SITE}/reports/software-craftsmanship-forensics/agile-manifesto-intersection/"),
      link('Speakers Directory', "#{SITE}/speakers/"),
      link('Interview Topics Directory', "#{SITE}/interviews/topics/"),
      link('LinkedIn Profile Mapping & Export', "#{SITE}/linkedin/"),
      link('Resume Export (Markdown)', "#{SITE}/exports/resume.md")
    ])

    folders << folder('Panoramic View & PVL', [
      link('Panoramic View Method & Map (just3ws.localhost)', "#{SITE}/panoramic-view/"),
      link('Panoramic View: System as a Machine', "#{SITE}/panoramic-view/system-as-machine/"),
      link('Panoramic View Presentation Series (Ep 38)', "#{SITE}/ai/panoramic-view/presentation-series/"),
      link('Media Pipeline: Panoramic View Hub', 'https://media-pipeline.localhost/panoramic'),
      link('Media Pipeline: 4D Orbit (Tron Mode)', 'https://media-pipeline.localhost/panoramic/orbit?mode=tron'),
      link('Media Pipeline: Compare Runs', 'https://media-pipeline.localhost/panoramic/compare'),
      link('Panoramic View Labs Portal (GitHub Pages)', 'https://panoramicviewlabs.github.io/'),
      link('PVL Live Evidence Viewer', 'https://panoramicviewlabs.github.io/viewer/?preset=comparison&cohort=operational'),
      link('PVL Concepts & Definitions (41 Clustered Concepts)', 'https://panoramicviewlabs.github.io/concepts/'),
      link('PVL Sensemaking Guide', 'https://panoramicviewlabs.github.io/sensemaking/'),
      link('PVL Flash Cards (94-Card Deck)', 'https://panoramicviewlabs.github.io/cards/')
    ])

    folders << folder('Package Caches', [
      link('gemstash.localhost (RubyGems Cache)', 'https://gemstash.localhost/')
    ])

    folder('Localhost (*.localhost)', folders)
  end

  def build_obs_studio
    retro_folder = folder('Jan 1 Kickoff: 2026 Supercut & Recursive Year in Review', [
      link('2026 Recursive Review Cockpit (/obs/cockpit/)', "#{SITE}/obs/cockpit/?ep=workbench-2026-retrospective"),
      link('PRIMARY Supercut of Supercuts (14m 34s, i50h_ZULCp8)', 'https://youtu.be/i50h_ZULCp8'),
      link('Dynamic Visual Lab (OpenPencil 4x4, D2, Mermaid & Telemetry)', "#{SITE}/series/studio-workbench/2026-retrospective/visual-lab/"),
      link('OpenPencil 4x4 Executive Board (1920x1080 PNG)', "#{SITE}/assets/diagrams/2026-retrospective/executive-swimlane-board.png"),
      link('4-Layer Recursive Research Plan & Stratigraphy', "#{SITE}/series/studio-workbench/2026-retrospective/research-plan/"),
      link('Living 2027 Baseline Seed (Next Cycle Input)', "#{SITE}/series/studio-workbench/2026-retrospective/2027-seed/"),
      link('Companion 3m 45s Synthetic Brief (imybshTIpus)', 'https://youtu.be/imybshTIpus'),
      link('2026 Retrospective Executive Essay', "#{SITE}/2026/12/31/2026-retrospective-from-tokens-to-ontology.html"),
      link('Interactive Perspective & Silence Visual Lab', "#{SITE}/panoramic-view/perspective-and-silence/"),
      link('2026 Recursive Episode Page', "#{SITE}/series/studio-workbench/2026-retrospective/"),
      link('2026 Recursive 3-Pane Workbench', "#{SITE}/series/studio-workbench/2026-retrospective/workbench/"),
      link('2026 Live Rundown (6 Acts)', 'file:///Users/mike/github.com/just3ws/just3ws.github.io/obs/teleprompter/workbench-2026-retrospective-rundown.md'),
      link('2026 Live Textream Script', 'file:///Users/mike/github.com/just3ws/just3ws.github.io/obs/teleprompter/workbench-2026-retrospective.textream'),
      link('2026 OBS Live Run Sheet', 'file:///Users/mike/github.com/just3ws/just3ws.github.io/obs/teleprompter/workbench-2026-retrospective-obs-run-sheet.md')
    ])

    jan1_folder = folder('Next Recording (Fri Jan 1): Actor Journeys & Unspoken Angles', [
      link('Jan 1 Launch Control Cockpit (/obs/cockpit/)', "#{SITE}/obs/cockpit/?ep=workbench-panoramic-perspective-and-paths"),
      link('Interactive Perspective & Silence Visual Lab', "#{SITE}/panoramic-view/perspective-and-silence/"),
      link('Jan 1 Episode Page', "#{SITE}/series/studio-workbench/panoramic-perspective-and-paths/"),
      link('Jan 1 3-Pane Broadcast Workbench', "#{SITE}/series/studio-workbench/panoramic-perspective-and-paths/workbench/"),
      link('Prior Dec 31 Video (NsLPOy8A46s)', 'https://youtu.be/NsLPOy8A46s'),
      link('Ontology Essay (Signal & Noise x Panoramic View)', "#{SITE}/2026/12/31/ontology-shared-meaning-and-panoramic-view.html"),
      link('Signal & Noise Prep Brief (Site)', "#{SITE}/series/studio-workbench/panoramic-perspective-and-paths/signal-and-noise-prep/"),
      link('Signal & Noise: Is Ontology the AI Breakthrough (upVkmKSH2Ds)', 'https://youtu.be/upVkmKSH2Ds'),
      link('Signal & Noise: Philosophy of Being One in a Krillion (OJlYcUbB6WE)', 'https://youtu.be/OJlYcUbB6WE'),
      link('Jan 1 Prep Guide Post', "#{SITE}/2026/12/31/from-actor-journeys-to-unspoken-angles.html"),
      link('Reaction: Browser-to-Backend Inventory (7 Seams)', "#{SITE}/ai/2026/08/20/system-cartography-part-2-browser-to-backend-inventory/"),
      link('Reaction: Bill Scott (WebVisions 2013)', 'https://youtu.be/jH67SQDdOyQ'),
      link('Reaction: Dan North (GOTO 2013)', 'https://youtu.be/Bp2lAiqGEMk'),
      link('Reaction: Michael T. Nygard (GOTO 2014)', 'https://youtu.be/FwqdaF4lmzk'),
      link('Reaction: Restoring a Hidden 4%', "#{SITE}/ai/2026/08/30/hunting-the-4-percent-defect-rails-cookie-overflow/"),
      link('Reaction: Gil Tene (GOTO 2015)', 'https://youtu.be/Y8VYOpJ5LMo'),
      link("Reaction: The Dashboard That Couldn't Hear", 'https://youtu.be/f9bJCB_ToYk'),
      link('Reaction: Tea Leaves, Runes, and the Elephant', "#{SITE}/2026/12/05/tea-leaves-runes-and-the-elephant-the-fractal-feedback-loop-of-ai.html"),
      link('Jan 1 Teleprompter Rundown', 'file:///Users/mike/github.com/just3ws/just3ws.github.io/obs/teleprompter/workbench-panoramic-perspective-and-paths-rundown.md'),
      link('Jan 1 Textream Script', 'file:///Users/mike/github.com/just3ws/just3ws.github.io/obs/teleprompter/workbench-panoramic-perspective-and-paths.textream'),
      link('Jan 1 OBS Run Sheet', 'file:///Users/mike/github.com/just3ws/just3ws.github.io/obs/teleprompter/workbench-panoramic-perspective-and-paths-obs-run-sheet.md')
    ])

    pv_folder = folder('Dec 31 Recording: Panoramic View Rewatch', [
      link('Episode Launch Control Cockpit (/obs/cockpit/)', "#{SITE}/obs/cockpit/?ep=workbench-panoramic-view-words-and-decisions"),
      link('Episode Page (/series/studio-workbench/panoramic-view-words-and-decisions/)', "#{SITE}/series/studio-workbench/panoramic-view-words-and-decisions/"),
      link('3-Pane Broadcast Workbench', "#{SITE}/series/studio-workbench/panoramic-view-words-and-decisions/workbench/"),
      link('Presentation Series Page (just3ws.localhost)', "#{SITE}/ai/panoramic-view/presentation-series/"),
      link('Source Video: Catching Silent 4% Drops (8f9sP3Lqa3E)', 'https://youtu.be/8f9sP3Lqa3E'),
      link('PVL Live Evidence Viewer', 'https://panoramicviewlabs.github.io/viewer/?preset=comparison&cohort=operational'),
      link('Media Pipeline Panoramic Hub', 'https://media-pipeline.localhost/panoramic'),
      link('Diagram Preview (PNG)', "#{SITE}/assets/diagrams/panoramic-view-foundations-rewatch/one-intention-one-boundary.png"),
      link('Diagram Source (OpenPencil .fig)', 'file:///Users/mike/github.com/just3ws/just3ws.github.io/assets/diagrams/panoramic-view-foundations-rewatch/one-intention-one-boundary.fig'),
      link('Teleprompter Rundown', 'file:///Users/mike/github.com/just3ws/just3ws.github.io/obs/teleprompter/workbench-panoramic-view-words-and-decisions-rundown.md'),
      link('Textream Script', 'file:///Users/mike/github.com/just3ws/just3ws.github.io/obs/teleprompter/workbench-panoramic-view-words-and-decisions.textream'),
      link('OBS Run Sheet', 'file:///Users/mike/github.com/just3ws/just3ws.github.io/obs/teleprompter/workbench-panoramic-view-words-and-decisions-obs-run-sheet.md')
    ])

    entries = [
      retro_folder,
      jan1_folder,
      pv_folder,
      link('Episode Launch Control Cockpit (/obs/cockpit/)', "#{SITE}/obs/cockpit/"),
      link('Recording Playbook (/obs/)', "#{SITE}/obs/"),
      link('Teleprompter Studio (Web Prompter)', "#{SITE}/youtube/dashboard/#tab-prompter"),
      link('Media Pipeline SSE Stream (Live Telemetry)', 'https://media-pipeline.localhost/stream'),
      link('Active Overlay State (JSON)', "#{SITE}/obs/overlays/overlay-state.json"),
      link('Lower Third Overlay (HTML)', "#{SITE}/obs/overlays/lower-third.html"),
      link('Now Watching Overlay (HTML)', "#{SITE}/obs/overlays/now-watching.html"),
      link('Stream Starting Overlay (HTML)', "#{SITE}/obs/overlays/stream-starting.html"),
      link('Stream Outro Overlay (HTML)', "#{SITE}/obs/overlays/stream-outro.html"),
      link('Stream BRB Overlay (HTML)', "#{SITE}/obs/overlays/stream-brb.html"),
      link('Camera Background Overlay (HTML)', "#{SITE}/obs/overlays/camera-background.html"),
      link('Teleprompter Local Directory', 'file:///Users/mike/github.com/just3ws/just3ws.github.io/obs/teleprompter/'),
      link('Public Backer Credits & Support', "#{SITE}/support/")
    ]
    folder('OBS Overlays & Prompter', entries)
  end

  def build_phalanx_duel
    entries = [
      link('Play Client (play.phalanxduel.localhost)', 'https://play.phalanxduel.localhost/'),
      link('Admin Console (admin.phalanxduel.localhost)', 'https://admin.phalanxduel.localhost/'),
      link('Rules & Architecture (phalanxduel.localhost)', 'https://phalanxduel.localhost/'),
      link('Generated Demo Cockpit (/demo/)', 'https://phalanxduel.localhost/demo/'),
      link('Live Public Platform (phalanxduel.com)', 'https://phalanxduel.com'),
      link('SCMC Presentation & Quickstart', "#{SITE}/phalanx-duel/"),
      link('Retrospective Systems Essay', "#{SITE}/2026/10/20/phalanx-duel-make-the-rules-legible-scmc-presentation-and-game-architecture.html"),
      link('YouTube Architecture Playlist', 'https://www.youtube.com/playlist?list=PLHenvAZhJjHo'),
      link('Local Game Source Directory', 'file:///Users/mike/github.com/phalanxduel/game/')
    ]
    folder('Phalanx Duel', entries)
  end

  def build_sound_above
    folders = []
    folders << folder('Start here', [
      link('Published Episodes Timeline (/series/)', "#{SITE}/series/"),
      link('The Sound Above series', "#{SITE}/series/the-sound-above/"),
      link('UGtastic interview archive', "#{SITE}/interviews/"),
      link('Nogon research search', HISTORIAN),
      link('Public Support & Credits', "#{SITE}/support/")
    ])

    interviews = @sequence.fetch('episodes', [])
    folders << folder('Season One: working target of up to 17 interviews',
                      interviews.select { |episode| episode.fetch('number') <= 17 }
                                .map { |episode| episode_folder(episode.fetch('number')) })
    folders << folder('Archive candidates: not scheduled',
                      interviews.select { |episode| episode.fetch('number') > 17 }
                                .map { |episode| episode_folder(episode.fetch('number')) })

    coda_numbers = @sequence.fetch('codas', []).each_index.map { |index| 36 + index }
    extra_numbers = Dir[File.join(EPISODES, 'episode-*.yml')].filter_map do |path|
      num = File.basename(path, '.yml')[/\Aepisode-(\d+)\z/, 1]&.to_i
      num && num > 35 ? num : nil
    end
    post_archive_numbers = (coda_numbers + extra_numbers).uniq.sort
    codas = post_archive_numbers.map { |number| episode_folder(number) }
    folders << folder('Possible later extras', codas) unless codas.empty?

    folder('The Sound Above', folders)
  end

  def build_studio_workbench
    folders = []
    folders << folder('Start here', [
      link('Published Episodes Timeline (/series/)', "#{SITE}/series/"),
      link('Studio Workbench Series Hub', "#{SITE}/series/studio-workbench/"),
      link('Episode 1: Sergio Pereira (Published)', "#{SITE}/series/the-sound-above/episode-01/"),
      link('Episode 2: Ray Hightower (Scheduled)', "#{SITE}/series/the-sound-above/episode-02/"),
      link('Jan 1 Iteration: Actor Journeys & Unspoken Angles', "#{SITE}/series/studio-workbench/panoramic-perspective-and-paths/"),
      link('Interactive Perspective & Silence Visual Lab', "#{SITE}/panoramic-view/perspective-and-silence/"),
      link('Dec 31 Session: Words & Decision Intersections', "#{SITE}/series/studio-workbench/panoramic-view-words-and-decisions/"),
      link('Studio Workbench YouTube Playlist', 'https://www.youtube.com/playlist?list=PLHsdpV47tSqk'),
      link('Media Pipeline Cockpit', 'https://media-pipeline.localhost/'),
      link('Live Broadcast Workbench', "#{SITE}/dehum/dashboard.html"),
      link('YouTube Publishing Pipeline & Overview Dashboard', "#{SITE}/youtube/dashboard/#tab-queue"),
      link('Nogon research search', HISTORIAN)
    ])

    # 1. Hello, World!
    hw_query = CGI.escape(JSON.generate(text: 'Mike Hall Studio Workbench Hello World 2026', limit: 12))
    folders << folder('Hello, World! (Preparation & Desk Tour)', [
      link('Media Pipeline Architecture & Cockpit', 'https://media-pipeline.localhost/'),
      link('Active Overlay State', "#{SITE}/obs/overlays/overlay-state.json"),
      link('Nogon search results', "#{HISTORIAN}/search?query=#{hw_query}"),
      link('Studio Workbench Target Specification', "#{SITE}/series/studio-workbench/"),
      link('Site Main Archive', SITE)
    ])

    # 2. Testing the Audio Fix Under the Power Lines
    af_query = CGI.escape(JSON.generate(text: 'Mike Hall Testing the Audio Fix Under the Power Lines Field Recording 2026', limit: 12))
    folders << folder('Testing the Audio Fix Under the Power Lines', [
      link('Under the High-Tension Wires Case Study', "#{SITE}/ai/2026/10/12/under-the-high-tension-wires-building-deterministic-tools-from-nondeterministic-systems/"),
      link('Live Broadcast Workbench & A/B Listening Test', "#{SITE}/dehum/dashboard.html"),
      link('Source recording (YouTube 7YeFpKn5FbU)', 'https://www.youtube.com/watch?v=7YeFpKn5FbU'),
      link('Interactive Dehum Audio Forensics Lab', "#{SITE}/dehum/"),
      link('Nogon search results', "#{HISTORIAN}/search?query=#{af_query}")
    ])

    # 3. Fluffle: Five Raspberry Pis and 1K+ Transcript Pairs (Episode 2)
    fl_query = CGI.escape(JSON.generate(text: 'Mike Hall Fluffle: Five Raspberry Pis and 1K+ Transcript Pairs Studio Workbench 2026', limit: 12))
    folders << folder('Fluffle: Five Raspberry Pis and 1K+ Transcript Pairs', [
      link('Interactive Episode Walkthrough & Architecture Canvas', "#{SITE}/series/studio-workbench/fluffle-cluster/"),
      link('7-Perspective Mermaid Briefing Dossier', "#{SITE}/docs/studio-workbench-fluffle-theseus-briefing/"),
      link('Interactive Architecture Canvas (Pan & Zoom)', "#{SITE}/series/studio-workbench/fluffle-cluster/#fluffle-canvas-map"),
      link('The Fluffle Precursor Retrospective', "#{SITE}/2026/10/16/the-fluffle-precursor-distributed-whisper-and-the-dead-rabbit-cluster.html"),
      link('Spoken Rundown & Staging Script (GitHub)', 'https://github.com/just3ws/just3ws.github.io/blob/master/obs/teleprompter/workbench-fluffle-cluster-rundown.md'),
      link('Native Textream Teleprompter Script (GitHub)', 'https://github.com/just3ws/just3ws.github.io/blob/master/obs/teleprompter/workbench-fluffle-cluster.textream'),
      link('Episode YAML Dossier (GitHub)', 'https://github.com/just3ws/just3ws.github.io/blob/master/_data/episodes/workbench-fluffle-cluster.yml'),
      link('Active Lower-Third Overlay', "#{SITE}/obs/overlays/lower-third.html"),
      link('Active Overlay State (JSON)', "#{SITE}/obs/overlays/overlay-state.json"),
      link('GitHub: just3ws/fluffle Repository', 'https://github.com/just3ws/fluffle'),
      link('Local WITC Archive Index', 'file:///Volumes/Dock_1TB/WITC/'),
      link('Dead Rabbit Radio Daily Paranormal Podcast', 'https://deadrabbitradio.com'),
      link('Nogon search results', "#{HISTORIAN}/search?query=#{fl_query}")
    ])

    # 4. Mirage of Competence
    folders << folder('The Mirage of Competence (AI Experiment)', [
      link('The Mirage of Competence on LinkedIn', 'https://www.linkedin.com/posts/just3ws_softwareengineering-generativeai-systemsarchitecture-ugcPost-7515895083825770496-e85P/'),
      link('Live Broadcast Workbench & Waveform HUD', "#{SITE}/dehum/dashboard.html")
    ])

    # 5. The Ship of Theseus: From Wooden Boat to Space Station
    sot_query = CGI.escape(JSON.generate(text: 'Mike Hall Ship of Theseus Wooden Boat Space Station Studio Workbench 2026', limit: 12))
    folders << folder('The Ship of Theseus: From Wooden Boat to Space Station', [
      link('YouTube Full Master: The Ship of Theseus (1h 19m)', 'https://www.youtube.com/watch?v=R_WagKejbtw'),
      link('YouTube Preview: Ship of Theseus (7m 52s)', 'https://www.youtube.com/watch?v=sIySOU-107c'),
      link('YouTube System Deposition Master (3m 12s)', 'https://www.youtube.com/watch?v=fKNUR871P7Q'),
      link('Interactive Episode Walkthrough & Recursive HUD', "#{SITE}/series/studio-workbench/episode-01/"),
      link('Local Master & Deposition Player', "#{SITE}/series/studio-workbench/episode-01/#systems-deposition"),
      link('Executive Briefing Dossier & Adversarial Cross-Examination', "#{SITE}/docs/studio-workbench-ship-of-theseus-briefing/"),
      link('Spoken Rundown & Staging Script (GitHub)', 'https://github.com/just3ws/just3ws.github.io/blob/master/obs/teleprompter/workbench-ship-of-theseus-rundown.md'),
      link('Native Textream Teleprompter Script (GitHub)', 'https://github.com/just3ws/just3ws.github.io/blob/master/obs/teleprompter/workbench-ship-of-theseus.textream'),
      link('Episode YAML Dossier (GitHub)', 'https://github.com/just3ws/just3ws.github.io/blob/master/_data/episodes/workbench-ship-of-theseus.yml'),
      link('Active Lower-Third Overlay', "#{SITE}/obs/overlays/lower-third.html"),
      link('Active Overlay State (JSON)', "#{SITE}/obs/overlays/overlay-state.json"),
      link('From Fiverr to whisper.cpp (15-Year Oral History Case Study)', "#{SITE}/ai/2026/09/02/from-fiverr-to-whisper-cpp-verifiable-oral-history/"),
      link('Interactive Career & Milestone Chronology', "#{SITE}/timeline/"),
      link('Software Craftsmanship McHenry County (SCMC Founding)', "#{SITE}/scmc/"),
      link('Panoramic View & 4D System Cartography Framework', "#{SITE}/panoramic-view/"),
      link('Autonomous Media Pipeline Cockpit', 'https://media-pipeline.localhost/'),
      link('Nogon research search', "#{HISTORIAN}/search?query=#{sot_query}")
    ])

    # 6. The Lost Coderwall Guides: Open Source, Vagrant, and What Survives
    cw_query = CGI.escape(JSON.generate(text: 'Mike Hall Coderwall Open Source Vagrant Google Hangouts 2014 Studio Workbench 2026', limit: 12))
    folders << folder('The Lost Coderwall Guides: Open Source, Vagrant, and What Survives', [
      link('Interactive Episode Walkthrough & Digital Archaeology', "#{SITE}/series/studio-workbench/the-lost-coderwall-guides/"),
      link('Executive Briefing Dossier & Digital Forensic Archaeology', "#{SITE}/docs/studio-workbench-coderwall-briefing/"),
      link('Spoken Rundown & Staging Script (GitHub)', 'https://github.com/just3ws/just3ws.github.io/blob/master/obs/teleprompter/workbench-coderwall-open-source-transition-rundown.md'),
      link('Native Textream Teleprompter Script (GitHub)', 'https://github.com/just3ws/just3ws.github.io/blob/master/obs/teleprompter/workbench-coderwall-open-source-transition.textream'),
      link('Episode YAML Dossier (GitHub)', 'https://github.com/just3ws/just3ws.github.io/blob/master/_data/episodes/workbench-coderwall-open-source-transition.yml'),
      link('Coderwall Legacy Repository (GitHub)', 'https://github.com/coderwall/coderwall-legacy'),
      link('Coderwall README with YouTube Playlist Seam', 'https://raw.githubusercontent.com/coderwall/coderwall-legacy/master/README.md'),
      link('Original YouTube Playlist (PLhlPwpqjsgvXK4n8FJBbj7KkvuOw8h3FO)', 'https://www.youtube.com/playlist?list=PLhlPwpqjsgvXK4n8FJBbj7KkvuOw8h3FO'),
      link('Wayback Machine Playlist Archive (July 23, 2021)', 'https://web.archive.org/web/20181006091357/https://www.youtube.com/playlist?list=PLhlPwpqjsgvXK4n8FJBbj7KkvuOw8h3FO'),
      link('Ep. 0: Welcome to Coderwall (Wayback 2021)', 'https://web.archive.org/web/20210723142835/https://www.youtube.com/watch?v=OWqTkhbcXUM'),
      link('Ep. 1: GitHub Fork, Clone & PR (Wayback 2021)', 'https://web.archive.org/web/20210723161840/https://www.youtube.com/watch?v=V0c8cKe-heI'),
      link('Ep. 2: Vagrant Up (Wayback 2021)', 'https://web.archive.org/web/20210723144507/https://www.youtube.com/watch?v=8YeVny-X7D0'),
      link('Ep. 3: .env & Stripe Test Integration (Wayback 2021)', 'https://web.archive.org/web/20210723141003/https://www.youtube.com/watch?v=6xXOfQFj98g'),
      link('From Coderwall to Assembly Case Study', "#{SITE}/ai/2026/08/18/from-coderwall-to-assembly-the-evolution-of-developer-reputation/"),
      link('Active Lower-Third Overlay', "#{SITE}/obs/overlays/lower-third.html"),
      link('Active Overlay State (JSON)', "#{SITE}/obs/overlays/overlay-state.json"),
      link('YouTube Studio Content Manager (Unlock Videos)', 'https://studio.youtube.com/'),
      link('Nogon research search', "#{HISTORIAN}/search?query=#{cw_query}")
    ])

    folder('Studio Workbench', folders)
  end

  def build_ramblin_amblin
    folders = []
    folders << folder('Playlists & Archive', [
      link('Active Series Playlist (YouTube)', 'https://www.youtube.com/playlist?list=PLNtb969T2-l0'),
      link('Archive Vault Playlist (YouTube)', 'https://www.youtube.com/playlist?list=PLYCKmHMYvC7s'),
      link('Interviews & Transcripts Full Archive', "#{SITE}/interviews/"),
      link('Nogon research search', HISTORIAN)
    ])

    folders << folder('Selected Field Notes & Transcripts', [
      link('Good Morning & Mosquito Hood Recording (YouTube)', 'https://www.youtube.com/watch?v=8FyUrHlDFzE&list=PLNtb969T2-l0')
    ])

    folder("Ramblin' & Amblin'", folders)
  end

  def build_errata
    folders = []
    folders << folder('Start here', [
      link('The Sound Above & Series Hub', "#{SITE}/series/the-sound-above/"),
      link('Studio Workbench Hub', "#{SITE}/series/studio-workbench/"),
      link('Words That Let Us Steer (SCMC 2026)', "#{SITE}/2026/12/28/words-that-let-us-steer-software-craftsmanship-with-ai.html"),
      link('Panoramic View Labs (Concepts & Viewer)', 'https://panoramicviewlabs.github.io/concepts/'),
      link('Nogon research search', HISTORIAN),
      link('YouTube Studio Live Broadcast Deck', 'https://studio.youtube.com/channel/UCAyLLkogK2UnjpGmyCTwjiw/livestreaming')
    ])

    folders << folder('Phalanx Duel at SCMC: Make the Rules Legible', [
      link('SCMC Presentation & Quickstart', "#{SITE}/phalanx-duel/"),
      link('Retrospective Systems Essay (Oct 20, 2026)', "#{SITE}/2026/10/20/phalanx-duel-make-the-rules-legible-scmc-presentation-and-game-architecture.html"),
      link('Play Client (play.phalanxduel.localhost)', 'https://play.phalanxduel.localhost/'),
      link('Admin Deck (admin.phalanxduel.localhost)', 'https://admin.phalanxduel.localhost/'),
      link('Scenario Demo Cockpit (/demo/)', 'https://phalanxduel.localhost/demo/'),
      link('YouTube Architecture Playlist', 'https://www.youtube.com/playlist?list=PLHenvAZhJjHo')
    ])

    folders << folder('The Fluffle Precursor (Distributed Whisper)', [
      link('Studio Workbench Ep 2 Walkthrough & Architecture Canvas', "#{SITE}/series/studio-workbench/fluffle-cluster/"),
      link('7-Perspective Mermaid Briefing Dossier', "#{SITE}/docs/studio-workbench-fluffle-theseus-briefing/"),
      link('Interactive Architecture Canvas (Pan & Zoom)', "#{SITE}/series/studio-workbench/fluffle-cluster/#fluffle-canvas-map"),
      link('The Fluffle Precursor Retrospective', "#{SITE}/2026/10/16/the-fluffle-precursor-distributed-whisper-and-the-dead-rabbit-cluster.html"),
      link('GitHub: just3ws/fluffle Repository', 'https://github.com/just3ws/fluffle'),
      link('Local WITC Archive Index', 'file:///Volumes/Dock_1TB/WITC/'),
      link('Dead Rabbit Radio Daily Paranormal Podcast', 'https://deadrabbitradio.com')
    ])

    folders << folder('Alan Watts: Seeing Through the Net (AI Era Watch)', [
      link('Source Video: Alan Watts - Seeing Through the Net (YouTube OWlpa3wd9K4)', 'https://www.youtube.com/watch?v=OWlpa3wd9K4'),
      link('Spoken Rundown & Cue Sheet (GitHub)', 'https://github.com/just3ws/just3ws.github.io/blob/master/obs/teleprompter/errata-alan-watts-seeing-through-the-net-rundown.md'),
      link('Native Textream Teleprompter Script (GitHub)', 'https://github.com/just3ws/just3ws.github.io/blob/master/obs/teleprompter/errata-alan-watts-seeing-through-the-net.textream'),
      link('Episode YAML Dossier (GitHub)', 'https://github.com/just3ws/just3ws.github.io/blob/master/_data/episodes/errata-alan-watts-seeing-through-the-net.yml'),
      link('Cleaned Transcript (ztranscribe OWlpa3wd9K4)', 'file:///Users/mike/Downloads/transcripts/OWlpa3wd9K4/OWlpa3wd9K4.cleaned.txt')
    ])

    folders << folder('Under the High-Tension Wires (Audio Forensics)', [
      link('345kV EMI Case Study', "#{SITE}/ai/2026/10/12/under-the-high-tension-wires-building-deterministic-tools-from-nondeterministic-systems/"),
      link('Interactive Dehum Audio Forensics Lab', "#{SITE}/dehum/"),
      link('Live Broadcast Workbench & A/B Listening Test', "#{SITE}/dehum/dashboard.html"),
      link('Source Field Recording (YouTube)', 'https://www.youtube.com/watch?v=7YeFpKn5FbU')
    ])

    folders << folder('The Blink Test & Deterministic Verification', [
      link('Blink Test Concept & Case Studies', "#{SITE}/case-studies/"),
      link('4D System Cartography Framework', "#{SITE}/panoramic-view/"),
      link('Platform Link Control Plane', "#{SITE}/dashboard/")
    ])

    folder('Errata', folders)
  end

  def all_series_folders
    [
      build_localhost_ecosystem,
      build_obs_studio,
      build_phalanx_duel,
      build_sound_above,
      build_studio_workbench,
      build_errata,
      build_ramblin_amblin
    ]
  end

  def generate
    series_folders = all_series_folders
    FileUtils.mkdir_p(File.dirname(@output))
    File.write(@output, document(series_folders))
    puts "Wrote #{series_folders.size} bookmark collections to #{@output}"
  end

  def install_to_chromium
    targets = [CHROMIUM_BOOKMARKS, STUDIO_CHROMIUM_BOOKMARKS].uniq
    studio_default_dir = File.dirname(STUDIO_CHROMIUM_BOOKMARKS)
    if File.directory?(studio_default_dir) && !File.file?(STUDIO_CHROMIUM_BOOKMARKS)
      initial_data = {
        'checksum' => '',
        'roots' => {
          'bookmark_bar' => { 'children' => [], 'date_added' => '0', 'date_modified' => '0', 'id' => '1', 'name' => 'Bookmarks bar', 'type' => 'folder' },
          'other' => { 'children' => [], 'date_added' => '0', 'date_modified' => '0', 'id' => '2', 'name' => 'Other bookmarks', 'type' => 'folder' },
          'synced' => { 'children' => [], 'date_added' => '0', 'date_modified' => '0', 'id' => '3', 'name' => 'Mobile bookmarks', 'type' => 'folder' }
        },
        'version' => 1
      }
      File.write(STUDIO_CHROMIUM_BOOKMARKS, JSON.pretty_generate(initial_data))
    end

    existing_targets = targets.select { |t| File.file?(t) }
    if existing_targets.empty?
      warn "Error: Chromium Bookmarks file not found: #{CHROMIUM_BOOKMARKS}"
      return false
    end

    # Ensure Chromium is stopped to prevent file overwrite on quit
    was_running = system('pgrep Chromium > /dev/null 2>&1')
    if was_running
      puts 'Gracefully stopping Chromium before updating Bookmarks profile...'
      system("osascript -e 'tell application \"Chromium\" to quit' > /dev/null 2>&1")
      15.times do
        break unless system('pgrep Chromium > /dev/null 2>&1')

        sleep 0.4
      end
      if system('pgrep Chromium > /dev/null 2>&1')
        puts 'Terminating Chromium process...'
        system('pkill Chromium > /dev/null 2>&1')
        sleep 0.5
      end
    end

    existing_targets.each do |target_file|
      # Timestamped backup
      backup_path = "#{target_file}.backup-#{Time.now.strftime('%Y%m%d-%H%M%S')}"
      FileUtils.cp(target_file, backup_path)
      puts "Created backup of Chromium bookmarks at: #{backup_path}"

      b_data = JSON.parse(File.read(target_file))
      existing_ids = []
      scan_ids = lambda do |node|
        existing_ids << node['id'].to_i if node['id']
        node['children']&.each { |child| scan_ids.call(child) }
      end
      b_data['roots'].each_value { |root_node| scan_ids.call(root_node) }

      max_id = existing_ids.max || 1000
      id_gen = Enumerator.new { |y| (max_id + 1).step { |n| y << n.to_s } }
      timestamp = (Time.now.to_f * 1_000_000 + 11644473600000000).to_i.to_s

      bar = b_data['roots']['bookmark_bar']
      preserved_children = bar['children'].select { |c| PRESERVED_BAR_ITEMS.include?(c['name']) }
      unless preserved_children.any? { |c| c['url'].to_s.start_with?(HISTORIAN) }
        preserved_children << to_chromium_node(
          link('Nogon · Software Craftsmanship & Oral History Portal', HISTORIAN),
          id_gen,
          timestamp
        )
      end
      unless preserved_children.any? { |c| c['url'].to_s.include?('/obs/cockpit/') }
        preserved_children << to_chromium_node(
          link('Episode Launch Control Cockpit (/obs/cockpit/)', "#{SITE}/obs/cockpit/"),
          id_gen,
          timestamp
        )
      end

      bar['children'] = [
        to_chromium_node(build_localhost_ecosystem, id_gen, timestamp),
        to_chromium_node(build_obs_studio, id_gen, timestamp)
      ] + preserved_children + [
        to_chromium_node(build_phalanx_duel, id_gen, timestamp),
        to_chromium_node(build_sound_above, id_gen, timestamp),
        to_chromium_node(build_studio_workbench, id_gen, timestamp),
        to_chromium_node(build_errata, id_gen, timestamp),
        to_chromium_node(build_ramblin_amblin, id_gen, timestamp)
      ]

      File.write(target_file, JSON.pretty_generate(b_data))
      puts "Successfully updated Chromium Bookmarks at #{target_file} with #{all_series_folders.size} collections."
    end

    if was_running
      puts 'Relaunching Chromium...'
      system('open -a Chromium')
    end

    true
  end

  private

  def to_chromium_node(item, id_gen, timestamp)
    if item[:entries]
      {
        'children' => item[:entries].map { |child| to_chromium_node(child, id_gen, timestamp) },
        'date_added' => timestamp,
        'date_last_used' => '0',
        'date_modified' => timestamp,
        'guid' => SecureRandom.uuid,
        'id' => id_gen.next,
        'name' => item[:title],
        'type' => 'folder'
      }
    else
      {
        'date_added' => timestamp,
        'date_last_used' => '0',
        'guid' => SecureRandom.uuid,
        'id' => id_gen.next,
        'name' => item[:title],
        'type' => 'url',
        'url' => item[:url]
      }
    end
  end

  def episode_folder(number)
    dossier = load_yaml(format('episode-%02d.yml', number))
    title = format('Episode %02d: %s', number, dossier.fetch('title'))

    episode_entries = [link('Season One working outline', "#{SITE}/series/the-sound-above/")]
    if number.between?(1, 35)
      episode_entries << link('Canonical Interview (Video + Chapters + Transcript)', "#{SITE}/interviews/#{dossier['slug']}/")
      episode_entries << link('Live Broadcast Workbench (3-Pane Cockpit)', "#{SITE}/series/the-sound-above/episode-#{format('%02d', number)}/workbench/")
      episode_entries << link('Episode page', "#{SITE}/series/the-sound-above/episode-#{format('%02d', number)}/")
    elsif number > 35
      episode_entries << link('Possible later extras in the working outline', "#{SITE}/series/the-sound-above/#series-codas")
      video_id = dossier['youtube_video_id'].to_s.strip
      source_url = dossier['source_video_url'].to_s.strip
      if !video_id.empty?
        episode_entries << link('Source recording', "https://www.youtube.com/watch?v=#{video_id}")
      elsif !source_url.empty?
        episode_entries << link('Source recording', source_url)
      end
      if number == 38
        episode_entries << link('Episode Launch Control Cockpit', "#{SITE}/obs/cockpit/?ep=38")
        episode_entries << link('Episode 38 Page', "#{SITE}/series/the-sound-above/episode-38/")
        episode_entries << link('Ep 38 3-Pane Broadcast Workbench', "#{SITE}/series/the-sound-above/episode-38/workbench/")
        episode_entries << link('Panoramic View Presentation Series', "#{SITE}/ai/panoramic-view/presentation-series/")
        episode_entries << link('Diagram Preview (One Intention, One Boundary)', "#{SITE}/assets/diagrams/panoramic-view-foundations-rewatch/one-intention-one-boundary.png")
      end
    end

    rundown_path = File.join(ROOT, 'obs', 'teleprompter', format('episode-%02d-rundown.md', number))
    episode_entries << link('Broadcast Rundown & Rewatch Cue Sheet', "file://#{rundown_path}") if File.file?(rundown_path)

    textream_path = File.join(ROOT, 'obs', 'teleprompter', format('episode-%02d.textream', number))
    episode_entries << link('Textream Teleprompter Script', "file://#{textream_path}") if File.file?(textream_path)

    run_sheet_path = File.join(ROOT, 'obs', 'teleprompter', format('episode-%02d-obs-run-sheet.md', number))
    episode_entries << link('OBS Run Sheet', "file://#{run_sheet_path}") if File.file?(run_sheet_path)

    Array(dossier['archival_receipts']).each do |receipt|
      url = receipt['url'] || receipt['path']
      next unless url

      url = "#{SITE}#{url}" if url.start_with?('/')
      url = url.sub(%r{\Ahttps?://(?:www\.)?just3ws\.com(?=/|\z)}, SITE)
      episode_entries << link(receipt['title'] || 'Archival receipt', url)
    end

    errata_entries = []
    if dossier['errata']
      errata_entries << link('Unscripted Discussion Prompts & Audio Forensics', "#{SITE}/series/the-sound-above/episode-#{format('%02d', number)}/workbench/#pane-errata")
    end

    query = [dossier['interviewee'], dossier['title'], dossier['conference'], dossier['year']].compact.join(' ')
    payload = CGI.escape(JSON.generate(text: query, limit: 12))
    errata_entries << link('Nogon Oral History Deep Research Search', "#{HISTORIAN}/search?query=#{payload}")

    Array(dossier['research_attachments']).each do |attachment|
      url = attachment['url'] || attachment['path']
      next unless url

      url = "#{SITE}#{url}" if url.start_with?('/')
      url = url.sub(%r{\Ahttps?://(?:www\.)?just3ws\.com(?=/|\z)}, SITE)
      title_str = attachment['title'].to_s
      if attachment['kind'] == 'receipt' || title_str.include?('Schedule') || title_str.include?('Conference') || title_str.include?('Git Log')
        episode_entries << link(title_str.empty? ? 'Research source' : title_str, url)
      else
        errata_entries << link(title_str.empty? ? 'Research source' : title_str, url)
      end
    end

    if number <= 17
      subfolders = [
        folder('Episode', episode_entries),
        folder('Errata', errata_entries)
      ]
      folder(title, subfolders)
    else
      folder(title, episode_entries + errata_entries)
    end
  rescue Errno::ENOENT
    folder("Episode #{number} dossier missing", [link('Episode workbench', "#{SITE}/series/the-sound-above/")])
  end

  def load_yaml(filename)
    YAML.safe_load_file(File.join(EPISODES, filename), permitted_classes: [Date, Time], aliases: true)
  end

  def link(title, url)
    { title: title, url: url }
  end

  def folder(title, entries)
    { title: title, entries: deduplicate_entries(entries) }
  end

  def deduplicate_entries(entries)
    seen_urls = {}
    entries.each_with_object([]) do |entry, result|
      if entry[:entries]
        result << entry
      else
        key = canonical_url_key(entry[:url])
        next if seen_urls[key]

        seen_urls[key] = true
        result << entry
      end
    end
  end

  def canonical_url_key(url)
    url.to_s
       .sub(%r{\Ahttps?://(?:www\.)?just3ws\.com(?=/|\z)}, SITE)
       .sub(%r{/+\z}, '')
  end

  def document(folders)
    rendered_folders = folders.map { |f| render_node(f) }.join("\n")
    "<!DOCTYPE NETSCAPE-Bookmark-file-1>\n<META HTTP-EQUIV=\"Content-Type\" CONTENT=\"text/html; charset=UTF-8\">\n<TITLE>Channel Series & Platform Research Bookmarks</TITLE>\n<H1>Channel Series & Platform Research Bookmarks</H1>\n<DL><p>\n#{rendered_folders}\n</DL><p>\n"
  end

  def render_node(item)
    title = CGI.escapeHTML(item[:title])
    children = item[:entries].map do |entry|
      if entry[:entries]
        render_node(entry)
      else
        %(<DT><A HREF="#{CGI.escapeHTML(entry[:url])}">#{CGI.escapeHTML(entry[:title])}</A>)
      end
    end.join("\n")
    %(<DT><H3>#{title}</H3>\n<DL><p>\n#{children}\n</DL><p>)
  end
end

if __FILE__ == $PROGRAM_NAME
  output = EpisodeBookmarks::DEFAULT_OUTPUT
  install = false

  parser = OptionParser.new do |opts|
    opts.banner = 'Usage: bin/episode_bookmarks.rb [options] [output_file]'
    opts.separator ''
    opts.separator 'Generates and installs research bookmarks for Localhost (*.localhost),'
    opts.separator 'Phalanx Duel, The Sound Above, Studio Workbench, and Ramblin\' & Amblin\'.'
    opts.separator ''

    opts.on('-i', '--install', 'Install bookmarks directly into Chromium browser profile') do
      install = true
    end

    opts.on('-o', '--output FILE', 'Path for Netscape HTML bookmark export') do |f|
      output = f
    end

    opts.on_tail('-h', '--help', 'Show this help message') do
      puts opts
      exit 0
    end
  end

  parser.parse!
  output = ARGV[0] if ARGV[0] && !ARGV[0].start_with?('-')

  eb = EpisodeBookmarks.new(output)
  eb.generate
  eb.install_to_chromium if install
end
