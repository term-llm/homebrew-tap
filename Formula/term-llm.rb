class TermLlm < Formula
  desc "Terminal-first AI runtime for commands, chat, editing, tools, jobs, and agents"
  homepage "https://term-llm.com"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.171/term-llm_0.9.171_darwin_arm64.tar.gz"
      sha256 "81f0858c75d22d0386626f22940dcbe45c693f7e1f7fa0c13450753eb2f20a36"
    end

    on_intel do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.171/term-llm_0.9.171_darwin_amd64.tar.gz"
      sha256 "070bff13e1f3394b7749d5b8a25e05d1cfbab583732ac38680e2b2d5b2408ea8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.171/term-llm_0.9.171_linux_arm64.tar.gz"
      sha256 "89158184fce1c631a5a18be83224faea86e51b0e5505a549e95b24e9c89fd25c"
    end

    on_intel do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.171/term-llm_0.9.171_linux_amd64.tar.gz"
      sha256 "c437674d2452ae3509c67fbaf525f8be9dc83fb42daf7db84a3f64a3dd651e61"
    end
  end

  def install
    bin.install "term-llm"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/term-llm version")
  end
end
