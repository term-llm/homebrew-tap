class TermLlm < Formula
  desc "Terminal-first AI runtime for commands, chat, editing, tools, jobs, and agents"
  homepage "https://term-llm.com"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.148/term-llm_0.9.148_darwin_arm64.tar.gz"
      sha256 "721ac4d3266ffe916ee29f55d8dc70eae3cdfd5c113f3619d0537412a1e3910b"
    end

    on_intel do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.148/term-llm_0.9.148_darwin_amd64.tar.gz"
      sha256 "15b9b9a2121afc58aab86aa5341aef157dfbcecd70ef1fc163b41fc865ec1336"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.148/term-llm_0.9.148_linux_arm64.tar.gz"
      sha256 "98cef2e7ebcf9a14a66b24ce29ddb32c276c906ed306f8d43cc8a561976e7ad8"
    end

    on_intel do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.148/term-llm_0.9.148_linux_amd64.tar.gz"
      sha256 "c8c1bb77c9b47883c95fd2d99855f9036bea656709354a4cd3c17b8664af7105"
    end
  end

  def install
    bin.install "term-llm"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/term-llm version")
  end
end
