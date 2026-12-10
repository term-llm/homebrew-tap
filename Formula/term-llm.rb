class TermLlm < Formula
  desc "Terminal-first AI runtime for commands, chat, editing, tools, jobs, and agents"
  homepage "https://term-llm.com"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.143/term-llm_0.9.143_darwin_arm64.tar.gz"
      sha256 "f61b5474bb66f740b789e1ac397b10411e47e77c1dddcfa73db0b84c2ac8f4ca"
    end

    on_intel do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.143/term-llm_0.9.143_darwin_amd64.tar.gz"
      sha256 "1607d20076814dfc5d99c8958d16263091af19133fafb81b4ae8ddfcd4b63962"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.143/term-llm_0.9.143_linux_arm64.tar.gz"
      sha256 "9933651ffc8e325ed7279a492ed4c3cecb808f44f52394747522d90486e52d7b"
    end

    on_intel do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.143/term-llm_0.9.143_linux_amd64.tar.gz"
      sha256 "dbc0da3c7ae4540758ea82362f64634cc9f173d9a7d4db1a4010f08bf569fea1"
    end
  end

  def install
    bin.install "term-llm"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/term-llm version")
  end
end
