require_relative '../lib/commons'
require_relative '../lib/day02'

RSpec.describe Day02 do
  let(:input) { Commons.read_file('spec/input/day02.txt') }

  describe '#part1' do
    it 'return the correct part 1' do
      expect(Day02.part_1(input[0])).to eq(1227775554)
    end
  end

  describe '#part2' do
    it 'return the correct part 2' do
      expect(Day02.part_2(input[0])).to eq(4174379265)
    end
  end
end
