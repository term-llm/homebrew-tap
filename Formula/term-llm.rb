class TermLlm < Formula
  desc "Terminal-first AI runtime for commands, chat, editing, tools, jobs, and agents"
  homepage "https://term-llm.com"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.156/term-llm_0.9.156_darwin_arm64.tar.gz"
      sha256 "86c8bda1d62e9766e6ee361dedc232f78af9f11d0ea41fb3fcf3c8ee29f0f283"
    end

    on_intel do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.156/term-llm_0.9.156_darwin_amd64.tar.gz"
      sha256 "78bbbddc9fc2c35754de0d24e25b41b7ac9039310d440d3f66bfa920ac7ed507"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.156/term-llm_0.9.156_linux_arm64.tar.gz"
      sha256 "c1977099976bcac73aeb7077ea0a115e1366be97fdaf30a0cc51132298edc092"
    end

    on_intel do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.156/term-llm_0.9.156_linux_amd64.tar.gz"
      sha256 "a8f038b3a52d82e6164ff01a734510ff4da72d6432793e7aa5cc8058884f62bb"
    end
  end

  def install
    bin.install "term-llm"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/term-llm version")
  end
end
