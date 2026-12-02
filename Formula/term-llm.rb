class TermLlm < Formula
  desc "Terminal-first AI runtime for commands, chat, editing, tools, jobs, and agents"
  homepage "https://term-llm.com"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.136/term-llm_0.9.136_darwin_arm64.tar.gz"
      sha256 "287852a79d496bf239f1fc0802e6ae8f817bf02b98c823dec25397bc1932ca5b"
    end

    on_intel do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.136/term-llm_0.9.136_darwin_amd64.tar.gz"
      sha256 "47c5e54d7606c86b8dd61fdbf5038a3ca6a9996bec3e2f2cb55ab6619d31101b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.136/term-llm_0.9.136_linux_arm64.tar.gz"
      sha256 "ae23fc0f146450c024013d9fab4e1ec9886aa1863fea50c65e28f4f42e1f0972"
    end

    on_intel do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.136/term-llm_0.9.136_linux_amd64.tar.gz"
      sha256 "4c6fb22cbc12e0eb82656d51716966369dbeb8bb4b3c46ae7c7bdfc853d7a27e"
    end
  end

  def install
    bin.install "term-llm"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/term-llm version")
  end
end
