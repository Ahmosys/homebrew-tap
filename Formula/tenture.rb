# Written by the release workflow of https://github.com/Ahmosys/tenture: do not edit it here.
class Tenture < Formula
  desc "Animated wallpaper changes, slideshow and keyboard-driven picker"
  homepage "https://github.com/Ahmosys/tenture"
  url "https://github.com/Ahmosys/tenture/releases/download/v0.11.0/tenture-0.11.0-macos-universal.tar.gz"
  sha256 "60962d90bdb4a98e9083f2460065eaed5878543897d81b6b5c042d96943cf762"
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
