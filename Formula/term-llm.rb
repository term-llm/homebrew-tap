class TermLlm < Formula
  desc "Terminal-first AI runtime for commands, chat, editing, tools, jobs, and agents"
  homepage "https://term-llm.com"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.146/term-llm_0.9.146_darwin_arm64.tar.gz"
      sha256 "a5e438a6907d89c6fb484b554013e5feac7887c4830572ce688e31b6400ab29d"
    end

    on_intel do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.146/term-llm_0.9.146_darwin_amd64.tar.gz"
      sha256 "df8eebb79698c57fcc49bfe0a5d0718a043e7f5dfbd25923552d5f093333dafe"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.146/term-llm_0.9.146_linux_arm64.tar.gz"
      sha256 "e75a9a917399c415c375dbba734431b811220299499b33ae01a0bd6dcb19d794"
    end

    on_intel do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.146/term-llm_0.9.146_linux_amd64.tar.gz"
      sha256 "75569fe6af67f321658c78dbc9755b5e5d50bb5d19d00789c80b18f011db3e8a"
    end
  end

  def install
    bin.install "term-llm"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/term-llm version")
  end
end
