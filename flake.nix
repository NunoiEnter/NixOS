# /etc/nixos/flake.nix
{
  description = "My NixOS Flake Configuration";

  # 1. กำหนด Inputs (Dependencies)
  inputs = {
    # ระบุเวอร์ชันของ nixpkgs ที่จะใช้กับทั้งระบบ
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
  };

  # 2. กำหนด Outputs
  outputs = { self, nixpkgs }: {
    # กำหนดคอนฟิกของ NixOS
    # 'nixos' คือชื่อคอนฟิกของเรา (จะตั้งเป็นชื่ออื่นก็ได้ เช่น tên máy)
    nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
      system = "x86_64-linux"; # หรือ "aarch64-linux" ขึ้นอยู่กับสถาปัตยกรรมของคุณ
      specialArgs = { }; # สำหรับส่งค่าพิเศษเข้าไปใน modules
      modules = [
        # บอกให้ import คอนฟิกเดิมของเราที่อยู่ในไฟล์ configuration.nix
        ./configuration.nix
      ];
    };
  };
}
