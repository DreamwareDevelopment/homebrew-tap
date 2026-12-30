class Bleedingfrog < Formula
  desc "Headless site crawler, SEO/GEO/CWV auditor, and MCP server written in Blood"
  homepage "https://github.com/DreamwareDevelopment/BleedingFrog"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/DreamwareDevelopment/BleedingFrog/releases/download/v0.1.0/bleedingfrog-0.1.0-macos-arm64.tar.gz"
      sha256 "607bf36158627eadf397fa1c9f866de3536aed76636995220d981f8350e9ac1b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/DreamwareDevelopment/BleedingFrog/releases/download/v0.1.0/bleedingfrog-0.1.0-linux-x86_64.tar.gz"
      sha256 "6901d3970ab2df74f0557e842d86e715cdb8aaac30b6c8c795aa6ece921c8fa3"
    end
  end

  def install
    bin.install "bleedingfrog"
    doc.install "README.md", "SKILL.md", "LICENSE"
  end

  test do
    assert_match "bleedingfrog #{version}", shell_output("#{bin}/bleedingfrog version")
  end
end
