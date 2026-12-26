class TermLlm < Formula
  desc "Terminal-first AI runtime for commands, chat, editing, tools, jobs, and agents"
  homepage "https://term-llm.com"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.168/term-llm_0.9.168_darwin_arm64.tar.gz"
      sha256 "c6b55f30e7ad947ee1714f88eaec07eac565120fc6cb1e592096804433959b07"
    end

    on_intel do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.168/term-llm_0.9.168_darwin_amd64.tar.gz"
      sha256 "c7070c38cb21f882d3e6bede760ee8f6bce9b2ec68b3c1c200fc14c1d45001b5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.168/term-llm_0.9.168_linux_arm64.tar.gz"
      sha256 "261e0583fe3a9e75cb552e59fb118b159a1090ec76bbeee690e0b54bbd7f652b"
    end

    on_intel do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.168/term-llm_0.9.168_linux_amd64.tar.gz"
      sha256 "d041fb4403afca542aa31eede67f14657b0116d2ab184b477113a55046af3f7a"
    end
  end

  def install
    bin.install "term-llm"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/term-llm version")
  end
end
