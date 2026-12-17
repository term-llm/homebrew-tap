class TermLlm < Formula
  desc "Terminal-first AI runtime for commands, chat, editing, tools, jobs, and agents"
  homepage "https://term-llm.com"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.151/term-llm_0.9.151_darwin_arm64.tar.gz"
      sha256 "648ed65fb703fb9732546dbe2d2c93f510cefaf367e480d817e24a77a4cbd073"
    end

    on_intel do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.151/term-llm_0.9.151_darwin_amd64.tar.gz"
      sha256 "f10f2139cc2a6ef9c249397db1489c569fd2ab8abd4695092042287cb369ddee"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.151/term-llm_0.9.151_linux_arm64.tar.gz"
      sha256 "263852151a257707e621202289bd6d4b88033ba33119e29c719f9e9513411cb6"
    end

    on_intel do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.151/term-llm_0.9.151_linux_amd64.tar.gz"
      sha256 "bc201148e7401a1f81b6babc5f15cea7330e115f9350499264900123f02f3262"
    end
  end

  def install
    bin.install "term-llm"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/term-llm version")
  end
end
