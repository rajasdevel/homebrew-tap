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
      url "https://github.com/rajasdevel/netshift/releases/download/v0.8.1/netshift_0.8.1_darwin_arm64.tar.gz"
      sha256 "d89990e6519de9a8fa68696d339866e5c0f11751ceb5c820440b9d62ad2a13c1"
    end
    on_intel do
      url "https://github.com/rajasdevel/netshift/releases/download/v0.8.1/netshift_0.8.1_darwin_amd64.tar.gz"
      sha256 "1ff749eec3e0b0ee89d1f761cf8a5cc83f3f816b3680b0a7cd63bb84f278f99e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rajasdevel/netshift/releases/download/v0.8.1/netshift_0.8.1_linux_arm64.tar.gz"
      sha256 "09e32a77747b82f3c1e7bcb5a701575c373b5855613f4c2b96d7c79d78c320d5"
    end
    on_intel do
      url "https://github.com/rajasdevel/netshift/releases/download/v0.8.1/netshift_0.8.1_linux_amd64.tar.gz"
      sha256 "89172a8167aa0a7f5851676fc13dc2cffec4ac9fc99fb8c20e679dde063ef2b6"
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
