class TermLlm < Formula
  desc "Terminal-first AI runtime for commands, chat, editing, tools, jobs, and agents"
  homepage "https://term-llm.com"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.167/term-llm_0.9.167_darwin_arm64.tar.gz"
      sha256 "1db5a3760d70a85930e4ca7375770871709f383f48fd4e927b883cf56e5429c4"
    end

    on_intel do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.167/term-llm_0.9.167_darwin_amd64.tar.gz"
      sha256 "023433bef0f64b41cba6da151ea3ced2f5051f26e8b6977d6023f195501e0995"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.167/term-llm_0.9.167_linux_arm64.tar.gz"
      sha256 "f9899f30878b8a4b1cbfdcec164f7c283a70be1f23cf93d2381c428129a90c80"
    end

    on_intel do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.167/term-llm_0.9.167_linux_amd64.tar.gz"
      sha256 "a251f71fbe02b2e8ab12d3f709c74374a0ded17c4b0912fb42d3a402c9ac005a"
    end
  end

  def install
    bin.install "term-llm"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/term-llm version")
  end
end
