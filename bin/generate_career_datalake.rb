#!/usr/bin/env ruby
# frozen_string_literal: true

# ---
# name: generate_career_datalake.rb
# domain: data
# purpose: CareerOS unified knowledge datalake synthesizer (JSON and JSONL)
# usage: bin/pipeline data generate OR ruby bin/generate_career_datalake.rb
# description: Compiles the comprehensive CareerOS datalake across 29 positions,
#   136 technical skills, 156 writings, and 218 video interview transcripts
#   into career_datalake.json and career_datalake.jsonl for fast local querying.
# ---

require 'yaml'
require 'json'
require 'time'
require 'date'
require 'fileutils'

ROOT = File.expand_path('..', __dir__)
SITE_URL = ENV.fetch('PUBLIC_SITE_URL', 'https://www.just3ws.com').sub(%r{/$}, '')

def safe_yaml_load(content)
  YAML.safe_load(content, permitted_classes: [Date, Time], aliases: true) || {}
rescue StandardError
  {}
end

# 1. Candidate Profile
profile_file = File.join(ROOT, '_data', 'resume', 'profile.yml')
profile_data = File.exist?(profile_file) ? safe_yaml_load(File.read(profile_file)) : {}

engagements_file = File.join(ROOT, '_data', 'engagements.yml')
engagements_data = File.exist?(engagements_file) ? safe_yaml_load(File.read(engagements_file)) : {}

# 2. Positions (All 29 positions)
positions = {}
tech_provenance = Hash.new do |h, k|
  h[k] = {
    "skill" => k,
    "first_seen_year" => 9999,
    "last_seen_year" => 0,
    "roles_used" => [],
    "total_occurrences" => 0
  }
end

Dir.glob(File.join(ROOT, '_data', 'resume', 'positions', '*.yml')).sort.each do |f|
  slug = File.basename(f, '.yml')
  data = safe_yaml_load(File.read(f))
  data["id"] = slug
  positions[slug] = data

  start_yr = (data["start_date"].to_s[0..3].to_i rescue 0)
  end_yr = data["end_date"].to_s.empty? || data["end_date"].to_s == "Present" ? Time.now.year : (data["end_date"].to_s[0..3].to_i rescue start_yr)
  start_yr = 2006 if start_yr == 0
  end_yr = start_yr if end_yr == 0

  Array(data["skills"]).each do |skill|
    entry = tech_provenance[skill]
    entry["first_seen_year"] = [entry["first_seen_year"], start_yr].min
    entry["last_seen_year"] = [entry["last_seen_year"], end_yr].max
    entry["roles_used"] << {
      "company" => data.dig("company", "name") || slug,
      "title" => data["title"],
      "start_date" => data["start_date"].to_s,
      # This is machine-readable data, so retain the canonical null rather
      # than leaking the human display word Present into the datalake.
      "end_date" => data["end_date"]
    }
    entry["total_occurrences"] += 1
  end
end

# 3. Archetypes
archetypes_file = File.join(ROOT, '_data', 'resume', 'archetypes.yml')
archetypes_data = File.exist?(archetypes_file) ? safe_yaml_load(File.read(archetypes_file)) : {}

# 4. Case Studies
case_studies_file = File.join(ROOT, '_data', 'case_studies.yml')
case_studies_data = File.exist?(case_studies_file) ? safe_yaml_load(File.read(case_studies_file)) : {}

# 5. Articles / Publications (156 posts)
posts = []
Dir.glob(File.join(ROOT, '_posts', '*.*')).sort.each do |f|
  raw = File.read(f)
  frontmatter = {}
  body = ""
  if raw =~ /\A---\s*\n(.*?)\n---\s*\n?(.*)\z/m
    frontmatter = safe_yaml_load($1)
    body = $2 || ""
  end

  date_match = File.basename(f).match(/\A(\d{4}-\d{2}-\d{2})-(.*)\.(html|md)\z/)
  next unless date_match

  date_str = date_match[1]
  slug = date_match[2]
  year = date_str[0..3].to_i

  clean_excerpt = (frontmatter["description"] || frontmatter["excerpt"] || body.gsub(/<[^>]+>/, ' ').gsub(/\s+/, ' ').strip)[0..250]

  posts << {
    "slug" => slug,
    "date" => date_str,
    "year" => year,
    "title" => frontmatter["title"] || slug.tr('-', ' ').capitalize,
    "categories" => Array(frontmatter["categories"]),
    "tags" => Array(frontmatter["tags"]),
    "excerpt" => clean_excerpt,
    "url" => "/#{date_str.tr('-', '/')}/#{slug}/"
  }
