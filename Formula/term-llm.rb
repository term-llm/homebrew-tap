class TermLlm < Formula
  desc "Terminal-first AI runtime for commands, chat, editing, tools, jobs, and agents"
  homepage "https://term-llm.com"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.131/term-llm_0.9.131_darwin_arm64.tar.gz"
      sha256 "88db053243a5aa42d300a1f3097cef85e59764720efabc5ba0e0b0f666e78474"
    end

    on_intel do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.131/term-llm_0.9.131_darwin_amd64.tar.gz"
      sha256 "e8a63611cf74f81484ff2f34855583e74fadaf826fc5e81c09e6df3f0c9e32ca"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.131/term-llm_0.9.131_linux_arm64.tar.gz"
      sha256 "205d81d69cb5eaf52a9c4f9944bac55890481b9d92b6fce163dbe94d82f2a117"
    end

    on_intel do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.131/term-llm_0.9.131_linux_amd64.tar.gz"
      sha256 "972504271f076df10317c85dcb63ac2b28098fc43746b396688cd51e8807681a"
    end
  end

  def install
    bin.install "term-llm"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/term-llm version")
  end
end
