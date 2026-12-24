# Command-line demo for ARA 4049 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4049"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4049.summary(lang)
puts Ara4049.privacy_note(lang)
puts
puts "== Ideas =="
Ara4049::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4049.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4049.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4049.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4049::Task.new("venue", true), Ara4049::Task.new("cake")]
guests = [Ara4049::Guest.new("Ana", 1, true), Ara4049::Guest.new("Bob", 1)]
moments = [Ara4049::Moment.new("19:00", "arrival"), Ara4049::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4049.tasks_done(tasks)}/#{tasks.size} (#{Ara4049.progress(Ara4049.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4049.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4049.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4049.budget_share(195.5, guests.size)}"
puts Ara4049.retrospective(moments, lang)
puts Ara4049.welcome("Allyson", lang)
