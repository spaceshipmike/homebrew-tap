class Ekg < Formula
  desc "Compact in-place ping monitor that updates a status panel instead of scrolling"
  homepage "https://github.com/spaceshipmike/ekg"
  url "https://github.com/spaceshipmike/ekg/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "10f9db0a987728e58e960698642e32882c2058e0e3847aa3dfd143c0a846455c"
  license any_of: ["MIT", "Apache-2.0"]
  head "https://github.com/spaceshipmike/ekg.git", branch: "main"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args
    generate_completions_from_executable(bin/"ekg", "--completions")
    (buildpath/"ekg.1").write Utils.safe_popen_read(bin/"ekg", "--manpage")
    man1.install "ekg.1"
  end

  test do
    assert_match "ekg", shell_output("#{bin}/ekg --help")
    # -c 0 sends nothing and exits 0 without touching the network
    system bin/"ekg", "-c", "0", "127.0.0.1"
  end
end
