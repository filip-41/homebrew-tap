class Stury < Formula
  desc "Query, schema, and lossless edit tool for 15+ formats (jq, SQL, JSONPath)"
  homepage "https://github.com/filip-41/stury"
  version "0.4.4"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia
    on_arm do
      url "https://github.com/filip-41/stury/releases/download/v0.4.4/stury-0.4.4-darwin-arm64.tar.gz"
      sha256 "e510d151ff89540be9b6916d2650f382e0ddba235acc7a6210a24460ee7ce36a"
    end
    on_intel do
      url "https://github.com/filip-41/stury/releases/download/v0.4.4/stury-0.4.4-darwin-amd64.tar.gz"
      sha256 "65ef1a220257624ab7059ac9893052edf250fa972c9677f4a76952e4a51b0673"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/filip-41/stury/releases/download/v0.4.4/stury-0.4.4-linux-arm64.tar.gz"
      sha256 "ba3b09c2fbf0120f6c06f4470d417f596001d7146f29782003d21f33333953cf"
    end
    on_intel do
      url "https://github.com/filip-41/stury/releases/download/v0.4.4/stury-0.4.4-linux-amd64.tar.gz"
      sha256 "c805cd4a85b236e6b23c7356a200b13afab806ddac1a51f89b814a5777521534"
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
