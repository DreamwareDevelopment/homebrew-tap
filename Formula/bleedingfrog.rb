class Bleedingfrog < Formula
  desc "Headless site crawler, SEO/GEO/CWV auditor, and MCP server written in Blood"
  homepage "https://github.com/DreamwareDevelopment/BleedingFrog"
  version "0.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/DreamwareDevelopment/BleedingFrog/releases/download/v0.1.1/bleedingfrog-0.1.1-macos-arm64.tar.gz"
      sha256 "bfd7de0d866fc0ced1a3a036f5631b6f304641cea44b191873dbfd2618076ea7"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/DreamwareDevelopment/BleedingFrog/releases/download/v0.1.1/bleedingfrog-0.1.1-linux-x86_64.tar.gz"
      sha256 "c0efed67139ec0c46306967462b9b5192c18911c66426205c47c27789df1de41"
    end

    on_arm do
      url "https://github.com/DreamwareDevelopment/BleedingFrog/releases/download/v0.1.1/bleedingfrog-0.1.1-linux-arm64.tar.gz"
      sha256 "30ecb28592f775e90d5a14d9ec0e7223ec8d6d0f22afd2bdb963d9e732a186c8"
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
