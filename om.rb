require "fileutils"

class Om < Formula
  homepage "https://github.com/pivotal-cf/om"

  v = "v7.22.5" # CI Managed
  @@verNum = v.sub "v", ""
  version @@verNum

  if Hardware::CPU.arm?
    url "https://github.com/pivotal-cf/om/releases/download/#{@@verNum}/om-darwin-arm64-#{@@verNum}"
    sha256 "77cdae61c655b699c5f4e3563b279f4962febf086e30b5b5dfc26c8ed0e02933" # CI Managed arm64
  else
    url "https://github.com/pivotal-cf/om/releases/download/#{@@verNum}/om-darwin-amd64-#{@@verNum}"
    sha256 "96cec312f92d083e6341cf6c67a028a7c542e363e2de338adf29e8bee3f3b0b7" # CI Managed
  end

  def install
    FileUtils.mv(Dir["om-darwin-*-#{@@verNum}"].first, "om")
    bin.install "om"
  end

  test do
    system "#{bin}/om", "version"
  end
end
