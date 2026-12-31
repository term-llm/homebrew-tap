class TermLlm < Formula
  desc "Terminal-first AI runtime for commands, chat, editing, tools, jobs, and agents"
  homepage "https://term-llm.com"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.173/term-llm_0.9.173_darwin_arm64.tar.gz"
      sha256 "f1b42b5038d12aa97e60c759f520d4bfd8c6c012d125ae68e5188cb9be96b526"
    end

    on_intel do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.173/term-llm_0.9.173_darwin_amd64.tar.gz"
      sha256 "d2f050a7107d8af76fd779c72222a423207191e9fa7d5e0e189fcf1f15767d7a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.173/term-llm_0.9.173_linux_arm64.tar.gz"
      sha256 "d5905ccb25dcdb651fbf32451e4e27d76a7975674739fb6760f0e1df95d88a37"
    end

    on_intel do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.173/term-llm_0.9.173_linux_amd64.tar.gz"
      sha256 "2e4181afd8804cfe0acf8945b85f4305c52b228ef466852bcebf60e094098f60"
    end
  end

  def install
    bin.install "term-llm"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/term-llm version")
  end
end
