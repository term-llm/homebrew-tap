class TermLlm < Formula
  desc "Terminal-first AI runtime for commands, chat, editing, tools, jobs, and agents"
  homepage "https://term-llm.com"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.147/term-llm_0.9.147_darwin_arm64.tar.gz"
      sha256 "482f64420fafb7b539a3a030fc2ba4eb87f40fb941f758418f2f97e6571af2e7"
    end

    on_intel do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.147/term-llm_0.9.147_darwin_amd64.tar.gz"
      sha256 "0ba0d287e3d5fc9608869a03a1f628b9c368717d56f564daad8a00745bc3a3d7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.147/term-llm_0.9.147_linux_arm64.tar.gz"
      sha256 "cfb0c9b1f7082cc4e48d2892d2db64ee9d2bb7f3f9548cf984137541ce308972"
    end

    on_intel do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.147/term-llm_0.9.147_linux_amd64.tar.gz"
      sha256 "27a04245e83467a53bee265f5dcea87384b63ce62f87d11f29af96c7058876ad"
    end
  end

  def install
    bin.install "term-llm"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/term-llm version")
  end
end
