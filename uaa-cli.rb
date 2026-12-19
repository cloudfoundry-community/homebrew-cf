require "fileutils"

class UaaCli < Formula
  homepage "https://github.com/cloudfoundry-incubator/uaa-cli"

  v = "v0.25.0" # CI Managed
  @@verNum = v.sub "v", ""
  version v

  if Hardware::CPU.arm?
    url "https://github.com/cloudfoundry-incubator/uaa-cli/releases/download/v#{@@verNum}/uaa-darwin-arm64-#{@@verNum}"
    sha256 "91ba96bab8e9a94c631b5a2ab5ba25119fe1b8e9383a5994a7ce67573a98c3bb" # CI Managed arm64
  else
    url "https://github.com/cloudfoundry-incubator/uaa-cli/releases/download/v#{@@verNum}/uaa-darwin-amd64-#{@@verNum}"
    sha256 "9a5c5274e8cf4c98db6101766cd4ac10017c1bfb636286c7d8bad1ed37e1e5ad" # CI Managed
  end

  def install
    FileUtils.mv(Dir["uaa-darwin-*-#{@@verNum}"].first, "uaa")
    bin.install "uaa"
  end

  test do
    system "#{bin}/uaa", "-h"
  end
end
