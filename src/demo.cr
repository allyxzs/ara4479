# Command-line demo for ARA 4479 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4479"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4479.summary(lang)
puts Ara4479.privacy_note(lang)
puts
puts "== Ideas =="
Ara4479::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4479.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4479.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4479.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4479::Task.new("venue", true), Ara4479::Task.new("cake")]
guests = [Ara4479::Guest.new("Ana", 1, true), Ara4479::Guest.new("Bob", 1)]
moments = [Ara4479::Moment.new("19:00", "arrival"), Ara4479::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4479.tasks_done(tasks)}/#{tasks.size} (#{Ara4479.progress(Ara4479.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4479.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4479.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4479.budget_share(195.5, guests.size)}"
puts Ara4479.retrospective(moments, lang)
puts Ara4479.welcome("Allyson", lang)
