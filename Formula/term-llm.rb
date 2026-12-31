class TermLlm < Formula
  desc "Terminal-first AI runtime for commands, chat, editing, tools, jobs, and agents"
  homepage "https://term-llm.com"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.172/term-llm_0.9.172_darwin_arm64.tar.gz"
      sha256 "88b1135c025821467ad6b11e5fb091558b8810f261542f839e338935d6e94142"
    end

    on_intel do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.172/term-llm_0.9.172_darwin_amd64.tar.gz"
      sha256 "9f5952d36016a7da96857941449c2ca79a1197206ad2f9352060ef92b8c973f2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.172/term-llm_0.9.172_linux_arm64.tar.gz"
      sha256 "3880bafc5c89ba9077765b8f09a7eaee9be530daa58e74b4ef2658da4a2cb2df"
    end

    on_intel do
      url "https://github.com/term-llm/term-llm/releases/download/v0.9.172/term-llm_0.9.172_linux_amd64.tar.gz"
      sha256 "d43c4e2849f22f5ea7ccbd9dc6556ce3a32aadb7c8057b27f9761a6f56149c90"
    end
  end

  def install
    bin.install "term-llm"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/term-llm version")
  end
end
