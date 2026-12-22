class TermLlm < Formula
  desc "Terminal-first AI runtime for commands, chat, editing, tools, jobs, and agents"
  homepage "https://term-llm.com"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.160/term-llm_0.9.160_darwin_arm64.tar.gz"
      sha256 "2089111b5e046e635f9cd2fc7e71bc67abad15cd0b8d42d47dc842412a9652b7"
    end

    on_intel do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.160/term-llm_0.9.160_darwin_amd64.tar.gz"
      sha256 "1ce6b34d42f0327cb5a90c242af8fa2fa203a937ef2e74d6209fdaad9c6791d6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.160/term-llm_0.9.160_linux_arm64.tar.gz"
      sha256 "5dc76d599de8543fcd8289e020c6b38f8e3e9af8dcf44d68814e4bafe368eeb7"
    end

    on_intel do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.160/term-llm_0.9.160_linux_amd64.tar.gz"
      sha256 "2ad9a9f673f2e9e53474e17446e5b713705a2a3bc7f875a0937dd651d57bc2c4"
    end
  end

  def install
    bin.install "term-llm"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/term-llm version")
  end
end