end

# Recovered UGtastic written interviews and essays live in the historical
# interview corpus, not Jekyll's post collection. Index only explicitly typed
# article records so inventories and other context documents stay out.
Dir.glob(File.join(ROOT, 'context', 'interviews-history', 'articles', '*.md')).sort.each do |f|
  raw = File.read(f)
  match = raw.match(/\A---\s*\n(.*?)\n---\s*\n?(.*)\z/m)
  next unless match

  frontmatter = safe_yaml_load(match[1])
  next unless %w[guest_interview guest_essay].include?(frontmatter['kind'])

  date_str = frontmatter['date'].to_s
  next unless date_str.match?(/\A\d{4}-\d{2}-\d{2}\z/)

  slug = File.basename(f, '.md').sub(/\A\d{4}-\d{2}-\d{2}-/, '')
  original_url = frontmatter['original_url'].to_s
  timestamp = frontmatter['wayback_timestamp'].to_s
  archived_url = if !original_url.empty? && timestamp.match?(/\A\d{14}\z/)
    "https://web.archive.org/web/#{timestamp}/#{original_url}"
  else
    original_url
  end
  body = match[2].to_s
  clean_excerpt = body.gsub(/<[^>]+>/, ' ').gsub(/\[([^\]]+)\]\([^)]+\)/, '\\1')
                    .gsub(/[#*_`]/, '').gsub(/\s+/, ' ').strip[0..250]

  posts << {
    'slug' => slug,
    'date' => date_str,
    'year' => date_str[0..3].to_i,
    'title' => frontmatter['title'] || slug.tr('-', ' ').capitalize,
    'author' => frontmatter['author'],
    'kind' => frontmatter['kind'],
    'categories' => Array(frontmatter['categories']),
    'tags' => Array(frontmatter['tags']),
    'excerpt' => clean_excerpt,
    'url' => archived_url,
    'original_url' => original_url,
    'wayback_timestamp' => timestamp,
    'archive_source_path' => f.delete_prefix("#{ROOT}/")
  }
end

# 6. Oral History, Video Assets & Interactive Transcripts (218 transcripts, 217 video assets)
transcripts_by_id = {}
Dir.glob(File.join(ROOT, '_data', 'transcripts', '*.yml')).each do |f|
  slug = File.basename(f, '.yml')
  raw = safe_yaml_load(File.read(f))
  next unless raw.is_a?(Hash)

  text = if raw["turns"].is_a?(Array)
    raw["turns"].map { |t| t["text"] }.compact.join(" ")
  elsif raw["content"]
    raw["content"].to_s
  elsif raw["text"]
    raw["text"].to_s
  else
    ""
  end

  transcripts_by_id[slug] = {
    "text" => text.strip,
    "turns_count" => raw["turns"].is_a?(Array) ? raw["turns"].size : 0,
    "speaker_map" => raw["speaker_map"] || {}
  }
end

# Load canonical video assets (superset including Ramblin' & Amblin', Errata, and conference interviews)
video_assets_file = File.join(ROOT, '_data', 'video_assets.yml')
video_assets_raw = File.exist?(video_assets_file) ? safe_yaml_load(File.read(video_assets_file)) : {}
video_assets_items = video_assets_raw.is_a?(Hash) ? (video_assets_raw["items"] || video_assets_raw.values.first) : video_assets_raw

interviews_file = File.join(ROOT, '_data', 'interviews.yml')
interviews_raw = File.exist?(interviews_file) ? safe_yaml_load(File.read(interviews_file)) : {}
interviews_items = interviews_raw.is_a?(Hash) ? (interviews_raw["items"] || interviews_raw.values.first) : interviews_raw

# Index interviews by id for enrichment
interviews_by_id = {}
Array(interviews_items).each do |item|
  next unless item.is_a?(Hash)
  id = item["id"] || item["slug"]
  interviews_by_id[id] = item if id
end

seen_ids = {}
interviews_list = []

Array(video_assets_items).each do |item|
  next unless item.is_a?(Hash)
  id = item["id"] || item["slug"]
  next unless id
  next if seen_ids[id]
  seen_ids[id] = true

  t_id = item["transcript_id"] || id
  t_data = transcripts_by_id[t_id] || transcripts_by_id[id]
  int_enrich = interviews_by_id[id] || {}

  conf = item["event"] || int_enrich["conference"] || item["conference_slug"] || item["category"]
  conf_name = conf.is_a?(Hash) ? conf["name"] : conf.to_s
  conf_year = conf.is_a?(Hash) ? conf["year"] : (item["recorded_at"] || item["published_date"] || int_enrich["year"]).to_s[0..3].to_i
  conf_year = 2011 if conf_year == 0

  yt_platform = Array(item["platforms"]).find { |p| p["platform"] == "youtube" }
  yt_url = yt_platform ? (yt_platform["url"] || "https://youtu.be/#{yt_platform['asset_id']}") : (item["youtube_url"] || (item["youtube_video_id"] ? "https://youtu.be/#{item['youtube_video_id']}" : nil))
  yt_id = yt_platform ? yt_platform["asset_id"] : (item["youtube_video_id"] || (item["youtube_url"] ? item["youtube_url"][/(?:watch\?v=|youtu\.be\/)([\w-]{11})/, 1] : nil))

  playlist_id = item["playlist_id"] || int_enrich["playlist_id"]
  series_name = item["series"] || item["series_name"] || int_enrich["series"]
  if playlist_id.nil?
    if item["category"] == "field_notes" || id.to_s.start_with?("ramblin") || item["title"].to_s.include?("Ramblin")
      playlist_id = "PLNtb969T2-l0"
      series_name ||= "Ramblin' & Amblin'"
    elsif item["category"] == "errata" || id.to_s.start_with?("errata") || item["title"].to_s.include?("Errata")
      playlist_id = "PLKPAHha6I990"
      series_name ||= "The Sound Above: Errata"
    elsif item["series"] == "The Sound Above" || item["category"] == "rewatch"
      playlist_id = "PLVcmLmfz2uyA"
      series_name ||= "The Sound Above"
    end
  end

  interviews_list << {
    "id" => id,
    "title" => item["title"] || int_enrich["title"] || id.tr('-', ' ').capitalize,
    "interviewee" => item["speaker"] || int_enrich["interviewee"] || (int_enrich["interviewees"].is_a?(Array) ? int_enrich["interviewees"].first : int_enrich["interviewees"]),
    "speaker" => item["speaker"] || int_enrich["interviewee"],
    "conference" => conf_name,
    "year" => conf_year,
    "category" => item["category"] || (item["speaker"] == "Mike Hall" ? "field_notes" : "conference"),
    "primary_platform" => item["primary_platform"] || int_enrich["primary_platform"] || "youtube",
    "transcript_id" => t_id,
    "page_url" => item["page_url"] || int_enrich["page_url"] || "/interviews/#{id}/",
    "youtube_url" => yt_url,
    "youtube_video_id" => yt_id,
    "playlist_id" => playlist_id,
    "playlist_title" => series_name,
    "series" => series_name,
    "description" => item["description"] || int_enrich["description"] || "",
    "tags" => Array(item["tags"] || int_enrich["tags"]),
    "chapters" => Array(item["chapters"]),
    "transcript_text" => t_data ? t_data["text"] : "",
    "transcript_turns_count" => t_data ? t_data["turns_count"] : 0
  }
end

# Fallback: any items in interviews.yml not in video_assets
Array(interviews_items).each do |item|
  next unless item.is_a?(Hash)
  id = item["id"] || item["slug"]
  next unless id
  next if seen_ids[id]
  seen_ids[id] = true

  t_id = item["transcript_id"] || id
  t_data = transcripts_by_id[t_id] || transcripts_by_id[id]
  conf = item["conference"]
  conf_name = conf.is_a?(Hash) ? conf["name"] : conf.to_s
  conf_year = conf.is_a?(Hash) ? conf["year"] : item["year"]

  interviews_list << {
    "id" => id,
    "title" => item["title"],
    "interviewee" => item["interviewee"] || (item["interviewees"].is_a?(Array) ? item["interviewees"].first : item["interviewees"]),
    "speaker" => item["interviewee"],
    "conference" => conf_name,
    "year" => conf_year,
    "category" => "conference",
    "primary_platform" => item["primary_platform"],
    "transcript_id" => t_id,
    "page_url" => item["page_url"] || "/interviews/#{id}/",
    "transcript_text" => t_data ? t_data["text"] : "",
    "transcript_turns_count" => t_data ? t_data["turns_count"] : 0
  }
end

# 7. Knowledge Graph
kg_file = File.join(ROOT, '_data', 'knowledge_graph.json')
kg_data = File.exist?(kg_file) ? JSON.parse(File.read(kg_file)) : { "nodes" => [], "links" => [] }

# 8. Git Chronology & Architectural Epochs
git_epochs = [
  {
    "epoch" => "2006 - 2008",
    "theme" => "Early Web & Microsoft/Enterprise Runtimes",
    "description" => "Early technical writing on NAT/STUN traversal, schema insight, ASP.NET, SQL Server, and full-stack web architectures."
  },
  {
    "epoch" => "2009 - 2015",
    "theme" => "Software Craftsmanship, Community Infrastructure & Ruby on Rails",
    "description" => "Volunteered and built conference websites for Chicago Code Camp, recorded 200+ UGtastic interviews across RailsConf, GOTO, and SCNA (launched at SCNA 2011 at Swissotel Chicago) as a Senior Software Developer, engineered high-velocity Rails, PHP, Java, and Vertica systems at Groupon and Obtiva."
  },
  {
    "epoch" => "2016 - 2020",
    "theme" => "High-Scale CRM & Cloud Platforms",
    "description" => "Modernized high-coupling CRM systems at ActiveCampaign, executed zero-downtime database and Rails upgrades at SK Holdings, and led platform consulting at Tandem."
  },
  {
    "epoch" => "2021 - 2026",
    "theme" => "Enterprise Observability, Distributed Monolith Modernization & OTel",
    "description" => "Founded enterprise OpenTelemetry Working Group at OneMain Financial, built the Enterprise Trace connecting Rails, MuleSoft, and IBM Mainframes; architects privacy-conscious local AI developer runtimes."
  },
  {
    "epoch" => "2026 - Present",
    "theme" => "Local AI Orchestration, Deterministic Runtimes & CareerOS",
    "description" => "Architected Phalanx Duel (deterministic rules engine, append-only ledger), WWWorkRemote (pgvector, 4-stage prompt defense), and local AI runtime with llama.cpp and whisper.cpp."
  }
]

# 9. Oral History Rewatch Curriculum & Broadcast Catalog
sequence_file = File.join(ROOT, 'obs', 'curation', 'sequence-manifest.json')
sequence_data = File.exist?(sequence_file) ? JSON.parse(File.read(sequence_file)) : {}

errata_file = File.join(ROOT, 'obs', 'curation', 'errata-manifest.json')
errata_data = File.exist?(errata_file) ? JSON.parse(File.read(errata_file)) : {}

oral_history_curriculum = {
  "project" => sequence_data["project"] || "The Sound Above: UGtastic Oral History Rewatch Series",
  "curator" => sequence_data["curator"] || "Mike Hall",
  "archive_record_count" => sequence_data["archive_record_count"] || sequence_data["episodes"]&.size || 0,
  "season_one_target" => sequence_data["season_one_target"] || 17,
  "manifesto_anchor" => sequence_data["manifesto_anchor"] || "Software Craftsmanship Manifesto (March 6, 2009)",
  "historical_host_role" => "Senior Software Developer (2009-2015 recording era); Staff Software Engineer (modern identity)",
  "launch_provenance" => "Officially launched on-site at SCNA 2011 (November 18-19, 2011 at Swissotel Chicago)",
  "episodes" => sequence_data["episodes"] || [],
  "errata_catalog" => errata_data["items"] || []
}

# 10. Patreon Campaign & Community Compute Mission
patreon_file = File.join(ROOT, '_data', 'patreon_campaign.yml')
patreon_campaign = File.exist?(patreon_file) ? safe_yaml_load(File.read(patreon_file)) : {}
patreon_public_fields = %w[
  campaign_url creator_name creator_handle title short_description about projects history brand_color
]
patreon_campaign = patreon_campaign.slice(*patreon_public_fields)

# 6. Narrative Synthesis Baseline (3-Act Story & Cover Letter Engine)
narrative_synthesis = {
  "framework" => "3-Act Career Narrative & Cover Letter Synthesis",
  "narrative_acts" => {
    "act_1_foundation" => {
      "title" => "The Autodidact & Craftsman (First Principles & Apprenticeship)",
      "theme" => "Curiosity, testing discipline, and community leadership",
      "summary" => "Built an engineering foundation from first principles through self-directed learning, software craftsmanship, and community organizing. Grounded in test-driven development, deterministic state transitions, and clear documentation.",
      "anchors" => [
        "Groupon (Technical Onboarding & Fraud Systems)",
        "Obtiva (Software Craftsmanship & Agile Consultancy)",
        "WindyCityRails / GOTO Conferences (Oral History & Tech Archive)"
      ]
    },
    "act_2_practice" => {
      "title" => "The High-Consequence Stabilizer (Journeyman Practice & Architecture)",
      "theme" => "Untangling complexity, eliminating dark failure modes, and building team enablement",
      "summary" => "Appointed Software Architect for the Acquisition Lane at OneMain Financial. Mapped the entire loan acquisition and origination pipeline end-to-end from visit to booked loan using longitudinal and latitudinal analysis from desktop browser to mainframe and the Affiliate API, eliminated 4% silent traffic loss at e-signing, and built an automated 5-phase PII deletion engine across 30+ tables, while founding Geekfest and leading the OpenTelemetry Working Group across a 3-year enablement arc transitioned to SRE.",
      "anchors" => [
        "OneMain Financial (Acquisition Lane Architect & AD Staff)",
        "Instant Loan Disbursement",
        "Enterprise OpenTelemetry Distributed Trace",
        "5-Phase Automated PII Remediation Engine"
      ]
    },
    "act_3_offering" => {
      "title" => "The Present Offering (Calm Systems Leadership & Stewardship)",
      "theme" => "Deterministic engineering, local-first AI orchestration, and platform resilience",
      "summary" => "Delivers calm, deterministic engineering leadership to organizations tackling legacy modernization, distributed telemetry, and complex state machines. Bridges human developers with AI-augmented workflows and property-based verification gates.",
      "anchors" => [
        "wwworkremote (Multi-source ingestion, pgvector search, prompt injection defense)",
        "Phalanx Duel (Deterministic rules engine, replayable ledger, Truth Gates)",
        "CareerOS MCP Tools & Distributed Datalake"
      ]
    }
  },
  "cover_letter_synthesis_blueprint" => {
    "step_1_hook" => "Diagnose target company platform pain and state value proposition as Principal Software Engineer de-risking high-consequence transitions.",
    "step_2_proofs" => "Select 2-3 matching proofs from Act 2 (instant loan disbursement, 7 acquisition channels, privacy deletion engine, OpenTelemetry distributed trace, 4% traffic loss fix).",
    "step_3_philosophy" => "State operating model: System Cartography (mapping state before invasive changes), automated verification gates, and team enablement.",
    "step_4_call_to_action" => "Invite a 20-minute direct, peer-level conversation on architectural roadmap and production stability."
  }
}

# Master Datalake Hash
datalake = {
  "meta" => {
    "version" => "1.0.0",
    "generated_at" => Time.now.utc.iso8601,
    "system" => "CareerOS Master Datalake",
    "canonical_url" => "#{SITE_URL}/career_datalake.json",
    "endpoints" => {
      "datalake_json" => "#{SITE_URL}/career_datalake.json",
      "datalake_jsonl" => "#{SITE_URL}/career_datalake.jsonl",
      "exports_resume_md" => "#{SITE_URL}/exports/resume.md",
      "exports_history_md" => "#{SITE_URL}/exports/history.md",
      "exports_portfolio_md" => "#{SITE_URL}/exports/portfolio.md",
      "strategy_guide" => "#{SITE_URL}/reports/archetype-reader-profiles/"
    },
    "stats" => {
      "total_positions" => positions.size,
      "total_archetypes" => archetypes_data.size,
      "total_articles" => posts.size,
      "total_interviews" => interviews_list.size,
      "total_transcripts_indexed" => transcripts_by_id.size,
      "total_knowledge_graph_nodes" => kg_data["nodes"]&.size || 0,
      "total_technologies_tracked" => tech_provenance.size
    }
  },
  "candidate_profile" => profile_data,
  "availability" => engagements_data.dig("status") || {},
  "archetypes" => archetypes_data,
  "positions" => positions,
  "case_studies" => case_studies_data,
  "narrative_synthesis" => narrative_synthesis,
  "technology_provenance" => tech_provenance.sort_by { |k, v| -v["total_occurrences"] }.to_h,
  "publications_and_writings" => posts,
  "oral_history_corpus" => interviews_list,
  "oral_history_curriculum" => oral_history_curriculum,
  "knowledge_graph" => {
    "node_count" => kg_data["nodes"]&.size || 0,
    "link_count" => kg_data["links"]&.size || 0,
    "nodes" => kg_data["nodes"] || [],
    "links" => kg_data["links"] || []
  },
  "git_chronology_and_milestones" => git_epochs,
  "patreon_campaign" => patreon_campaign
}

# Write master JSON files
json_out = File.join(ROOT, 'career_datalake.json')
File.write(json_out, JSON.pretty_generate(datalake))
puts "✅ Generated #{json_out} (#{File.size(json_out)} bytes)"

# Write exports copies
export_json = File.join(ROOT, 'exports', 'career_datalake.json')
File.write(export_json, JSON.pretty_generate(datalake))
puts "✅ Generated #{export_json}"

# Write JSONL format (line-delimited entities for fast streaming/vector ingest)
jsonl_out = File.join(ROOT, 'career_datalake.jsonl')
File.open(jsonl_out, 'w') do |f|
  f.puts JSON.generate({ "type" => "meta", "data" => datalake["meta"] })
  f.puts JSON.generate({ "type" => "profile", "data" => datalake["candidate_profile"] })
  datalake["archetypes"].each { |k, v| f.puts JSON.generate({ "type" => "archetype", "id" => k, "data" => v }) }
  datalake["positions"].each { |k, v| f.puts JSON.generate({ "type" => "position", "id" => k, "data" => v }) }
  datalake["case_studies"].each { |k, v| f.puts JSON.generate({ "type" => "case_study", "id" => k, "data" => v }) }
  f.puts JSON.generate({ "type" => "narrative_synthesis", "data" => datalake["narrative_synthesis"] })
  f.puts JSON.generate({ "type" => "oral_history_curriculum", "data" => datalake["oral_history_curriculum"] })
  f.puts JSON.generate({ "type" => "patreon_campaign", "data" => datalake["patreon_campaign"] }) if datalake["patreon_campaign"]&.any?
  datalake["technology_provenance"].each { |k, v| f.puts JSON.generate({ "type" => "technology", "name" => k, "data" => v }) }
  datalake["publications_and_writings"].each { |p| f.puts JSON.generate({ "type" => "publication", "id" => p["slug"], "data" => p }) }
  datalake["oral_history_corpus"].each { |i| f.puts JSON.generate({ "type" => "interview", "id" => i["id"], "data" => i }) }
  datalake["git_chronology_and_milestones"].each { |m| f.puts JSON.generate({ "type" => "epoch_milestone", "data" => m }) }
end
puts "✅ Generated #{jsonl_out} (#{File.size(jsonl_out)} bytes)"

export_jsonl = File.join(ROOT, 'exports', 'career_datalake.jsonl')
FileUtils.cp(jsonl_out, export_jsonl)
puts "✅ Generated #{export_jsonl}"
