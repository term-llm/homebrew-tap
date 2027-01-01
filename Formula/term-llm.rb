class TermLlm < Formula
  desc "Terminal-first AI runtime for commands, chat, editing, tools, jobs, and agents"
  homepage "https://term-llm.com"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.175/term-llm_0.9.175_darwin_arm64.tar.gz"
      sha256 "8e8d6d6e8dff96d59159eec224992a86db107880698f834f9e92d9024e534f8a"
    end

    on_intel do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.175/term-llm_0.9.175_darwin_amd64.tar.gz"
      sha256 "9d5461d8827e795097d63a4a47cae5e0096486e8b98b95ba3f3d46229d034c22"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.175/term-llm_0.9.175_linux_arm64.tar.gz"
      sha256 "a16e00676441a2b7fe93260cec0c522363c2a83f2bd63be426a1f0476d5b3a70"
    end

    on_intel do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.175/term-llm_0.9.175_linux_amd64.tar.gz"
      sha256 "7efc838a6d4f38691a3526465c31a26e0ed805f3d2be34991cad70c883ed446b"
    end
  end

  def install
    bin.install "term-llm"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/term-llm version")
  end
end
