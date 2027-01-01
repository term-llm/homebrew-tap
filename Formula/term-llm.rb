class TermLlm < Formula
  desc "Terminal-first AI runtime for commands, chat, editing, tools, jobs, and agents"
  homepage "https://term-llm.com"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.174/term-llm_0.9.174_darwin_arm64.tar.gz"
      sha256 "60f390a97478f0f4130a3e80e5f8cf7ee2b86e6437c5527c5b81a483a39cf2e2"
    end

    on_intel do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.174/term-llm_0.9.174_darwin_amd64.tar.gz"
      sha256 "16359351d9b599e3eea11f371f3f45a3f724477c0fc99e9208c15296a5b6016a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.174/term-llm_0.9.174_linux_arm64.tar.gz"
      sha256 "edf516b9078c45ed08b1247db4d7a3a0477f23b581f00cc6007bf284f7d59192"
    end

    on_intel do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.174/term-llm_0.9.174_linux_amd64.tar.gz"
      sha256 "70265b0c1bba1b1e4d2689de915b7b453859cee8db2fbbf90840e97784dcda5e"
    end
  end

  def install
    bin.install "term-llm"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/term-llm version")
  end
end
