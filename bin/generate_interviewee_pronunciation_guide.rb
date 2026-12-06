#!/usr/bin/env ruby
# ---
# name: generate_interviewee_pronunciation_guide.rb
# domain: media
# purpose: Extract opening intro turns and video links for all UGtastic
#          interviewees from _data/video_assets.yml and _data/transcripts/
#          into a standalone HTML pronunciation reference sheet.
# usage: ruby bin/generate_interviewee_pronunciation_guide.rb [--out <path>]
# ---

require "yaml"
require "erb"
require "pathname"

ROOT = File.expand_path("..", __dir__)
OUT_DEFAULT = File.expand_path("~/ai/media-pipeline/just3ws-mike/the-sound-above/assets/voice-corpus/interviewee-pronunciation-guide.html")

out_path = OUT_DEFAULT
if idx = ARGV.index("--out")
  out_path = ARGV[idx + 1] || OUT_DEFAULT
end

video_assets = YAML.safe_load_file(File.join(ROOT, "_data", "video_assets.yml"))
items = video_assets.fetch("items", [])

entries = {}
items.each do |item|
  tx_id = item["transcript_id"].to_s.strip
  next if tx_id.empty?

  tx_path = File.join(ROOT, "_data", "transcripts", "#{tx_id}.yml")
  next unless File.file?(tx_path)

  tx = YAML.safe_load_file(tx_path)
  speaker = item["speaker"].to_s.strip
  if speaker.empty? || speaker == "Mike Hall"
    smap = tx["speaker_map"] || {}
    guest = smap.values.find { |v| v.is_a?(Hash) && v["name"] && v["name"] != "Mike Hall" }
    speaker = guest ? guest["name"].to_s.strip : ""
  end
  next if speaker.empty? || speaker == "Mike Hall"

  platforms = Array(item["platforms"])
  yt = platforms.find { |p| p["platform"] == "youtube" && p["url"] }
  vimeo = platforms.find { |p| p["platform"] == "vimeo" && p["url"] }
  video_url = (yt && yt["url"]) || (vimeo && vimeo["url"]) || "https://www.just3ws.com/videos/#{item['id']}/"

  # Prefer entries that have a direct YouTube/Vimeo playback URL
  existing = entries[speaker]
  next if existing && existing[:has_stream] && !yt && !vimeo

  turns = Array(tx["turns"])
  intro_turn = turns.first(2).map { |t| "#{t['speaker']}: #{t['text']}" }.join(" | ")[0, 260]

  entries[speaker] = {
    speaker: speaker,
    title: item["title"].to_s.strip,
    url: video_url,
    has_stream: !!(yt || vimeo),
    intro: intro_turn,
    site_url: "https://www.just3ws.com/videos/#{item['id']}/"
  }
end

sorted = entries.values.sort_by { |e| e[:speaker].downcase }

rows_html = sorted.map do |e|
  <<~HTML
    <div class="card" data-name="#{ERB::Util.html_escape(e[:speaker].downcase)}">
      <div class="top">
        <strong>#{ERB::Util.html_escape(e[:speaker])}</strong>
        <div class="links">
          <a href="#{ERB::Util.html_escape(e[:url])}" target="_blank" rel="noopener">Hear Intro (0:00) &rarr;</a>
          <a href="#{ERB::Util.html_escape(e[:site_url])}" target="_blank" rel="noopener">Archive Page</a>
        </div>
      </div>
      <div class="meta">#{ERB::Util.html_escape(e[:title])}</div>
      <div class="quote">#{ERB::Util.html_escape(e[:intro])}</div>
    </div>
  HTML
end.join("\n")

html_doc = <<~HTML
  <!doctype html>
  <html lang="en">
  <head>
  <meta charset="utf-8">
  <meta name="viewport" content="width=device-width,initial-scale=1">
  <title>UGtastic Interviewee Pronunciation Guide (#{sorted.size} Guests)</title>
  <style>
    body { margin:0; font-family:-apple-system,BlinkMacSystemFont,"Segoe UI",sans-serif; background:#111318; color:#eceff4; line-height:1.5; }
    header { position:sticky; top:0; background:#191c24; border-bottom:1px solid #2e3440; padding:14px 18px; z-index:10; }
    h1 { font-size:1.1rem; margin:0 0 6px; color:#88c0d0; }
    p { font-size:0.86rem; color:#aeb7c4; margin:0 0 10px; }
    input { width:100%; max-width:440px; padding:8px 12px; border-radius:6px; border:1px solid #3b4252; background:#242933; color:#eceff4; font-size:0.95rem; }
    main { max-width:920px; margin:0 auto; padding:18px 16px 60px; }
    .card { background:#1b1f28; border:1px solid #2e3440; border-radius:10px; padding:12px 16px; margin-bottom:10px; }
    .top { display:flex; justify-content:space-between; align-items:center; flex-wrap:wrap; gap:8px; }
    .top strong { font-size:1.1rem; color:#ebcb8b; }
    .links { display:flex; gap:12px; font-size:0.85rem; }
    .links a { color:#88c0d0; text-decoration:none; font-weight:600; }
    .meta { font-size:0.82rem; color:#9aa4b2; margin-top:2px; }
    .quote { font-size:0.88rem; color:#d8dee9; margin-top:6px; }
  </style>
  </head>
  <body>
  <header>
    <h1>UGtastic Interviewee Pronunciation Reference (#{sorted.size} Guests)</h1>
    <p>Jump straight to 0:00 of each interview to hear the guest introduce themselves in their own voice before recording Block 6.</p>
    <input type="search" id="q" placeholder="Filter by guest name (e.g. Szegedi, Egorov, Setrakyan)..." oninput="filterCards()">
  </header>
  <main>#{rows_html}</main>
  <script>
  function filterCards() {
    const q = document.getElementById('q').value.trim().toLowerCase();
    document.querySelectorAll('.card').forEach(c => {
      c.style.display = !q || c.dataset.name.includes(q) ? '' : 'none';
    });
  }
  </script>
  </body>
  </html>
HTML

File.write("/tmp/interviewee-pronunciation-guide.html", html_doc)
File.rename("/tmp/interviewee-pronunciation-guide.html", out_path) if File.directory?(File.dirname(out_path))
puts "Generated #{out_path} with #{sorted.size} unique interviewees."
