class Slidesk < Formula
    desc "Speaker companion"
    homepage "https://github.com/gouz/homebrew-tools"

    version "2.26.2"
    BASE_URL = "https://github.com/slidesk/slidesk/releases/download/#{version}"

    MAC_ARM_SHA = "41759f4e44afdf194fbd674564b1a9622a450d7b01ffa456f8ebedc15c75b3d0"
    MAC_AMD_SHA = "43589141eaef60e6d7d7f21af8138e08b84b895a7744997286f8adebece4e8ab"
    LINUX_ARM_SHA = "dbaf3deda672311773717a3b07d0e5b3f6839567cb6a751655240141deb9219a"
    LINUX_AMD_SHA = "a32cbbb00b3dfba56d58d40b60742033e7c4cb96fffa215c98267516a8d01cee"

    on_macos do
        on_arm do
            @@file_name = "slidesk_mac"
            sha256 MAC_ARM_SHA
        end
        on_intel do
            @@file_name = "slidesk_mac_intel"
            sha256 MAC_AMD_SHA
        end
    end
    on_linux do
        on_arm do
            @@file_name = "slidesk_linux-arm"
            sha256 LINUX_ARM_SHA
        end
        on_intel do
            @@file_name = "slidesk_linux-amd"
            sha256 LINUX_AMD_SHA
        end
    end

    url "#{BASE_URL}/#{@@file_name}.tar.gz"

    def install
        bin.install "#{@@file_name}" => "slidesk"
    end
end
