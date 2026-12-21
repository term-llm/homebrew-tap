class TermLlm < Formula
  desc "Terminal-first AI runtime for commands, chat, editing, tools, jobs, and agents"
  homepage "https://term-llm.com"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.158/term-llm_0.9.158_darwin_arm64.tar.gz"
      sha256 "c52a14fee350ab85154683f348f090310e7510bbbd4b34562623be36bf10dfd5"
    end

    on_intel do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.158/term-llm_0.9.158_darwin_amd64.tar.gz"
      sha256 "0e4a7d3727d432cd5ceba6d22d87fda29530e3bffbc91aabbdb362d94806292f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.158/term-llm_0.9.158_linux_arm64.tar.gz"
      sha256 "ce0c838e161d0edffae66724e45a8b6605dd5a76a955d51fbeba638184ac2448"
    end

    on_intel do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.158/term-llm_0.9.158_linux_amd64.tar.gz"
      sha256 "54c3eb36ff9c809d7c1b8859332dff4c06f5de5d92a76acd5686e2fbbc27913f"
    end
  end

  def install
    bin.install "term-llm"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/term-llm version")
  end
end
