class TermLlm < Formula
  desc "Terminal-first AI runtime for commands, chat, editing, tools, jobs, and agents"
  homepage "https://term-llm.com"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.150/term-llm_0.9.150_darwin_arm64.tar.gz"
      sha256 "56aa31d32ca6dae22652bb85802cfbc4b898ba41a0f4b9fae37f964d5dd0debc"
    end

    on_intel do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.150/term-llm_0.9.150_darwin_amd64.tar.gz"
      sha256 "bac0cbe115618136472626ad2f7383d9ea27728018b6da27f158c449df6362e8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.150/term-llm_0.9.150_linux_arm64.tar.gz"
      sha256 "a4389e60cc64779d1f860cdea01977939f6baaa50df8bce0be1d756a1668b65b"
    end

    on_intel do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.150/term-llm_0.9.150_linux_amd64.tar.gz"
      sha256 "21bd76fc38e22da7edb52efed81821b52d519d1ae2a1b239fcd02066244363d4"
    end
  end

  def install
    bin.install "term-llm"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/term-llm version")
  end
end
