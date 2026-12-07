class CljKondo < Formula

  desc "A minimal and opinionated linter for Clojure code that sparks joy."
  homepage "https://github.com/borkdude/clj-kondo"
  version "2026.12.07"

  if OS.linux?
    url "https://github.com/borkdude/clj-kondo/releases/download/v2026.12.07/clj-kondo-2026.12.07-linux-static-amd64.zip"
    sha256 "cdfbfac3e03661aaf6d6c8a052109430371d571bb41ef2ec12d3c529242bd46e"
  else
    if Hardware::CPU.arm?
      url "https://github.com/borkdude/clj-kondo/releases/download/v2026.12.07/clj-kondo-2026.12.07-macos-aarch64.zip"
      sha256 "96f87a5a4f335a5b4b6127a7849292ad6499dcd149854682c76a770f67b9d2c8"
    else
      url "https://github.com/borkdude/clj-kondo/releases/download/v2026.12.07/clj-kondo-2026.12.07-macos-amd64.zip"
      sha256 "a41f41b643cde453c683da6700353b04a517e298e126d48cd1c205149ff6db41"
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
