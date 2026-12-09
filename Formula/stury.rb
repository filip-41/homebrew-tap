class Stury < Formula
  desc "Query, schema, and lossless edit tool for 15+ formats (jq, SQL, JSONPath)"
  homepage "https://github.com/filip-41/stury"
  version "0.4.3"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia
    on_arm do
      url "https://github.com/filip-41/stury/releases/download/v0.4.3/stury-0.4.3-darwin-arm64.tar.gz"
      sha256 "56cc61193c891f630173bc54c3d9381e3ba579d07c3d4e3ffc3d4f4719c8fefc"
    end
    on_intel do
      url "https://github.com/filip-41/stury/releases/download/v0.4.3/stury-0.4.3-darwin-amd64.tar.gz"
      sha256 "65105bd2cc3629eba921ee6059d8ff6ba71076387466a8eadf92fb41d75b5527"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/filip-41/stury/releases/download/v0.4.3/stury-0.4.3-linux-arm64.tar.gz"
      sha256 "d17f708098fdbccf6b501d31c2a72562962b0714c46de4181b03e226b4defdc3"
    end
    on_intel do
      url "https://github.com/filip-41/stury/releases/download/v0.4.3/stury-0.4.3-linux-amd64.tar.gz"
      sha256 "5060d9adc6d8f1ef5183f2b735d349610e4d4c39619187b85dc11ca08dbd757a"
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
