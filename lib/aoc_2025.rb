require_relative 'day00'
require_relative 'commons'

class Aoc2025
  extend Commons
  extend Day00

  def run
    puts 'Day00'
    input = Commons.read_file('lib/input/day00.txt')
    puts Day00.part_1(input)
    puts Day00.part_2(input)
  end
end

Aoc2025.new.run
