require "fileutils"

class Safe < Formula
  homepage "https://github.com/cloudfoundry-community/safe"

  v = "v1.27.2" # CI Managed
  @@verNum = v.sub "v", ""
  version v

  if Hardware::CPU.arm?
    url "https://github.com/cloudfoundry-community/safe/releases/download/#{v}/safe-#{@@verNum}-darwin-arm64"
    sha256 "5c42b91fc4b6179ac75eeb7bb23560e023ccc0e29ba32089ccb4992f42ebc0b0" # CI Managed arm64
  else
    url "https://github.com/cloudfoundry-community/safe/releases/download/#{v}/safe-#{@@verNum}-darwin-amd64"
    sha256 "40b723583a731ad1480f7274703c1e496dc1506c2cbb6e4a7f60e337bf3b8864" # CI Managed
  end

  def install
    FileUtils.mv(Dir["safe-#{@@verNum}-darwin-*"].first, "safe")
    bin.install "safe"
  end

  test do
    system "#{bin}/safe", "--version"
  end
end
