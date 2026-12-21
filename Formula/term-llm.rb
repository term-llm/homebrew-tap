class TermLlm < Formula
  desc "Terminal-first AI runtime for commands, chat, editing, tools, jobs, and agents"
  homepage "https://term-llm.com"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.159/term-llm_0.9.159_darwin_arm64.tar.gz"
      sha256 "683a82bf1ec697449403dc454a33df148f035f0065acf122f890ed2822e2431b"
    end

    on_intel do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.159/term-llm_0.9.159_darwin_amd64.tar.gz"
      sha256 "407cda1c12621ea775ca6bfe1b1b36f00a2a5ace828e29746be004fe31dd63cb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.159/term-llm_0.9.159_linux_arm64.tar.gz"
      sha256 "e33414071c7886f9367cbbf99ed4bc386c222ae1d341ccff2c2048ec79681eec"
    end

    on_intel do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.159/term-llm_0.9.159_linux_amd64.tar.gz"
      sha256 "d42d08bdc9102aa6b6de8daf576f35f06a6916fd3d484529b61a0f654533f33f"
    end
  end

  def install
    bin.install "term-llm"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/term-llm version")
  end
end
