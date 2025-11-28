module Commons
  def self.read_file(path)
    lines = []

    File.readlines(path, chomp: true).each do |line|
      lines << line
    end

    lines
  end
end