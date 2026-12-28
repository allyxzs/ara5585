# Command-line demo for ARA 5585 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5585"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5585.summary(lang)
puts Ara5585.privacy_note(lang)
puts
puts "== Ideas =="
Ara5585::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5585.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5585.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5585.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5585::Task.new("venue", true), Ara5585::Task.new("cake")]
guests = [Ara5585::Guest.new("Ana", 1, true), Ara5585::Guest.new("Bob", 1)]
moments = [Ara5585::Moment.new("19:00", "arrival"), Ara5585::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5585.tasks_done(tasks)}/#{tasks.size} (#{Ara5585.progress(Ara5585.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5585.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5585.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5585.budget_share(195.5, guests.size)}"
puts Ara5585.retrospective(moments, lang)
puts Ara5585.welcome("Allyson", lang)
