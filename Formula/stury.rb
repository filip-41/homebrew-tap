class Stury < Formula
  desc "Query, schema, and lossless edit tool for 20 formats (sq, jq, SQL, JSONPath)"
  homepage "https://github.com/filip-41/stury"
  version "0.7.0"
  license "MIT"

  on_macos do
    depends_on macos: :big_sur
    on_arm do
      url "https://github.com/filip-41/stury/releases/download/v0.7.0/stury-0.7.0-macos-aarch64.tar.gz"
      sha256 "4c1480f277a835379cb693af4e92569f34e4a8f542c7202340072c6681166ddc"
    end
    on_intel do
      url "https://github.com/filip-41/stury/releases/download/v0.7.0/stury-0.7.0-macos-x86_64.tar.gz"
      sha256 "0842d786a9f11220ceae64149693dc6042d8ef090d0647bc65fee4acd16bec1b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/filip-41/stury/releases/download/v0.7.0/stury-0.7.0-linux-aarch64.tar.gz"
      sha256 "14663d3b2cdfde18c78e7093bead436a24646b8428a17775d5ada5911348eeac"
    end
    on_intel do
      url "https://github.com/filip-41/stury/releases/download/v0.7.0/stury-0.7.0-linux-x86_64.tar.gz"
      sha256 "a83818caad6d1cb7086dd3b9f44696918b78f4015eb214d1374a6a5fd1e09187"
    end
  end

  def install
    bin.install "stury"
    man1.install "docs/stury.1"
    include.install "capi/stury.h" if File.exist?("capi/stury.h")
    lib.install Dir["capi/libstury_c.*"] if Dir.exist?("capi")
    prefix.install "LICENSE", "THIRD_PARTY_NOTICES.md"
  end

  test do
    assert_match "stury #{version}", shell_output("#{bin}/stury --version").strip
    assert_equal "2", pipe_output("#{bin}/stury '.a'", '{"a":2}').strip
    assert_equal "2", pipe_output("#{bin}/stury --sq 'input.a'", '{"a":2}').strip
    assert_equal "2", pipe_output("#{bin}/stury --jq '.a'", '{"a":2}').strip
    assert_equal "2", pipe_output("#{bin}/stury --jsonpath '$.a'", '{"a":2}').strip
  end
end
