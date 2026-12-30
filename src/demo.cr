# Command-line demo for ARA 6103 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara6103"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara6103.summary(lang)
puts Ara6103::FUNC[lang]
puts Ara6103.privacy_note(lang)
puts
puts "== Ideas =="
Ara6103::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara6103.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Leisure notes =="
Ara6103.leisure_notes(lang).each { |note| puts "* #{note}" }
puts
puts "Budget per day (700 over 7 days): #{Ara6103.budget_per_day(700.0, 7)}"
puts "Water for 3h at 31C: #{Ara6103.water_liters(3.0, 31.0)}L"
puts "Trail 9km at 3km/h: #{Ara6103.trail_time_hours(9.0, 3.0)}h"
puts "Sunscreen reapplications in 5h: #{Ara6103.sunscreen_reapplications(5.0)}"
puts "Collection 18/24: #{Ara6103.collection_progress(18, 24)}%"
tasks = [Ara6103::Task.new("bookings", true), Ara6103::Task.new("pack")]
records = [Ara6103::Record.new("beach kit", 1, true), Ara6103::Record.new("documents", 1)]
moments = [Ara6103::Moment.new("09:00", "start"), Ara6103::Moment.new("17:30", "sunset")]
puts "Tasks: #{Ara6103.tasks_done(tasks)}/#{tasks.size}"
puts "Records checked: #{Ara6103.checked_count(records)}/#{records.size}"
puts Ara6103.retrospective(moments, lang)
