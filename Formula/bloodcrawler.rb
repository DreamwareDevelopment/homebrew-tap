class Bloodcrawler < Formula
  desc "Headless site crawler, SEO/GEO/CWV auditor, and MCP server written in Blood"
  homepage "https://github.com/DreamwareDevelopment/bloodcrawler"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/DreamwareDevelopment/bloodcrawler/releases/download/v0.2.0/bloodcrawler-0.2.0-macos-arm64.tar.gz"
      sha256 "81d7768a1b71f24b1ac961fff3707894f14e74dc0edf4d8e0f240278ff634d13"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/DreamwareDevelopment/bloodcrawler/releases/download/v0.2.0/bloodcrawler-0.2.0-linux-x86_64.tar.gz"
      sha256 "2ff05b7f93c9d879a4b98d620225cd333eac534b9866d42800b09486b00dba0d"
    end

    on_arm do
      url "https://github.com/DreamwareDevelopment/bloodcrawler/releases/download/v0.2.0/bloodcrawler-0.2.0-linux-arm64.tar.gz"
      sha256 "4540ebd6641640dda1c5d3ce3a8b786c9a2bdca5b052c46585539a8f5900c6d3"
    end
  end

  def install
    bin.install "bloodcrawler"
    doc.install "README.md", "SKILL.md", "LICENSE"
  end

  test do
    assert_match "bloodcrawler #{version}", shell_output("#{bin}/bloodcrawler version")
  end
end
