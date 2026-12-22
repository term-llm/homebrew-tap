class TermLlm < Formula
  desc "Terminal-first AI runtime for commands, chat, editing, tools, jobs, and agents"
  homepage "https://term-llm.com"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.161/term-llm_0.9.161_darwin_arm64.tar.gz"
      sha256 "2ae484a64a8f6764b540223f6f99d3e2004c76b1824fc6b3d98feb571b66683e"
    end

    on_intel do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.161/term-llm_0.9.161_darwin_amd64.tar.gz"
      sha256 "e3a3814235280a7572fc69e830aef53aa153bdd33c7432662cd0d4649e95e27e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.161/term-llm_0.9.161_linux_arm64.tar.gz"
      sha256 "5af2c5e0782ec72f1f729bea8c0e50327a55a27afcc59a94340d7ad71a3763ef"
    end

    on_intel do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.161/term-llm_0.9.161_linux_amd64.tar.gz"
      sha256 "f0ed8112bb7010c3b1c97d8c3f9be111c551661c4029e1d663d3f11524b76f60"
    end
  end

  def install
    bin.install "term-llm"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/term-llm version")
  end
end
