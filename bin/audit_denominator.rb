#!/usr/bin/env ruby
# frozen_string_literal: true

# ---
# name: audit_denominator.rb
# domain: validate
# purpose: Print one read-only screen with exact checked/dirty/pass/not-run denominators across repos
# usage: ruby bin/audit_denominator.rb
# ---

require 'json'
require 'yaml'
require 'open3'

# ponytail: single-file read-only stdlib audit script; no daemon or database needed for one operator on localhost;
# upgrade trigger: wire into CI JSON artifact if cross-machine dashboarding becomes necessary.

ROOT = File.expand_path('..', __dir__)
HOME = Dir.home

REPOS = [
  ['just3ws.github.io', ROOT],
  ['media-pipeline', File.join(HOME, 'github.com/just3ws/media-pipeline')],
  ['ztranscribe', File.join(HOME, 'github.com/just3ws/ztranscribe')],
  ['panoramicviewlabs.github.io', File.join(HOME, 'github.com/panoramicviewlabs/panoramicviewlabs.github.io')],
  ['panoramic-go', File.join(HOME, 'github.com/panoramicviewlabs/panoramic-go')],
  ['panoramic-pg', File.join(HOME, 'github.com/panoramicviewlabs/panoramic-pg')],
  ['panoramic-py', File.join(HOME, 'github.com/panoramicviewlabs/panoramic-py')],
  ['panoramic-rb', File.join(HOME, 'github.com/panoramicviewlabs/panoramic-rb')],
  ['panoramic-ts', File.join(HOME, 'github.com/panoramicviewlabs/panoramic-ts')],
  ['spec', File.join(HOME, 'github.com/panoramicviewlabs/spec')]
].freeze

REGISTRIES = [
  ['concepts.yml (glossary)', File.join(ROOT, '_data/concepts.yml'), ->(d) { d.size }],
  ['laws_deck.yml (deck)', File.join(HOME, 'github.com/panoramicviewlabs/panoramicviewlabs.github.io/_data/laws_deck.yml'), ->(d) { (d['cards'] || []).size }],
  ['panoramic_catalog.yml (assets)', File.join(HOME, 'github.com/just3ws/media-pipeline/config/panoramic_catalog.yml'), ->(d) { (d['assets'] || []).size }]
].freeze

puts '=== REPOSITORIES ==='
REPOS.each do |name, path|
  unless Dir.exist?(File.join(path, '.git'))
    puts format('  %-30s MISSING', name)
    next
  end
  sha, = Open3.capture2('git', '-C', path, 'rev-parse', '--short', 'HEAD')
  status, = Open3.capture2('git', '-C', path, 'status', '--porcelain')
  dirty = status.lines.count
  puts format('  %-30s sha=%-8s dirty=%d', name, sha.strip, dirty)
end

puts "\n=== REGISTRIES (BOUNDED ROLES) ==="
REGISTRIES.each do |label, path, counter|
  if File.file?(path)
    data = YAML.safe_load_file(path, permitted_classes: [Date, Time])
    puts format('  %-34s items=%d', label, counter.call(data))
  else
    puts format('  %-34s MISSING', label)
  end
end

manifest_path = File.join(ROOT, 'lake/ecosystem/ecosystem_manifest.json')
puts "\n=== ECOSYSTEM DATALAKE ==="
if File.file?(manifest_path)
  m = JSON.parse(File.read(manifest_path))
  metrics = m['metrics'] || {}
  puts "  orgs=#{(m['organizations'] || []).size} repos=#{metrics['repositories_indexed'] || '?'} commits=#{metrics['commits_indexed'] || '?'} artifacts=#{metrics['historical_artifacts'] || '?'} events=#{metrics['timeline_events'] || '?'} built=#{m['generated_at'] || '?'}"
else
  puts '  MISSING (run ./bin/just3ws lake build)'
end

validators = Dir.glob(File.join(ROOT, 'bin/validate*.rb')).sort
puts "\n=== JUST3WS VALIDATORS AVAILABLE ==="
puts "  count=#{validators.size}"
puts '  run full fast suite: bundle exec rake validate:fast'
puts '  run semantic + SEO + resume: bundle exec ruby bin/validate_semantic_output.rb && bundle exec ruby bin/validate_seo_output.rb && bundle exec ruby bin/validate_resume_quality.rb'
