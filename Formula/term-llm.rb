class TermLlm < Formula
  desc "Terminal-first AI runtime for commands, chat, editing, tools, jobs, and agents"
  homepage "https://term-llm.com"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.134/term-llm_0.9.134_darwin_arm64.tar.gz"
      sha256 "18516e7d57f995ecad1dcd5e4fcf33fd1d3d9c50a2b79fee7297e8f4bd480905"
    end

    on_intel do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.134/term-llm_0.9.134_darwin_amd64.tar.gz"
      sha256 "efdb5d0e57eaf6151ee06d9719bc7960898e23c39d7622198f86b40d537bf9ab"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.134/term-llm_0.9.134_linux_arm64.tar.gz"
      sha256 "764ad0b5a0330f84067ddf82f9213d61480ef6d2f2204216a95f8c1c30d88e0b"
    end

    on_intel do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.134/term-llm_0.9.134_linux_amd64.tar.gz"
      sha256 "b0091a504ab4d17ed34050d2b64faf33a2f7e21afa2f083ae61612b27f5318bd"
    end
  end

  def install
    bin.install "term-llm"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/term-llm version")
  end
end
