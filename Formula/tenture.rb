# Written by the release workflow of https://github.com/Ahmosys/tenture: do not edit it here.
class Tenture < Formula
  desc "Animated wallpaper changes, slideshow and keyboard-driven picker"
  homepage "https://github.com/Ahmosys/tenture"
  url "https://github.com/Ahmosys/tenture/releases/download/v0.10.0/tenture-0.10.0-macos-universal.tar.gz"
  sha256 "ab2e24a3a6a93c5d7accb7e73cb983943260c0c392253fdce15ca4aa328a069a"
  license "MIT"

  depends_on macos: :sonoma

  def install
    bin.install "tenture"
    pkgshare.install "config.example.jsonc", "config.schema.json"
    prefix.install "LICENSE-WalBridge"
  end

  def caveats
    <<~EOS
      To create your settings, then set "directory" to your wallpaper folder:
        mkdir -p ~/.config/tenture
        cp -n #{opt_pkgshare}/config.example.jsonc ~/.config/tenture/config.json
        ln -s #{opt_pkgshare}/config.schema.json ~/.config/tenture/
    EOS
  end

  test do
    assert_equal "tenture #{version}", shell_output("#{bin}/tenture --version").strip
  end
end
