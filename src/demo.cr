# Command-line demo for ARA 4392 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4392"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4392.summary(lang)
puts Ara4392.privacy_note(lang)
puts
puts "== Ideas =="
Ara4392::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4392.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4392.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4392.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4392::Task.new("venue", true), Ara4392::Task.new("cake")]
guests = [Ara4392::Guest.new("Ana", 1, true), Ara4392::Guest.new("Bob", 1)]
moments = [Ara4392::Moment.new("19:00", "arrival"), Ara4392::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4392.tasks_done(tasks)}/#{tasks.size} (#{Ara4392.progress(Ara4392.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4392.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4392.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4392.budget_share(195.5, guests.size)}"
puts Ara4392.retrospective(moments, lang)
puts Ara4392.welcome("Allyson", lang)
