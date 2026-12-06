class Slidesk < Formula
    desc "Speaker companion"
    homepage "https://github.com/gouz/homebrew-tools"

    version "2.25.2"
    BASE_URL = "https://github.com/slidesk/slidesk/releases/download/#{version}"

    MAC_ARM_SHA = "9b0f695243a56bd924ce16b48b81085ace7908b2cd4c1ecc625011ed36855bbc"
    MAC_AMD_SHA = "926266b9c5240a8232522b03531c66121b5ad912d14a03a058df83b1ff35b42b"
    LINUX_ARM_SHA = "99429692bf2b8e434cbefc81cb451d6bd999c0e41c58c78d660225d45f6ce135"
    LINUX_AMD_SHA = "6e1f2e99cdf100af60ffedfc5f8adfb320b52d0df26afd1dc8ef72554bef919d"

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
