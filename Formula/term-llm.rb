class TermLlm < Formula
  desc "Terminal-first AI runtime for commands, chat, editing, tools, jobs, and agents"
  homepage "https://term-llm.com"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.142/term-llm_0.9.142_darwin_arm64.tar.gz"
      sha256 "b04271f9011e78680e88f148e460d92e4e8c48cc5a9a21772bbebacf0c5f5a38"
    end

    on_intel do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.142/term-llm_0.9.142_darwin_amd64.tar.gz"
      sha256 "73381525efc67db216af7222ed3de596cd100c24821b97e8bc891c0a31f1d2b7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.142/term-llm_0.9.142_linux_arm64.tar.gz"
      sha256 "fbfeb7633e5f9762f063a5dc93944ee19f62cce069922d96271ab85c11dea4af"
    end

    on_intel do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.142/term-llm_0.9.142_linux_amd64.tar.gz"
      sha256 "e2dfde547bb19aa98381da586093c039f11e7147a79c0ee3798c237a7f568183"
    end
  end

  def install
    bin.install "term-llm"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/term-llm version")
  end
end
