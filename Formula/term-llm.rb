class TermLlm < Formula
  desc "Terminal-first AI runtime for commands, chat, editing, tools, jobs, and agents"
  homepage "https://term-llm.com"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.154/term-llm_0.9.154_darwin_arm64.tar.gz"
      sha256 "76dd73efb5c180d8d860779c8b2a97e8eb13bca4ba51af5e9543918136724bee"
    end

    on_intel do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.154/term-llm_0.9.154_darwin_amd64.tar.gz"
      sha256 "8ff95e7fd85867ae1da63e66ae239be0e3a8ff76e7b0f6154ef8beffcd911567"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.154/term-llm_0.9.154_linux_arm64.tar.gz"
      sha256 "67bd2722f6a4ee71802a42be0baf1755a196029d5e4d54ec8ee3679a7efb3d12"
    end

    on_intel do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.154/term-llm_0.9.154_linux_amd64.tar.gz"
      sha256 "c63a83021ba26ca05df9283ff2fcd684b2869c3569ba8748db9177e8d425e70e"
    end
  end

  def install
    bin.install "term-llm"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/term-llm version")
  end
end
