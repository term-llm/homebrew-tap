class TermLlm < Formula
  desc "Terminal-first AI runtime for commands, chat, editing, tools, jobs, and agents"
  homepage "https://term-llm.com"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.137/term-llm_0.9.137_darwin_arm64.tar.gz"
      sha256 "4a8f232cf57c373d518518ccd8c3ec43fb536bf16acc1a59dc23dfdf22a1c783"
    end

    on_intel do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.137/term-llm_0.9.137_darwin_amd64.tar.gz"
      sha256 "8b2f9894fd4d24e87936e47f6eddd500e57c015dd00fdb83d7efd6a6302aa0aa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.137/term-llm_0.9.137_linux_arm64.tar.gz"
      sha256 "15624ebaf98fd5c2a1d9ff27a4f95a265ac20afca703600354982d16575ec645"
    end

    on_intel do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.137/term-llm_0.9.137_linux_amd64.tar.gz"
      sha256 "425962f6322fa17180ca3cc93f65ba403208f5f9187e17f67ff1fec0c73ea928"
    end
  end

  def install
    bin.install "term-llm"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/term-llm version")
  end
end
