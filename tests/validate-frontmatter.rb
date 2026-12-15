#!/usr/bin/env ruby
require "yaml"

root = File.expand_path("..", __dir__)
skill_path = File.join(root, "SKILL.md")
skill = File.read(skill_path, encoding: "UTF-8")
match = skill.match(/\A---\r?\n(.*?)\r?\n---(?:\r?\n|\z)/m)
abort "SKILL.md is missing YAML frontmatter" unless match

metadata = YAML.safe_load(match[1], permitted_classes: [], permitted_symbols: [], aliases: false)
abort "SKILL.md frontmatter must be a mapping" unless metadata.is_a?(Hash)
abort "Invalid Agent Skills name" unless metadata["name"] == "github-wrapped"
abort "Missing skill description" unless metadata["description"].is_a?(String) && !metadata["description"].empty?
abort "Wrong skill license" unless metadata["license"] == "MIT"
abort "Wrong skill version" unless metadata.dig("metadata", "version") == "1.0.0"

agent_path = File.join(root, "agents", "openai.yaml")
agent_metadata = YAML.safe_load_file(agent_path, permitted_classes: [], permitted_symbols: [], aliases: false)
interface = agent_metadata.fetch("interface")
abort "Missing Codex display name" unless interface.fetch("display_name") == "GitHub Wrapped"
abort "Missing Codex default prompt" unless interface.fetch("default_prompt").include?("repositories")
abort "Missing Codex short description" unless interface.fetch("short_description").is_a?(String)
abort "Codex skill must require explicit invocation" unless agent_metadata.dig("policy", "allow_implicit_invocation") == false

workflow_path = File.join(root, ".github", "workflows", "validate.yml")
workflow = YAML.safe_load_file(workflow_path, permitted_classes: [], permitted_symbols: [], aliases: false)
abort "CI workflow is missing its validation job" unless workflow.fetch("jobs").key?("validate")
abort "CI workflow is missing its PowerShell job" unless workflow.fetch("jobs").key?("powershell")

puts "Skill frontmatter and Codex agent metadata: valid"
