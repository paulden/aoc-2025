module Day02
  def self.part_1(input)
    input.split(",")
         .map { |range| range.split("-").map(&:to_i) }
         .map { |range| (range[0]..range[1]) }
         .map { |range|
           list_invalid_ids(range, true)
         }
         .map(&:sum)
         .sum
  end

  def self.part_2(input)
    input.split(",")
         .map { |range| range.split("-").map(&:to_i) }
         .map { |range| (range[0]..range[1]) }
         .map { |range| list_invalid_ids(range) }
         .map(&:sum)
         .sum
  end

  def self.list_invalid_ids(range, half_chunk = false)
    invalid_ids = []

    range.each do |number|
      number_length = number.to_s.length

      next if half_chunk && number_length % 2 != 0
      mid = number_length / 2
      minimum_chunk = half_chunk ? mid : 1

      (minimum_chunk..mid).each do |i|
        next if number_length % i != 0
        chunks = number.to_s.scan(/.{#{i}}/)
        invalid_ids << number if chunks.uniq.count <= 1
      end
    end

    return invalid_ids.uniq
  end
end
