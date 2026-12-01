class TermLlm < Formula
  desc "Terminal-first AI runtime for commands, chat, editing, tools, jobs, and agents"
  homepage "https://term-llm.com"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.135/term-llm_0.9.135_darwin_arm64.tar.gz"
      sha256 "67d97892b0c1490c1c8a899e30cc5851e6a10a28192c297557a9cccca14827ab"
    end

    on_intel do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.135/term-llm_0.9.135_darwin_amd64.tar.gz"
      sha256 "a28edc298993f986ccb377932b4d77dd0fb2a74f69d045bdd6bd7bdc2314132d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.135/term-llm_0.9.135_linux_arm64.tar.gz"
      sha256 "a65dfccf93746eb2c161d910d54f04a6dd88ddfa6c7b131028603d6ce4b20a85"
    end

    on_intel do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.135/term-llm_0.9.135_linux_amd64.tar.gz"
      sha256 "ca7053328248b9642a046b6b82e757e7530951b42ff69dc2abfed7215303b152"
    end
  end

  def install
    bin.install "term-llm"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/term-llm version")
  end
end
