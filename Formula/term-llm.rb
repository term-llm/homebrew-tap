class TermLlm < Formula
  desc "Terminal-first AI runtime for commands, chat, editing, tools, jobs, and agents"
  homepage "https://term-llm.com"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.141/term-llm_0.9.141_darwin_arm64.tar.gz"
      sha256 "a76e098f28dcce93142e46f09cfd5c047b0484ba9ba2ca7a479a3162ea78f131"
    end

    on_intel do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.141/term-llm_0.9.141_darwin_amd64.tar.gz"
      sha256 "8a59cd8c683846af8677f69e9a7cb6b741c6315b34f75257a84ea834a6526b06"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.141/term-llm_0.9.141_linux_arm64.tar.gz"
      sha256 "6354a7414d14243e18b188c112c30b025fc23b9b5db36551ce8af1e0db567338"
    end

    on_intel do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.141/term-llm_0.9.141_linux_amd64.tar.gz"
      sha256 "38b280a57e9a536fcb92e9188075612c0165f0d88770a47e20a5801105dcf3e7"
    end
  end

  def install
    bin.install "term-llm"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/term-llm version")
  end
end
