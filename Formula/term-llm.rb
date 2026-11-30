class TermLlm < Formula
  desc "Terminal-first AI runtime for commands, chat, editing, tools, jobs, and agents"
  homepage "https://term-llm.com"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.133/term-llm_0.9.133_darwin_arm64.tar.gz"
      sha256 "6b2d10bf174299a5b12b522355b583b275e4523b6daaa48f328f543b1fc28fb9"
    end

    on_intel do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.133/term-llm_0.9.133_darwin_amd64.tar.gz"
      sha256 "ce1c2ce13d6dc8b48c3a1d32d3a68ef2153f6d473cebb51c2995488d0f4aa017"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.133/term-llm_0.9.133_linux_arm64.tar.gz"
      sha256 "60dfcf0d20ac1906b468e5dcd2314a60805d56a424094f9f6f935885902a610f"
    end

    on_intel do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.133/term-llm_0.9.133_linux_amd64.tar.gz"
      sha256 "34862b930bf80fe4130cf720f53394bd11792670b44d96bd60af5bea77674b06"
    end
  end

  def install
    bin.install "term-llm"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/term-llm version")
  end
end
