class Bleedingfrog < Formula
  desc "Headless site crawler, SEO/GEO/CWV auditor, and MCP server written in Blood"
  homepage "https://github.com/DreamwareDevelopment/BleedingFrog"
  version "0.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/DreamwareDevelopment/BleedingFrog/releases/download/v0.1.1/bleedingfrog-0.1.1-macos-arm64.tar.gz"
      sha256 "a578273ef21789e293e3d8021d30af5d5fcbdd69c703bc738baf6affbeead21c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/DreamwareDevelopment/BleedingFrog/releases/download/v0.1.1/bleedingfrog-0.1.1-linux-x86_64.tar.gz"
      sha256 "ce8dd11103f89fb67abfe4c941ded4917158312c60bc806f9a5b215a6ce372c5"
    end

    on_arm do
      url "https://github.com/DreamwareDevelopment/BleedingFrog/releases/download/v0.1.1/bleedingfrog-0.1.1-linux-arm64.tar.gz"
      sha256 "ba25af051e509187d56505dda0609728e52b0867638ccaca08ed004664bcf610"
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
