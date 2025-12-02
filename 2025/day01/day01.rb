def part_one(input, initial_dial = 50)
  dial_position = initial_dial
  password = 0
  
  input.each do |direction, steps|  
    dial_position = direction == "L" ? (dial_position - steps) % 100 : (dial_position + steps) % 100
    password += 1 if dial_position == 0
  end
  
  password
end

def part_two(input, initial_dial = 50)
  dial_position = initial_dial
  password = 0
  
  input.each do |direction, steps|
    steps.times do
      dial_position = direction == "L" ? (dial_position - 1) % 100 : (dial_position + 1) % 100
      password += 1 if dial_position == 0
    end
  end
  
  password
end

input = File.readlines("example", chomp: true).map { |line| [line[0], line[1..].to_i] }

puts "Answer (Part one): #{part_one(input)}"
puts "Answer (Part two): #{part_two(input)}"