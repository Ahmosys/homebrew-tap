# Written by the release workflow of https://github.com/Ahmosys/tenture: do not edit it here.
class Tenture < Formula
  desc "Animated wallpaper changes, slideshow and keyboard-driven picker"
  homepage "https://github.com/Ahmosys/tenture"
  url "https://github.com/Ahmosys/tenture/releases/download/v0.4.0/tenture-0.4.0-macos-universal.tar.gz"
  sha256 "c05872fcf40946269d6c9e3f1814894b5eacf2b3b772b3cb79b68917c08a1af4"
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
