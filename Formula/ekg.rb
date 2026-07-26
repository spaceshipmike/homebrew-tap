class Ekg < Formula
  desc "Compact in-place ping monitor that updates a status panel instead of scrolling"
  homepage "https://github.com/spaceshipmike/ekg"
  url "https://github.com/spaceshipmike/ekg/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "85798bfe2c691a8a7b2c0f6ab27083e461c4bfbb2103546e1ff2a808a9c4d028"
  license any_of: ["MIT", "Apache-2.0"]
  head "https://github.com/spaceshipmike/ekg.git", branch: "main"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
  end

  test do
    assert_match "ekg", shell_output("#{bin}/ekg --help")
    # -c 0 sends nothing and exits 0 without touching the network
    system bin/"ekg", "-c", "0", "127.0.0.1"
  end
end
