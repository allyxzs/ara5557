# Command-line demo for ARA 5557 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5557"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5557.summary(lang)
puts Ara5557.privacy_note(lang)
puts
puts "== Ideas =="
Ara5557::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5557.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5557.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5557.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5557::Task.new("venue", true), Ara5557::Task.new("cake")]
guests = [Ara5557::Guest.new("Ana", 1, true), Ara5557::Guest.new("Bob", 1)]
moments = [Ara5557::Moment.new("19:00", "arrival"), Ara5557::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5557.tasks_done(tasks)}/#{tasks.size} (#{Ara5557.progress(Ara5557.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5557.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5557.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5557.budget_share(195.5, guests.size)}"
puts Ara5557.retrospective(moments, lang)
puts Ara5557.welcome("Allyson", lang)
