cask "berth" do
  version "1.3.0"
  sha256 "3bb78bdf4209cc2daa833a9df2d0ad349179c2fa315eaaf6778731b07d909e1b"

  url "https://github.com/10Pratik01/berth/releases/download/v#{version}/Berth.zip"
  name "Berth"
  desc "Extra docks on any edge of any screen"
  homepage "https://github.com/10Pratik01/berth"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Berth.app"

  zap trash: "~/Library/Application Support/Berth"

  caveats <<~EOS
    Berth isn't notarised by Apple yet. If macOS blocks it on first launch, open
    System Settings › Privacy & Security and click Open Anyway.
  EOS
end
