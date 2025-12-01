require_relative '../lib/commons'
require_relative '../lib/day01'

RSpec.describe Day01 do
  let(:input) { Commons.read_file('spec/input/day01.txt') }

  describe '#part1' do
    it 'return the correct part 1' do
      expect(Day01.part_1(input)).to eq(3)
    end
  end

  describe '#part2' do
    it 'return the correct part 2' do
      expect(Day01.part_2(input)).to eq(6)
    end

    it 'return the correct part 2 with R1000' do
      expect(Day01.part_2(["R1000"])).to eq(10)
    end
  end
end
