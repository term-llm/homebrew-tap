class TermLlm < Formula
  desc "Terminal-first AI runtime for commands, chat, editing, tools, jobs, and agents"
  homepage "https://term-llm.com"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.162/term-llm_0.9.162_darwin_arm64.tar.gz"
      sha256 "014af6e92b182e96bd1089981fc48f05f058c9f92a65f0d7b2e8cbdfd0c6af49"
    end

    on_intel do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.162/term-llm_0.9.162_darwin_amd64.tar.gz"
      sha256 "ce4c6dd509e47f8c1c66f12bb9b32fbe57ee9b1ae36e5b3c4f2f0f48255c1d56"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.162/term-llm_0.9.162_linux_arm64.tar.gz"
      sha256 "0efbaf9e84129dc564beb9e58f900dc68684c85f2b4101411deffea979a06f07"
    end

    on_intel do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.162/term-llm_0.9.162_linux_amd64.tar.gz"
      sha256 "f182de9861e55cb4f55cc1549a81203c33dbb6e9e66b7d123858451ab77f9234"
    end
  end

  def install
    bin.install "term-llm"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/term-llm version")
  end
end
