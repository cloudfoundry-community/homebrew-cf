require "fileutils"

class UaaCli < Formula
  homepage "https://github.com/cloudfoundry-incubator/uaa-cli"

  v = "v0.24.0" # CI Managed
  @@verNum = v.sub "v", ""
  version v

  if Hardware::CPU.arm?
    url "https://github.com/cloudfoundry-incubator/uaa-cli/releases/download/v#{@@verNum}/uaa-darwin-arm64-#{@@verNum}"
    sha256 "ca3162b7a044eb91e2258de55044e8dd87e17f14069b2d5d3e0f590f23874c85" # CI Managed arm64
  else
    url "https://github.com/cloudfoundry-incubator/uaa-cli/releases/download/v#{@@verNum}/uaa-darwin-amd64-#{@@verNum}"
    sha256 "86b5591eb9c9b91afb5a89bf837c4ca33666cecc7b985d4d4a570fa30c62a55f" # CI Managed
  end

  def install
    FileUtils.mv(Dir["uaa-darwin-*-#{@@verNum}"].first, "uaa")
    bin.install "uaa"
  end

  test do
    system "#{bin}/uaa", "-h"
  end
end
