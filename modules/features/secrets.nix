{ inputs, ... }:
{
  flake.modules.nixos.secrets = {
    imports = [ inputs.nix-secrets.nixosModules.default ];

    security.nix-secrets = {
      enable = true;
      storage = inputs.secrets + /storage;
      storagePath = "/home/lhu/secrets/storage";
      identityPaths = [
        "/persistent/etc/ssh/ssh_host_ed25519_key"
        "/persistent/home/lhu/secrets/keys.txt"
      ];

      recipientAliases = {
        cookie = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIDTSA3opvhN7u51/ZPhm2hTBxiFyIWivCZRLUOuWNAHF";
        lhu = "age1pq1crr4sjyvyrm95kqrq923fpqmry389ffmdp9zeww5dstc9hzd683vgqzs0yvezxmakfde5d3l8fvmyy0qggpmq93x653y4fg5z6f6t7uj3ssz2a9zwqwcthxd22suj3zr2rvkg986hpacefq6uadg30g4zy3tz5cmkdcj6ascq26q43wy823xcufn4dg5le4amgcnkpf4rjxf5dw4ya2p8e2ztup5t3s9nq0kjxcuqfuwfwcg9gkv8smr8y9n3gr5vzzt9p4vwzgfae46tp4jjw245pzl37ve752tps7ukdkmxssvxq2f83evgcx288dq27ngx7cc77lywkj3lp5p6ufj55akvsg9dzu3jff50nmgj82vfe9kfp0eqlxj5kf090n3hhry5f0p5wfmyc4zh9n7kmxxd2nch6u5ex0yh22m7dqjhhp8aaf5y30kjcaf7xhqf6ytppfr4vup0gtu9wvv7rpv4dsd7xn2cunehvwctnuzvkuse92mfee4600hn4jlqvkcry9rrer5rxetk4au3elxk0w0tqwx6wxxkgqec08jnyk3gzvq9s73f3c4jf7x9j95dvhedr7anxsylxn9y7nqkar5fvz8t3t38rqr9qj246gusl2zzj8uw6yeysz6hhr6jgpj8y05sctup2fzwdurp9wgx6zzslx88pntjx4ywq0fz6eze2qur4dzxq8zswnmrqulu5pndreyd8uu2wmljtvt7q6zghxv6h4zt8pp4yxug0ynx4mzxgzhm69r352j8xz5rvr4k2jhdddygje2kdkejx8zk7pf83ey9zfxlfyf5p7f9dnnjgucrfyh0c9gq84r90dgqffpnfl8w77xuqmal2qcgagp9s2yn2vhlvck2xscrua50ax2xuungshz4y3qp9ylqfzfhuvyszxc9fj9dwuy05n0z6rjg4vyqgh4xq2ju7kvr6mxzgsslmw3tjxt4r22mzlyzv4jlrg8qljj58r823987whh9u3rp5c2pp36c6r8w37edqw4w4cr2l4n0d5twfjyj6t40vdax34e6xc823a65ldth9swuak7rfn5e5yn294kcqkrwwzdavxu0ysfr5ckcg9zejs8dv3ykf7fc7gt06uzt0h4dy58tnr5k70hlpe8829zhzhey07pk4vqwff74pjj25fujndmzm332w3z7fc3w4zphgmuvl34tcnaxendych3lkyjytvq5kdhjlvvym4t5kdz33vpeag657pr9rw4x4rnuz6fu4c4z03upxjqrqqdg7ygr8y5jszx0g6e4els5jftnssg7zafwvq0za96jwdxw3t52hwphv0rley3dt6swthz3upehxfstpdf0sgak7ssgsrn5amdvrdhpgqnvqrt29yg875mr34lepvp8sm6gfnyjzxvu4mu4sjtw2ntzxw4k7u7c5r2j026hhnfvtqctxxn33dlffdpjs3e5jdryc2ylrpa4hqjgn7ymxgc05uk0v6kvwls8wqzf4ygj6hrr4d8fxzg5uqgm4xxnqycn0xzptucwm6wep4jm6ra9mdsr8r6n5hw8regnxngc5far8u5jq0xemmzx2sn7wtm0g297l6k7cmtjjly5k297gxr7j27qypy5d63gnzwcj8nex2l73rdf0e922ftzlxaprq2zshwwen7uk2p7surttr8za4laflvh3a722vg4hy2zthv2wdzj3748uft93fhlk36j864k8fnqejamdcwhvmn8fmk806lrq3vyt8uh3mhjfyq9l4c3005jqkzf2amva63d2qzxqm9jdgdkfkcsxe8frp4smcy6nkvzk02xjk9jxm7ht0x29w40mgwpj60ursvw6tnhpzjeey2k9fykwaeu3rs4f0glqcxyjlzlg043at9972ns7qgzwgunm9rycn7gxjmawsyrns7mldwfu99au58";
        all = [ "cookie" "lhu" ];
      };

      # secrets = {
      #   cookie_lhu = {
      #     recipients = [ "lhu" ];
      #     neededForUsers = true;
      #   };
      # };
    };

    preservation.preserveAt."/persistent".users.lhu.directories = [ "secrets" ];
  };
}
