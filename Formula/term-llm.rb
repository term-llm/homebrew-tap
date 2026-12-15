class TermLlm < Formula
  desc "Terminal-first AI runtime for commands, chat, editing, tools, jobs, and agents"
  homepage "https://term-llm.com"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.149/term-llm_0.9.149_darwin_arm64.tar.gz"
      sha256 "51e6c593569dc568428314763129055a37869ef99ae679b0f1f85b69c0d290c7"
    end

    on_intel do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.149/term-llm_0.9.149_darwin_amd64.tar.gz"
      sha256 "01f3a7b7060edd2ea962fdb6bd626beeb0a5552f563ebaae57a2ed5873cd21b1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.149/term-llm_0.9.149_linux_arm64.tar.gz"
      sha256 "6032e09da2a7104d4c693ff4a93c542a3b025f74feae75c5a466e54e6fe962a5"
    end

    on_intel do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.149/term-llm_0.9.149_linux_amd64.tar.gz"
      sha256 "ec9bde5f54285fe76ceb76220a903b3a93c0caa4d4869ab6fa7df8874ccc68b9"
    end
  end

  def install
    bin.install "term-llm"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/term-llm version")
  end
end
