# Command-line demo for ARA 5301 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5301"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5301.summary(lang)
puts Ara5301.privacy_note(lang)
puts
puts "== Ideas =="
Ara5301::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5301.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5301.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5301.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5301::Task.new("venue", true), Ara5301::Task.new("cake")]
guests = [Ara5301::Guest.new("Ana", 1, true), Ara5301::Guest.new("Bob", 1)]
moments = [Ara5301::Moment.new("19:00", "arrival"), Ara5301::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5301.tasks_done(tasks)}/#{tasks.size} (#{Ara5301.progress(Ara5301.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5301.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5301.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5301.budget_share(195.5, guests.size)}"
puts Ara5301.retrospective(moments, lang)
puts Ara5301.welcome("Allyson", lang)
