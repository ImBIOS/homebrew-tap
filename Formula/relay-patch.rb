# typed: false
# frozen_string_literal: true

class RelayPatch < Formula
  desc "Keep up-to-date upstream + your custom patches. Patches are intent, not diffs."
  homepage "https://github.com/ImBIOS/relay-patch"
  version "0.2.2"
  license "MIT"

  on_macos do
    on_intel do
      url "https://github.com/ImBIOS/relay-patch/releases/download/v#{version}/relay-patch-darwin-x64"
      sha256 "ef4cc9026a010c4a2cb1a6a5b77b627c6aeb504a21b9d4d48697c7bb95fbad9b"
    end
    on_arm do
      url "https://github.com/ImBIOS/relay-patch/releases/download/v#{version}/relay-patch-darwin-arm64"
      sha256 "aecbc00fe62ab00ccae5a1db70846e0524c7885480c09d2a5989ac59d902e10e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ImBIOS/relay-patch/releases/download/v#{version}/relay-patch-linux-x64"
      sha256 "9610456132a7f60ff15c0274e9c6f0918149fbe1623b67b60a5ebb452bf5bdfc"
    end
    on_arm do
      url "https://github.com/ImBIOS/relay-patch/releases/download/v#{version}/relay-patch-linux-arm64"
      sha256 "420dc888b7891118dd5f92d5e204e04f8bce19eff8678b7bbb2918a7d9bbe0a3"
    end
  end

  def install
    bin.install Dir["relay-patch*"].first => "relay-patch"
  end

  test do
    assert_match "relay-patch —", shell_output("#{bin}/relay-patch --help")
  end
end
