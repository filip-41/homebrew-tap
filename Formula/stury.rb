class Stury < Formula
  desc "Query, schema, and lossless edit tool for 15+ formats (jq, SQL, JSONPath)"
  homepage "https://github.com/filip-41/stury"
  version "0.4.0"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia
    on_arm do
      url "https://github.com/filip-41/stury/releases/download/v0.4.0/stury-0.4.0-darwin-arm64.tar.gz"
      sha256 "ecfce5c740382eae31e6bc5f902a4e5eb76645910fcb28c14653621bb452f758"
    end
    on_intel do
      url "https://github.com/filip-41/stury/releases/download/v0.4.0/stury-0.4.0-darwin-amd64.tar.gz"
      sha256 "6f1cf577232282b3791b607ed1524f8645018de1490290c68c57d30e1ecfb8ea"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/filip-41/stury/releases/download/v0.4.0/stury-0.4.0-linux-arm64.tar.gz"
      sha256 "32043c9c7007dd21d81a511e730ee645d60521cdbd1faee9daac15cbf4f57384"
    end
    on_intel do
      url "https://github.com/filip-41/stury/releases/download/v0.4.0/stury-0.4.0-linux-amd64.tar.gz"
      sha256 "10f57bbd40a21dd4e5faa380b762705249bd9ac87e8142618dc64f12f617dd3a"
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
