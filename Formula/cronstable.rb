class Cronstable < Formula
  desc "Job scheduler with retries, alerts, run history, and dashboards"
  homepage "https://github.com/ptweezy/cronstable"
  version "1.2.77"
  license "MIT"

  # Serve the signed + notarized (macOS) self-contained release binaries, so
  # there is no Python or compile step for the user. This file is generated on
  # every release by packaging/homebrew/render-formula.sh in the cronstable repo;
  # edit the template there, not this copy.
  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ptweezy/cronstable/releases/download/1.2.77/cronstable-macos-arm64"
      sha256 "9d4a37189b656cdea0037e42f8d39600ac8550131b0f892973b4e09f3c875586"
    else
      url "https://github.com/ptweezy/cronstable/releases/download/1.2.77/cronstable-macos-amd64"
      sha256 "febb566b4629087232af1cf848a1e42d0b71acf2f8d1d701848492c104357434"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ptweezy/cronstable/releases/download/1.2.77/cronstable-linux-arm64"
      sha256 "4fd8c776f519ad6f39f208c856a90d9f4421b482b9c06ed23e7df539781feed7"
    else
      url "https://github.com/ptweezy/cronstable/releases/download/1.2.77/cronstable-linux-amd64"
      sha256 "fba306ead461ec30b4e5aadf01933b7ea57675d939a11f6fcad6579830611142"
    end
  end

  livecheck do
    url :url
    strategy :github_latest
  end

  def install
    # The release asset is a single self-contained executable; it is the only
    # file staged from a non-archive download. Install it under its plain name.
    bin.install Dir["*"].first => "cronstable"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cronstable --version")
  end
end
