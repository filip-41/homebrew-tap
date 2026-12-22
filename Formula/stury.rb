class Stury < Formula
  desc "Query, schema, and lossless edit tool for 15+ formats (jq, SQL, JSONPath)"
  homepage "https://github.com/filip-41/stury"
  version "0.5.1"
  license "MIT"

  on_macos do
    depends_on macos: :sequoia
    on_arm do
      url "https://github.com/filip-41/stury/releases/download/v0.5.1/stury-0.5.1-darwin-arm64.tar.gz"
      sha256 "e4ae01837c4d228fc11a46432162229ba1136de33d5cf32d11a0455466d8c318"
    end
    on_intel do
      url "https://github.com/filip-41/stury/releases/download/v0.5.1/stury-0.5.1-darwin-amd64.tar.gz"
      sha256 "5988b131156c4e540652172dbfa29006c6c19edade44f951ca9db57631856606"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/filip-41/stury/releases/download/v0.5.1/stury-0.5.1-linux-arm64.tar.gz"
      sha256 "cee4efe460b49f0ce79d378a142488f2ab403d0329229bc88aa2aec2d47a61df"
    end
    on_intel do
      url "https://github.com/filip-41/stury/releases/download/v0.5.1/stury-0.5.1-linux-amd64.tar.gz"
      sha256 "32f3727a0b665bacfd78387ced86657998d0b0a87332fccf0c85d47effaf2deb"
    end
  end

  def install
    bin.install "stury"
    man1.install "docs/stury.1"
    prefix.install "LICENSE", "THIRD_PARTY_NOTICES"
  end

  test do
    assert_equal "stury-#{version}", shell_output("#{bin}/stury --version").strip
    assert_equal "2", pipe_output("#{bin}/stury .a", '{"a":2}').strip
    assert_equal "2", pipe_output("#{bin}/stury --jsonpath '$.a'", '{"a":2}').strip
  end
end
