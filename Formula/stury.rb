class Stury < Formula
  desc "Query, schema, and lossless edit tool for 30 formats (sq, jq, SQL, JSONPath)"
  homepage "https://github.com/filip-41/stury"
  version "0.7.1"
  license "MIT"

  on_macos do
    depends_on macos: :big_sur
    on_arm do
      url "https://github.com/filip-41/stury/releases/download/v0.7.1/stury-0.7.1-macos-aarch64.tar.gz"
      sha256 "f8e3d81d57cdd3364d73b8717396bba4d5fde50949f800d629aef694cbaa2607"
    end
    on_intel do
      url "https://github.com/filip-41/stury/releases/download/v0.7.1/stury-0.7.1-macos-x86_64.tar.gz"
      sha256 "debef18fcf82af9b839a5457fc19a50763ab8ccab639bcfc579d283ef7c3939e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/filip-41/stury/releases/download/v0.7.1/stury-0.7.1-linux-aarch64.tar.gz"
      sha256 "fcd98c0023cd15316d54894ae2e50b8ff927f32042dcb4b8f72efb795074d69b"
    end
    on_intel do
      url "https://github.com/filip-41/stury/releases/download/v0.7.1/stury-0.7.1-linux-x86_64.tar.gz"
      sha256 "f7b6dc2ee730118d7106e4294ad96b54727fab853a49116a05048ba25577f652"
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
