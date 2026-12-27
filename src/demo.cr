# Command-line demo for ARA 5327 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5327"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5327.summary(lang)
puts Ara5327.privacy_note(lang)
puts
puts "== Ideas =="
Ara5327::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5327.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5327.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5327.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5327::Task.new("venue", true), Ara5327::Task.new("cake")]
guests = [Ara5327::Guest.new("Ana", 1, true), Ara5327::Guest.new("Bob", 1)]
moments = [Ara5327::Moment.new("19:00", "arrival"), Ara5327::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5327.tasks_done(tasks)}/#{tasks.size} (#{Ara5327.progress(Ara5327.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5327.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5327.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5327.budget_share(195.5, guests.size)}"
puts Ara5327.retrospective(moments, lang)
puts Ara5327.welcome("Allyson", lang)
