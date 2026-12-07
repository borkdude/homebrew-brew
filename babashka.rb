class Babashka < Formula
  desc "Native, fast starting Clojure interpreter for scripting."
  homepage "https://github.com/babashka/babashka"
  version "1.13.231"
  license "EPL-1.0"

  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/babashka/babashka/releases/download/v1.13.231/babashka-1.13.231-linux-aarch64-static.tar.gz"
      sha256 "e8aec8434509c49bc9b608f674a859cbb479ba62e92e70d73016068bfce377a2"
    else
      url "https://github.com/babashka/babashka/releases/download/v1.13.231/babashka-1.13.231-linux-amd64.tar.gz"
      sha256 "3d9e36a6154491ee47d49c57a7e30e23c21e75475c407fbef091ae96ed40a4c7"
    end
  else
    if Hardware::CPU.arm?
      url "https://github.com/babashka/babashka/releases/download/v1.13.231/babashka-1.13.231-macos-aarch64.tar.gz"
      sha256 "fe4d1bb2cf8a563209328cfc4eb3f992c28cf967c6dab560d873c05a8e1e5497"
    else url "https://github.com/babashka/babashka/releases/download/v1.13.231/babashka-1.13.231-macos-amd64.tar.gz"
      sha256 "e527ecd12fa13c5b158d09993fbb0de889922403c76818ecbeb007829b6470ed"
    end
  end

  def install
    bin.install "bb"

    # maybe in a future release:
    #   bin.install "bbk"
  end

  test do
    assert_equal "hello\n",
                 pipe_output("#{bin}/bb -e '(println \"hello\")'")
  end
end
