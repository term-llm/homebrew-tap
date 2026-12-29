class TermLlm < Formula
  desc "Terminal-first AI runtime for commands, chat, editing, tools, jobs, and agents"
  homepage "https://term-llm.com"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.170/term-llm_0.9.170_darwin_arm64.tar.gz"
      sha256 "8ea413ade408c96ad65c94716731eb53aa6539d795c9029b712961716202ab05"
    end

    on_intel do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.170/term-llm_0.9.170_darwin_amd64.tar.gz"
      sha256 "eac5fe842d6780835b43afdd6b9d56271b4d581ba2b111e66a93b89b17a84214"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.170/term-llm_0.9.170_linux_arm64.tar.gz"
      sha256 "ce72f24b408df213b19261ec72cf172805a7691fb03e6283518a4e97a412ba34"
    end

    on_intel do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.170/term-llm_0.9.170_linux_amd64.tar.gz"
      sha256 "a13ace25c71a43d7891eae1a71ce5c7cba85724d5627a2d8c9bf751d10f89ee8"
    end
  end

  def install
    bin.install "term-llm"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/term-llm version")
  end
end
