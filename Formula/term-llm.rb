class TermLlm < Formula
  desc "Terminal-first AI runtime for commands, chat, editing, tools, jobs, and agents"
  homepage "https://term-llm.com"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.139/term-llm_0.9.139_darwin_arm64.tar.gz"
      sha256 "87dba43bad293d4770bd6eb4e08fb729269fe9ed4cc0b9ade582493a01f8f0bc"
    end

    on_intel do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.139/term-llm_0.9.139_darwin_amd64.tar.gz"
      sha256 "d2495e80f74a2656c490ea4dd5a0810986d31f6c4e09bc9dc1b1bc8692510c03"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.139/term-llm_0.9.139_linux_arm64.tar.gz"
      sha256 "0770931f9175b7417d67c90c8c5ac3b7fcad33d254ade113a5e64f91b7068c45"
    end

    on_intel do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.139/term-llm_0.9.139_linux_amd64.tar.gz"
      sha256 "52b06fd6a8023bd88473ea5f0146555c923932298bbbe4eaadb5c8b2d6128e6a"
    end
  end

  def install
    bin.install "term-llm"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/term-llm version")
  end
end
