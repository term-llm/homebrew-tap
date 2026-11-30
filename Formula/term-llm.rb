class TermLlm < Formula
  desc "Terminal-first AI runtime for commands, chat, editing, tools, jobs, and agents"
  homepage "https://term-llm.com"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.132/term-llm_0.9.132_darwin_arm64.tar.gz"
      sha256 "605d7f4905884093a2692e308e9cfa59a4e6b9257928c30ca4bbb8d67c66a96c"
    end

    on_intel do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.132/term-llm_0.9.132_darwin_amd64.tar.gz"
      sha256 "8f80d9f84bfacd0d33989b834261bb8ccebae3443755f6762f3efd117d751e89"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.132/term-llm_0.9.132_linux_arm64.tar.gz"
      sha256 "a755165f1861432053009f05782dbde86edcf3bf6775fe3549496a6aecf6b664"
    end

    on_intel do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.132/term-llm_0.9.132_linux_amd64.tar.gz"
      sha256 "d87a3e2e7ce40418822ae520d7d82568441524a83507f2dda589a36c40fe94d7"
    end
  end

  def install
    bin.install "term-llm"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/term-llm version")
  end
end
