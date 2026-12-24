class TermLlm < Formula
  desc "Terminal-first AI runtime for commands, chat, editing, tools, jobs, and agents"
  homepage "https://term-llm.com"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.166/term-llm_0.9.166_darwin_arm64.tar.gz"
      sha256 "8c47e745f093ce337fb04da7b3974e0f3ac8cb903a16d3b04ac0301c4d09be52"
    end

    on_intel do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.166/term-llm_0.9.166_darwin_amd64.tar.gz"
      sha256 "6f94ebc32a37134b9db4e3f4f565009068cbd6e9542c2c04f4eb540fa33cc1a2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.166/term-llm_0.9.166_linux_arm64.tar.gz"
      sha256 "88524fdbe839932dc05f83837787a465d0924850e0dcc267145d82ec10163c62"
    end

    on_intel do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.166/term-llm_0.9.166_linux_amd64.tar.gz"
      sha256 "c10d484bffe365c8eb24877494a0217f6870d2fa3d99ea0e519e700aab5a2079"
    end
  end

  def install
    bin.install "term-llm"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/term-llm version")
  end
end
