class TermLlm < Formula
  desc "Terminal-first AI runtime for commands, chat, editing, tools, jobs, and agents"
  homepage "https://term-llm.com"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.152/term-llm_0.9.152_darwin_arm64.tar.gz"
      sha256 "5dea7415071e95abe403eb17bd8afd6a56d63792a31f6ff52c2026a2b6670f5f"
    end

    on_intel do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.152/term-llm_0.9.152_darwin_amd64.tar.gz"
      sha256 "7add0f4203cb2d7084d9f3c1385bd44b1461884a81bbfc2e0ca88ebf2d6fff6f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.152/term-llm_0.9.152_linux_arm64.tar.gz"
      sha256 "cd056e425d954af9d00e93a4b3ac8df34f211f4cfd118a1175359d64881c45d3"
    end

    on_intel do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.152/term-llm_0.9.152_linux_amd64.tar.gz"
      sha256 "42a6da6d9258f2a68619ac9c3b2cc500ca04007946009e5fe9972c1f32684860"
    end
  end

  def install
    bin.install "term-llm"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/term-llm version")
  end
end
