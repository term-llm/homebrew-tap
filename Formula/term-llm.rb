class TermLlm < Formula
  desc "Terminal-first AI runtime for commands, chat, editing, tools, jobs, and agents"
  homepage "https://term-llm.com"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.153/term-llm_0.9.153_darwin_arm64.tar.gz"
      sha256 "43857bafdffe5d286749a17f892c5ce7506e6ebaf70d9779c6381fcb5b55b008"
    end

    on_intel do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.153/term-llm_0.9.153_darwin_amd64.tar.gz"
      sha256 "f630a1bf82f609ad09e49f18cc9e7a3265089377bb9e35b83389e61e258ea1aa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.153/term-llm_0.9.153_linux_arm64.tar.gz"
      sha256 "a793228570a009243d515353e0822b13b848ef0cf5399f5994037802da0e4d76"
    end

    on_intel do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.153/term-llm_0.9.153_linux_amd64.tar.gz"
      sha256 "90c8ada581924e4fe96d24f2214e26ee96d98999c628e1be9602e14714c99ae2"
    end
  end

  def install
    bin.install "term-llm"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/term-llm version")
  end
end
