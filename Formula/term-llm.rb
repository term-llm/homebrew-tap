class TermLlm < Formula
  desc "Terminal-first AI runtime for commands, chat, editing, tools, jobs, and agents"
  homepage "https://term-llm.com"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.145/term-llm_0.9.145_darwin_arm64.tar.gz"
      sha256 "4b6eca515f07823a8fd58fc1dfa16a308fa042d8c54c0ddcce9b9cdbcba4bd56"
    end

    on_intel do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.145/term-llm_0.9.145_darwin_amd64.tar.gz"
      sha256 "6f95458cf57bff0031892039f108060a2427476dd727128f7154e2054bc6d088"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.145/term-llm_0.9.145_linux_arm64.tar.gz"
      sha256 "d4c8ad5c9dac8e41e3717289c563f2d7c7b2e694fc3fc972f2ef5ef619f9d512"
    end

    on_intel do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.145/term-llm_0.9.145_linux_amd64.tar.gz"
      sha256 "47a809cb687c860059d1787e0b6028263f79f164aff977bc878890b815dcb2d0"
    end
  end

  def install
    bin.install "term-llm"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/term-llm version")
  end
end
