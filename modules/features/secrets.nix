{ config, inputs, ... }:
let
  name = config.local.user;
in
{
  flake.modules.nixos.secrets = {
    imports = [ inputs.nix-secrets.nixosModules.default ];

    security.nix-secrets = {
      enable = true;
      storage = inputs.secrets + /storage;
      storagePath = "/home/${name}/secrets/storage";
      identityPaths = [
        "/persistent/etc/ssh/ssh_host_ed25519_key"
        "/persistent/home/${name}/secrets/keys.txt"
      ];

      recipientAliases = {
        cookie = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAII2Mw0dTeP3u79mhppyLdZhRQFxuXXcY0wz0jmjJZ7Xa";
        ${name} =
          "age1pq1t36rg3uhwcwaj7yneqcwgccghpd476w288epxgr3szgmk5ytj9xq7gxethqghsp6qgqv8s25l4gvsgnh8ar325wf8gzfexcn0f72dqkyhtjmyshmj4w9pcd89ls4t3fh8qrjx3jlsx3fxq3tf4umyczpehlagfm6nxffw4tt45s46zxzczxw4xmpudx7zaa3qydrvp65vpvtdypq4gy8lvu6s8r4zd9ptf7wvydk8p22h49l8f29r0754sypff99c3nandgweqdf52wpc0tzspemg8rxzj3ewm6uslh4ymkz55zryz9x3mqkcc3gndvme48g5z5rnyc9jwv9rrxqr9r2j0sfqhe2mzzkeayyt7rjcu4eql38z9zrn2pd3ftp9hm4dlvccljcs6hwujjcrj5075yrzghytc56j56ezcfw6hym8p3hgh9393m7eg06tyzevqennv9j6ppshuqsx2cqk33klu6cj7y9mxr6z226zdr7t3kq83rgkev2ffkk8uv32qyyzcfeu5z2q39g8nxmrkx4j8ypmptv5k4kjlpv4e9cv334yduqspjxh2j9r3yh6emmjx95k0374qnqda6y9e5caqk9qh0fh3auy5ml93wq53jynyg44dg2825spvfug5p9d6mn4waq532zz705rqzutkjcng5q2mq2wya7xtglkwexw2u9c9rypk5rcjwxy5rlrgy58enlyrdnj03qqu265fjf73739u2qqr5uxp36sf3v4rpmd9ws83fku6t8cljrcffpx98n6z83eedftrscu83tdazttw90s47k2tqxwy6gc5fn3zjzw9786s06v9tm6nw90efhe070k5qqgcr6kdtztzqzpcch3q7lzqpg573y86w9jfskueu2n5jzw382w7lwuvshcfdtd00s2q4lyu30qch8v25artth9ewkvux3npterzpjpq7qhje4j3q50h6wdjl09vfzprzyzynf2axvvgecex3hzawlzdqw4kv2f29uhawgjhw25clcp6mr7jarhcr352yys4eqn2cjtw4y9p6tar74gkzuk7r777x6v2qp2lersltgzq0zgrfvjvtaqendpn7fn9sjr3jmsgqv7u5sahy3z9e2hqnmemwe2npqnsmcjvkz5qyc38ss4ka8xygp03csy4c8wp5n4pks0c48wm0x55ea8zskqg22vg5rhhzjzaep9z53h9zqyrc37rfgecetgtrtj6rnupqdl49rlwkek25ls2rmw9xwh2zanrxp5az2sy3er8jev9nh34dc86z85aku87r2prak2rz5cpr47rq8sasu2vypg8vctp4rt3pjcn9ew09ewpf2nql5s2ffm0qrnc3g7k3490u4z9u5z39yhprujk6cj54jqqttsprqg440cjejn6acj5skjee58twy7489jfsunsk8t2v6jzh5pdqvyqrtney4jn4t77yvy900zf8gtseuk9ua8cxtmw3nv6a6zazye9f4dx3rp8xg6dyvexs2ycgmexrxn0qpsk792nj4k9mytqx9s5vpw7cw7wq5w3quyj8mjgvc9zjp4dqlarrf7gz25cznv0l3a24gxq28v6sc4ruqkr8ryeqyc75zszjy3d9qgup4r0ywfpdaf8qprctgyruxxc6uz36e2y8z2ju5zd24ezt9mtrmzuw3g0pp7asmd24tp2uxytup9jzwvjhflyftn9ymdl6ypzjh9dr5vw8zx3k9yf3qva3er6sepmrrppd5cjez5g2uf9a2wq38n3ufn00mk3llj2mzvvkqxv7p3tp9q96h6924rsf7kg5xm82vsu4l2g98n3l4tfpglaw66gla07vwhqjcefqhrvam6nat6pjtdgt4dvnl42dmn862qck44atcl3ln8p9uqvjw8ytw8cysh5fknpk3gkhp3h3krcu80clg36j3";
        all = [
          "cookie"
          "${name}"
        ];
      };

      secrets = {
        ${name} = {
          recipients = [ "${name}" ];
          neededForUsers = true;
        };
      };
    };

    preservation.preserveAt."/persistent".users.${name}.directories = [ "secrets" ];
  };
}
