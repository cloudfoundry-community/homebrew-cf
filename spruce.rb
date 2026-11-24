require "fileutils"

class Spruce < Formula
  homepage "https://github.com/geofffranks/spruce"

  v = "v1.35.28" # CI Managed
  version v

  if Hardware::CPU.arm?
    url "https://github.com/geofffranks/spruce/releases/download/#{v}/spruce-darwin-arm64"
    sha256 "95c69c68925595d191d229b0bcfc3dda57ceeb6a6d816b0482f477f12f1a9eb1" # CI Managed arm64
  else
    url "https://github.com/geofffranks/spruce/releases/download/#{v}/spruce-darwin-amd64"
    sha256 "3a1ed1b9faa7360c419ae69453a1e1e3cf2531cc2231b56108669b7cc539e41a" # CI Managed
  end

  def install
    FileUtils.mv(Dir["spruce-darwin-*"].first, "spruce")
    bin.install "spruce"
  end

  test do
    system "#{bin}/spruce", "--version"
  end
end
