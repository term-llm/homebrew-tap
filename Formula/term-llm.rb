class TermLlm < Formula
  desc "Terminal-first AI runtime for commands, chat, editing, tools, jobs, and agents"
  homepage "https://term-llm.com"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.163/term-llm_0.9.163_darwin_arm64.tar.gz"
      sha256 "5166ab389693069e17fc81920bd514c0e620848f95624f301dc13b07e86157ea"
    end

    on_intel do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.163/term-llm_0.9.163_darwin_amd64.tar.gz"
      sha256 "4dd77d024010f7a007d1abcc827a2d4f1d8508118b946d94d4ab9790ba502b2b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.163/term-llm_0.9.163_linux_arm64.tar.gz"
      sha256 "b92ef1c1815fcb3222c7cd46af962f4c6e7e01a4abc5b0c803c401d2d9cd11b5"
    end

    on_intel do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.163/term-llm_0.9.163_linux_amd64.tar.gz"
      sha256 "385ae8f64ee89b159aa85368d134249056a1b38cbefbd7216de8b01c388b6314"
    end
  end

  def install
    bin.install "term-llm"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/term-llm version")
  end
end
