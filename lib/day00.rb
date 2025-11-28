module Day00
  def self.part_1(input)
    input[0].gsub(/[^0-9]/, '').to_i
  end

  def self.part_2(input)
    input[-1].gsub(/[^0-9]/, '').to_i
  end
end