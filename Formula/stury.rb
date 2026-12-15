class Stury < Formula
  desc "Query, schema, and lossless edit tool for 15+ formats (jq, SQL, JSONPath)"
  homepage "https://github.com/filip-41/stury"
  version "0.4.5"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia
    on_arm do
      url "https://github.com/filip-41/stury/releases/download/v0.4.5/stury-0.4.5-darwin-arm64.tar.gz"
      sha256 "74f6fdd04013bedef31ddcfb0b7447113829037e986e28ea6f47600db9ba1451"
    end
    on_intel do
      url "https://github.com/filip-41/stury/releases/download/v0.4.5/stury-0.4.5-darwin-amd64.tar.gz"
      sha256 "e322b9418b99d219030f1e078474ac028b5a5b4907bbf5baea31c3a0420f1e80"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/filip-41/stury/releases/download/v0.4.5/stury-0.4.5-linux-arm64.tar.gz"
      sha256 "a9ced2e8f8db0fe2b115e62e64cbd2cbec905a546ace4fcfb5cff967b00780d2"
    end
    on_intel do
      url "https://github.com/filip-41/stury/releases/download/v0.4.5/stury-0.4.5-linux-amd64.tar.gz"
      sha256 "7859a17bd40caaf10e24fe40c9aba258873f2702aebfbeb4a749a3d1c547096b"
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
