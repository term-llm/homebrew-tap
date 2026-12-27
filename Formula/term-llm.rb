class TermLlm < Formula
  desc "Terminal-first AI runtime for commands, chat, editing, tools, jobs, and agents"
  homepage "https://term-llm.com"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.169/term-llm_0.9.169_darwin_arm64.tar.gz"
      sha256 "2eed88f8b1419ed7b0fea4ce7c12110bd12bf19c31d10722343bb3b4e034c92c"
    end

    on_intel do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.169/term-llm_0.9.169_darwin_amd64.tar.gz"
      sha256 "2012da9bc41d12e849372edb776a15874bd4ba5fb9b87bc28057d87a6a978d20"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.169/term-llm_0.9.169_linux_arm64.tar.gz"
      sha256 "2544c43fd2a89a9dad86d7983165bf6c5fbffde72866f8f5e6ae88e38651bbb6"
    end

    on_intel do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.169/term-llm_0.9.169_linux_amd64.tar.gz"
      sha256 "3338b5ed64a78e442db2bd6e4de016bfc39313d352cc579230dfde73efd9fa1c"
    end
  end

  def install
    bin.install "term-llm"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/term-llm version")
  end
end
