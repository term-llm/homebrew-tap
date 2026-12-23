class TermLlm < Formula
  desc "Terminal-first AI runtime for commands, chat, editing, tools, jobs, and agents"
  homepage "https://term-llm.com"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.164/term-llm_0.9.164_darwin_arm64.tar.gz"
      sha256 "90a9e6f39425a4725350497bf3f65c50f5bcee8cfc927f4a87539cf7bdeac9a1"
    end

    on_intel do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.164/term-llm_0.9.164_darwin_amd64.tar.gz"
      sha256 "25b9fea7077545649f0db0decdd319d762cf2a1de0f8d966f24a76d71dcfbc1f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.164/term-llm_0.9.164_linux_arm64.tar.gz"
      sha256 "9aaf43cde05e849704fd651b6dcb2369320d45cdbe90c44ddea57a9a3cde0cb9"
    end

    on_intel do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.164/term-llm_0.9.164_linux_amd64.tar.gz"
      sha256 "d674100a2881bdf015cb92b50c028bf5eb2b378e1b8e92ae69ce9adb9816cd65"
    end
  end

  def install
    bin.install "term-llm"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/term-llm version")
  end
end
