class Pacebar < Formula
  desc "Menu bar gauge for Claude Code's 5-hour, weekly, and monthly spend limits"
  homepage "https://github.com/childish-sambino/pacebar"
  url "https://github.com/childish-sambino/pacebar/archive/refs/tags/v0.4.0.tar.gz"
  sha256 "14dc8f4bc35d991c7a5c157c8a075e194140aef52700da0e01e61108c6ac601a"
  license "MIT"
  head "https://github.com/childish-sambino/pacebar.git", branch: "main"

  depends_on xcode: ["16.0", :build]
  depends_on macos: :sonoma

  deny_network_access!

  def install
    system "swift", "build", *std_swift_args, "--product", "Pacebar"
    contents = prefix/"Pacebar.app/Contents"
    (contents/"MacOS").install ".build/release/Pacebar"
    contents.install "Info.plist"
    (contents/"Resources").install "Resources/AppIcon.icns"
    # Ad-hoc signing seals Info.plist into the signature.
    system "codesign", "--force", "--sign", "-", prefix/"Pacebar.app"
  end

  def caveats
    <<~EOS
      Pacebar reads Claude Code's sign-in from your Keychain through /usr/bin/security.
      Choose Always Allow when macOS asks.

      If you installed Pacebar from a clone with ./install.sh, run ./uninstall.sh
      in that clone before starting the service, so only one copy runs.
    EOS
  end

  service do
    run opt_prefix/"Pacebar.app/Contents/MacOS/Pacebar"
    keep_alive successful_exit: false
    process_type :interactive
    log_path var/"log/pacebar.log"
    error_log_path var/"log/pacebar.log"
  end

  test do
    # The snapshot renderer fails inside Homebrew's test sandbox, so this checks the CLI instead.
    assert_match "usage: Pacebar --snapshot <dir>",
                 shell_output("#{prefix}/Pacebar.app/Contents/MacOS/Pacebar --snapshot 2>&1", 2)
    system "codesign", "--verify", "--strict", prefix/"Pacebar.app"
  end
end
