class BloodMutate < Formula
  desc "Pure-Blood mutation testing CLI and confined stdio MCP server for Blood"
  homepage "https://github.com/DreamwareDevelopment/blood-mutate"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/DreamwareDevelopment/blood-mutate/releases/download/v0.1.0/blood-mutate-0.1.0-macos-arm64.tar.gz"
      sha256 "9ecd8e11108005ad280f42218983da15df37bafd45ba5ea5086d99acb66659a4"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/DreamwareDevelopment/blood-mutate/releases/download/v0.1.0/blood-mutate-0.1.0-linux-x86_64.tar.gz"
      sha256 "177b8641e998fb607e5f9ffd604d36aa23caecae46274643168433c2d0a5f7ee"
    end

    on_arm do
      url "https://github.com/DreamwareDevelopment/blood-mutate/releases/download/v0.1.0/blood-mutate-0.1.0-linux-arm64.tar.gz"
      sha256 "088e01101cfc9018914eb8d0db033e3c5398e3f1650ca17c82f9458ac4f71581"
    end
  end

  def install
    bin.install "blood-mutate"
    doc.install "README.md", "SKILL.md", "LICENSE"
  end

  test do
    assert_match "blood-mutate #{version}", shell_output("#{bin}/blood-mutate version")
  end
end
