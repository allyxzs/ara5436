# Command-line demo for ARA 5436 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5436"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5436.summary(lang)
puts Ara5436.privacy_note(lang)
puts
puts "== Ideas =="
Ara5436::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5436.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5436.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5436.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5436::Task.new("venue", true), Ara5436::Task.new("cake")]
guests = [Ara5436::Guest.new("Ana", 1, true), Ara5436::Guest.new("Bob", 1)]
moments = [Ara5436::Moment.new("19:00", "arrival"), Ara5436::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5436.tasks_done(tasks)}/#{tasks.size} (#{Ara5436.progress(Ara5436.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5436.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5436.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5436.budget_share(195.5, guests.size)}"
puts Ara5436.retrospective(moments, lang)
puts Ara5436.welcome("Allyson", lang)
