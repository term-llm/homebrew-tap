class TermLlm < Formula
  desc "Terminal-first AI runtime for commands, chat, editing, tools, jobs, and agents"
  homepage "https://term-llm.com"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.165/term-llm_0.9.165_darwin_arm64.tar.gz"
      sha256 "2cb50799effde70829ad84bfa9098e59fcdeef205c6d2c2c300f331b300d15a6"
    end

    on_intel do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.165/term-llm_0.9.165_darwin_amd64.tar.gz"
      sha256 "4441da2277d7adbcc7fd69777ceba75ea3590e8cb7665fa386a4d99eed13d131"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.165/term-llm_0.9.165_linux_arm64.tar.gz"
      sha256 "2942728dc14d05793748d7d76786d3c174dd54c868c196a45c99794a98749412"
    end

    on_intel do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.165/term-llm_0.9.165_linux_amd64.tar.gz"
      sha256 "0188564cbe33216a8b5271b209efddb91331639a312ac2a74371f73783ddb1dc"
    end
  end

  def install
    bin.install "term-llm"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/term-llm version")
  end
end
