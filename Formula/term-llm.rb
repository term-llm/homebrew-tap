class TermLlm < Formula
  desc "Terminal-first AI runtime for commands, chat, editing, tools, jobs, and agents"
  homepage "https://term-llm.com"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.155/term-llm_0.9.155_darwin_arm64.tar.gz"
      sha256 "c1718f2f25cddcead319acc300cf14e4f1fb9f6dd627a22f5477a8fe0b3c6bdd"
    end

    on_intel do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.155/term-llm_0.9.155_darwin_amd64.tar.gz"
      sha256 "24fecf3eabf6293005f465e130d0360841f7fd517d5df67650203ceb559e35ff"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.155/term-llm_0.9.155_linux_arm64.tar.gz"
      sha256 "2994e213f7779b2bfe47e856e4343ba3392e6a3fa947f30a3f934b808d3a4f7a"
    end

    on_intel do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.155/term-llm_0.9.155_linux_amd64.tar.gz"
      sha256 "50bd1e19bf331dc1d47a854197bafbc3284fbbf98359e1691503435eb87224a0"
    end
  end

  def install
    bin.install "term-llm"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/term-llm version")
  end
end
