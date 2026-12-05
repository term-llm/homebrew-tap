class TermLlm < Formula
  desc "Terminal-first AI runtime for commands, chat, editing, tools, jobs, and agents"
  homepage "https://term-llm.com"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.138/term-llm_0.9.138_darwin_arm64.tar.gz"
      sha256 "271bff828823679053feaa598f3a027246919777d0b936de735589ce2fceb6c0"
    end

    on_intel do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.138/term-llm_0.9.138_darwin_amd64.tar.gz"
      sha256 "d24c73e5a61c1aaa916e317fcc4527c99852c9b43e4f1e7037c72ca6b183e28c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.138/term-llm_0.9.138_linux_arm64.tar.gz"
      sha256 "fd5fd7e081e307a6dbd5c8cef592938fc66c1427a93c97e94f3f92880ed2eb99"
    end

    on_intel do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.138/term-llm_0.9.138_linux_amd64.tar.gz"
      sha256 "4ace7da86a0f0d5548740771bb7c7bf3d8eb09f8352a860d63760dbb73969710"
    end
  end

  def install
    bin.install "term-llm"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/term-llm version")
  end
end
