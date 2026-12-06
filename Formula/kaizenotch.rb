class Kaizenotch < Formula
  desc "Pomodoro timer and habit tracker that lives in your MacBook notch"
  homepage "https://github.com/nickaqmal02/ApexAgent"
  url "https://github.com/nickaqmal02/ApexAgent/archive/refs/tags/v0.4.0.tar.gz"
  sha256 "074b8cbcaa2bffceda8a5dfad7f6c194edba32a3cc6f350248cedcbea7a28175"
  license "MIT"

  depends_on macos: :ventura

  def install
    # SwiftPM has its own sandbox, which cannot run inside Homebrew's build sandbox
    system "swift", "build", "--disable-sandbox", "-c", "release", "--product", "KaizeNotch"
    bin.install ".build/release/KaizeNotch" => "kaizenotch"
  end

  # `brew services start kaizenotch` runs it now and at every login
  service do
    run opt_bin/"kaizenotch"
    keep_alive successful_exit: false
    process_type :interactive
  end

  def caveats
    <<~EOS
      Start KaizeNotch now and at every login:
        brew services start kaizenotch
      Then hover the notch at the top of your screen.
      Your data is kept in ~/Library/Application Support/KaizeNotch/
      (KaizeNotch was called StudyNotch before 0.3.0: its data folder is moved
      there the first time KaizeNotch starts.)
    EOS
  end

  test do
    assert_path_exists bin/"kaizenotch"
    assert_predicate bin/"kaizenotch", :executable?
  end
end
