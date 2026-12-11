class TermLlm < Formula
  desc "Terminal-first AI runtime for commands, chat, editing, tools, jobs, and agents"
  homepage "https://term-llm.com"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.144/term-llm_0.9.144_darwin_arm64.tar.gz"
      sha256 "a20ec609da0132a50ddba34ff44a7120b6569fdd1ef039d5ee40e948648cf5ca"
    end

    on_intel do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.144/term-llm_0.9.144_darwin_amd64.tar.gz"
      sha256 "463ebcfbcae451eb7d3ab189f0dcbbc02ff8b3d78acceade48c93d1ca52c98b2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.144/term-llm_0.9.144_linux_arm64.tar.gz"
      sha256 "1bc416da8d0395f21fc55adb4a18c44556ec5f66aeac562b18fb1fb3e0574b29"
    end

    on_intel do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.144/term-llm_0.9.144_linux_amd64.tar.gz"
      sha256 "2f5fa2637a2befccd2f3ed19d18112643ebe82d8176939cc95b9250f08da15b9"
    end
  end

  def install
    bin.install "term-llm"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/term-llm version")
  end
end
