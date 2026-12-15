class DshMacosNotify < Formula
  desc "Native notifications and session menu for DeepSeek Harness Desktop"
  homepage "https://github.com/realDGD/dsh-macos-notify"
  url "https://github.com/realDGD/dsh-macos-notify.git", tag: "v0.5.1"
  license "MIT"

  depends_on macos: :ventura

  def install
    libexec.install "package.json", "cordis.patch.yml", "lib", "macos", "scripts"
  end

  def caveats
    <<~EOS
      Open Desktop once to initialize its profile, then quit it. With Node.js 22+ and Apple Command Line Tools, run:
        node "#{opt_libexec}/scripts/install.mjs" --automatic --defer-start
        dsh plugin --profile desktop add "dsh-macos-notify@link:#{opt_libexec}"
      Restart DeepSeek Harness Desktop. Remove the plugin from Desktop before uninstalling the formula.
    EOS
  end

  test do
    assert_equal version.to_s, JSON.parse((libexec/"package.json").read).fetch("version")
    assert_path_exists libexec/"lib/index.js"
    assert_path_exists libexec/"macos/main.swift"
  end
end
