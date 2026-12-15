class Slidesk < Formula
    desc "Speaker companion"
    homepage "https://github.com/gouz/homebrew-tools"

    version "2.29.0"
    BASE_URL = "https://github.com/slidesk/slidesk/releases/download/#{version}"

    MAC_ARM_SHA = "f3ff18a5d685a1425dcd4286b3270962bf4bca99a184685e5aa4919cdd4a0d24"
    MAC_AMD_SHA = "89ef3fe8d18d75496851c380dbdd1d558c6cbe649151b53bed2e5ace617f5cfd"
    LINUX_ARM_SHA = "939690ffde4dcbbbbb743259736a4a2fd9b48f9700f8da6929e35f5e8c68a79a"
    LINUX_AMD_SHA = "7c4e643ad88dbcfa175f8a90add9dd2f40e4b00fe735218869a78ad194961aff"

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
