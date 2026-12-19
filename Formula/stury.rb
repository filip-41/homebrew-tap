class Stury < Formula
  desc "Query, schema, and lossless edit tool for 15+ formats (jq, SQL, JSONPath)"
  homepage "https://github.com/filip-41/stury"
  version "0.5.0"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia
    on_arm do
      url "https://github.com/filip-41/stury/releases/download/v0.5.0/stury-0.5.0-darwin-arm64.tar.gz"
      sha256 "4b62bb462301bcc5017e6d7584b8cc2bbb29be91dc8a54425da02218789f4e50"
    end
    on_intel do
      url "https://github.com/filip-41/stury/releases/download/v0.5.0/stury-0.5.0-darwin-amd64.tar.gz"
      sha256 "5e52fb628df288b18352a02765491938b2aa50b90f9e96338ca903c8111c542b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/filip-41/stury/releases/download/v0.5.0/stury-0.5.0-linux-arm64.tar.gz"
      sha256 "2429f896dc3d60c99956a1a48c825920bc4a62ec63236ab080cc16972d4123f6"
    end
    on_intel do
      url "https://github.com/filip-41/stury/releases/download/v0.5.0/stury-0.5.0-linux-amd64.tar.gz"
      sha256 "f812a4e2df035ffae6cac76ff9de868afe3264f5094a4389781812ca728d36d7"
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
