# Ansible
Ansibleの勉強

devconrtainerをリビルドするときは公開鍵の再作成が必要かもしれない。
```bash
ssh-keygen -t ed25519 -f ~/.ssh/ansible_ed25519
```

各nodeにsshで接続
```bash
ssh -i ~/.ssh/ansible_ed25519 -p 2221 ansible@localhost
```