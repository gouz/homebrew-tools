class Slidesk < Formula
    desc "Speaker companion"
    homepage "https://github.com/gouz/homebrew-tools"

    version "2.27.1"
    BASE_URL = "https://github.com/slidesk/slidesk/releases/download/#{version}"

    MAC_ARM_SHA = "08d2fb4d884b64ed29cf1845dd9847c0b4fb8192529b71683504ece23a8090a7"
    MAC_AMD_SHA = "93442bde76dcf7b60cdfad761ace6bf510e11461717ad82d20d2ae1cf1c5ed1a"
    LINUX_ARM_SHA = "471cb0dc7eb3c65d1b0bb2769810c8ce4d2d8bef9aeee4ca405fa72bde3e609b"
    LINUX_AMD_SHA = "22d8139bab4d4653d3703b1dd2aefb526eaa24edeb59aed379fcd844e4b921ec"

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
