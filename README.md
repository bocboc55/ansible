# Ansible
Ansibleの勉強

## 公開鍵の作成
devconrtainerをリビルドするときは公開鍵の再作成が必要かもしれない。
```bash
ssh-keygen -t ed25519 -f ~/.ssh/ansible_ed25519
```


## 各サーバーにsshで接続
```bash
ssh -i ~/.ssh/ansible_ed25519 -p 2221 ansible@localhost
```

## echoでサーバーの名前を取得
```bash
ansible <グループ名> -i <使用するinventoryの設定ファイル> -m ansible.builtin.shell -a 'echo $HOSTNAME'
```