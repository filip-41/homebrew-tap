class Stury < Formula
  desc "Query, schema, and lossless edit tool for 15+ formats (jq, SQL, JSONPath)"
  homepage "https://github.com/filip-41/stury"
  version "0.4.2"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia
    on_arm do
      url "https://github.com/filip-41/stury/releases/download/v0.4.2/stury-0.4.2-darwin-arm64.tar.gz"
      sha256 "c6aa0d9c6ee2f1d6ca0bb152d75eceef1835ec629812bd1964af96e8717eb658"
    end
    on_intel do
      url "https://github.com/filip-41/stury/releases/download/v0.4.2/stury-0.4.2-darwin-amd64.tar.gz"
      sha256 "4c3a094dc58a003fbdd67a8971b634e8a397d22f694197d7f6177ce57cdd193d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/filip-41/stury/releases/download/v0.4.2/stury-0.4.2-linux-arm64.tar.gz"
      sha256 "a3d0ce845aab2a690602a586ffdc64076b4f0ba9ee8f8e9b4743342cb4737faf"
    end
    on_intel do
      url "https://github.com/filip-41/stury/releases/download/v0.4.2/stury-0.4.2-linux-amd64.tar.gz"
      sha256 "1c1f27f074c0af6dd3963df059b449097dca12a0ea398d5f00d66a33354c35ad"
    end
  end

  def install
    bin.install "stury"
    man1.install "docs/stury.1"
  end

  test do
    assert_equal "stury-#{version}", shell_output("#{bin}/stury --version").strip
    assert_equal "2", pipe_output("#{bin}/stury .a", '{"a":2}').strip
    assert_equal "2", pipe_output("#{bin}/stury --jsonpath '$.a'", '{"a":2}').strip
  end
end
