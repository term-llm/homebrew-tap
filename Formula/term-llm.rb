class TermLlm < Formula
  desc "Terminal-first AI runtime for commands, chat, editing, tools, jobs, and agents"
  homepage "https://term-llm.com"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.157/term-llm_0.9.157_darwin_arm64.tar.gz"
      sha256 "ba8f06a22d969fe0aa1e3a35bba7e9775458394c903f7f361489d3d461115415"
    end

    on_intel do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.157/term-llm_0.9.157_darwin_amd64.tar.gz"
      sha256 "1605c5424e5bc0e6515c063b715f1554b20ec6ba7dbf31d033fb0478a5782148"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.157/term-llm_0.9.157_linux_arm64.tar.gz"
      sha256 "69b4bab4c3dc0185a3d562a1ca3498c1fe3b6544093129f869822fa332efdc3a"
    end

    on_intel do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.157/term-llm_0.9.157_linux_amd64.tar.gz"
      sha256 "0e6c6825e137b343ba46470e0ca735087dce068e4026cb540a022901d1d06506"
    end
  end

  def install
    bin.install "term-llm"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/term-llm version")
  end
end
