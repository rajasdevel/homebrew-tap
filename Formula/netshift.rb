class Netshift < Formula
  desc "Run your own scripts when your public IP or connectivity changes"
  homepage "https://github.com/rajasdevel/netshift"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  # Prebuilt release archives. Bump with scripts/bump-formula.py in the netshift
  # repository, which takes the checksums from the release's SHA256SUMS.
  on_macos do
    on_arm do
      url "https://github.com/rajasdevel/netshift/releases/download/v0.8.0/netshift_0.8.0_darwin_arm64.tar.gz"
      sha256 "20b10711122170f0a5bbf502675a49ea9e91cc2501569e321227ac8ef1331416"
    end
    on_intel do
      url "https://github.com/rajasdevel/netshift/releases/download/v0.8.0/netshift_0.8.0_darwin_amd64.tar.gz"
      sha256 "9de5cb777237ba0b35320614a1e2a801419bf49d588171061245dbf858e36359"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rajasdevel/netshift/releases/download/v0.8.0/netshift_0.8.0_linux_arm64.tar.gz"
      sha256 "c474ff9486ab09a4a25dcf1f6e65f4112eb77541167d051a6c47ddc9b2076c84"
    end
    on_intel do
      url "https://github.com/rajasdevel/netshift/releases/download/v0.8.0/netshift_0.8.0_linux_amd64.tar.gz"
      sha256 "2d4592d2c51929da08a67243dd79f6909f0c9ca55791043ce8562881d5444b98"
    end
  end

  def install
    bin.install "netshift"
    pkgshare.install "config", "recipes"
    doc.install Dir["docs/*.md"]
  end

  def caveats
    <<~EOS
      Example profiles and recipes are in:
        #{opt_pkgshare}

      An installed NetShift service runs its own copy of the binary. After
      `brew upgrade netshift`, run this again for each profile:
        netshift --config PROFILE service install --start
    EOS
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/netshift --version").strip
    output = shell_output("#{bin}/netshift --config #{pkgshare}/config/example.json validate")
    assert_match "Valid profile \"example\"", output
  end
end
