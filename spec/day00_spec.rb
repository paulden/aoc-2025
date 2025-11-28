require_relative '../lib/day00'

RSpec.describe Day00 do
  let(:input) { %w[day1 day2 day3] }

  describe '#part1' do
    it 'return the correct part 1' do
      expect(Day00.part_1(input)).to eq(1)
    end
  end

  describe '#part2' do
    it 'return the correct part 2' do
      expect(Day00.part_2(input)).to eq(3)
    end
  end
end
