#!/usr/bin/env ruby

require 'faker'
require 'colorize'

puts "#{'='.cyan}" * 55
puts "           #{'♦'.red} #{'Ruby en 20 minutos o menos'.cyan} #{'♦'.red}"
puts "#{'='.cyan}" * 55
puts

Faker::Config.locale = 'es'

20.times do |i|
  nombre = Faker::Name.name
  ciudad = Faker::Address.city
  
  trabajos = ["ingeniero", "doctor", "abogado", "diseñador", "programador", 
              "profesor", "arquitecto", "cocinero", "enfermero", "policía", 
              "bombero", "escritor", "pintor", "músico", "electricista"]
  trabajo = trabajos.sample
  
  puts "#{i + 1}. #{nombre.cyan} #{'trabaja como'.cyan} #{trabajo.cyan} #{'en'.cyan} #{ciudad.cyan}"
end
