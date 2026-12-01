class CljKondo < Formula

  desc "A minimal and opinionated linter for Clojure code that sparks joy."
  homepage "https://github.com/borkdude/clj-kondo"
  version "2026.12.01"

  if OS.linux?
    url "https://github.com/borkdude/clj-kondo/releases/download/v2026.12.01/clj-kondo-2026.12.01-linux-static-amd64.zip"
    sha256 "c7649e7093a919ed793136dfee367cd295c55a9c93f6d4ee6ddc76be0ef65e50"
  else
    if Hardware::CPU.arm?
      url "https://github.com/borkdude/clj-kondo/releases/download/v2026.12.01/clj-kondo-2026.12.01-macos-aarch64.zip"
      sha256 "986c670fc79808fe0611a0d37002d9fe3ad9745fe336f5762a27f011297af6b4"
    else
      url "https://github.com/borkdude/clj-kondo/releases/download/v2026.12.01/clj-kondo-2026.12.01-macos-amd64.zip"
      sha256 "3cb27b6d66875bbfc24bf9084164c370ce7beefa74d1543f100efb1f250cb759"
    end
  end

  def install
    bin.install "clj-kondo"
  end

  test do
    testfile = testpath/"test.clj"
    testfile.write "(defn foo [x] x) (foo 1 2 3)"
    assert_match "Wrong number of args (3) passed to user/foo",
                 shell_output("#{bin}/clj-kondo --lint #{testfile} 2>&1")
  end
end
