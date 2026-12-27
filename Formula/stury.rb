class Stury < Formula
  desc "Query, schema, and lossless edit tool for 20 formats (sq, jq, SQL, JSONPath)"
  homepage "https://github.com/filip-41/stury"
  version "0.6.0"
  license "MIT"

  on_macos do
    depends_on macos: :big_sur
    on_arm do
      url "https://github.com/filip-41/stury/releases/download/v0.6.0/stury-0.6.0-macos-aarch64.tar.gz"
      sha256 "9d25d79f512b469faed923f5f14f5616b69c3a11e44ae286665f50a2050bc612"
    end
    on_intel do
      url "https://github.com/filip-41/stury/releases/download/v0.6.0/stury-0.6.0-macos-x86_64.tar.gz"
      sha256 "f876aafd2cdd98a56e1ff09fcd207d1954c0b957d8f849ff1aff63e3ee78aefa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/filip-41/stury/releases/download/v0.6.0/stury-0.6.0-linux-aarch64.tar.gz"
      sha256 "561d66c2cbe57040cd811981cc94008da8bbd22f53fe78bdf9fb1f09e6a3658c"
    end
    on_intel do
      url "https://github.com/filip-41/stury/releases/download/v0.6.0/stury-0.6.0-linux-x86_64.tar.gz"
      sha256 "663f5dfd075683634fc771b23d1319df5a485bb1c98ec080f1bb80e49a079d81"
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
