require "fileutils"

class Genesis < Formula
  homepage "https://github.com/genesis-community/genesis"

  v = "v3.2.0" # CI Managed
  url "https://github.com/genesis-community/genesis/releases/download/#{v}/genesis"
  version v
  sha256 "f438cfa82c6001291f336c59179766dcd3fdf13ac7f9c6c2548aca14948c9a0c" # CI Managed

  def install
    bin.install "genesis"
  end

  test do
    system "#{bin}/genesis", "--version"
  end
end
