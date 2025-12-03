module Day01
  def self.part_1(input)
    current_distance = 50
    distance_at_zero_count = 0

    input.each do |line|
      direction = line[0]
      distance = line[1..-1].to_i

      if direction == 'R'
        current_distance = (current_distance + distance) % 100
      else
        current_distance = (current_distance - distance) % 100
      end

      distance_at_zero_count += 1 if current_distance == 0
    end

    distance_at_zero_count
  end

  def self.part_2(input)
    current_distance = 50
    distance_at_zero_count = 0

    input.each do |line|
      direction = line[0]
      distance = line[1..-1].to_i

      if line == 'R48'
        puts "toto"
      end

      if direction == 'R'
        distance_to_zero = 100 - current_distance
        if distance >= distance_to_zero
          distance_left = distance - distance_to_zero
          distance_at_zero_count += 1 if distance_to_zero > 0
          distance_at_zero_count += distance_left / 100
        end
        current_distance = (current_distance + distance) % 100
      else
        distance_to_zero = current_distance
        if distance >= distance_to_zero
          distance_left = distance - distance_to_zero
          distance_at_zero_count += 1 if distance_to_zero > 0
          distance_at_zero_count += distance_left / 100
        end
        current_distance = (current_distance - distance) % 100
      end
    end

    distance_at_zero_count
  end
end
