# Command-line demo for ARA 5751 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5751"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5751.summary(lang)
puts Ara5751.privacy_note(lang)
puts
puts "== Ideas =="
Ara5751::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5751.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5751.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5751.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5751::Task.new("venue", true), Ara5751::Task.new("cake")]
guests = [Ara5751::Guest.new("Ana", 1, true), Ara5751::Guest.new("Bob", 1)]
moments = [Ara5751::Moment.new("19:00", "arrival"), Ara5751::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5751.tasks_done(tasks)}/#{tasks.size} (#{Ara5751.progress(Ara5751.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5751.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5751.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5751.budget_share(195.5, guests.size)}"
puts Ara5751.retrospective(moments, lang)
puts Ara5751.welcome("Allyson", lang)
