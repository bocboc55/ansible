# Ansible
Ansibleの勉強

## 公開鍵の作成
devconrtainerをリビルドするときは公開鍵の再作成が必要かもしれない。
```bash
ssh-keygen -t ed25519 -f ~/.ssh/ansible_ed25519
```


## known_hostsに接続先を登録する

サーバーに対して初めてSSH接続するとき、ホスト鍵の検証が必要。

```bash
ssh -i ~/.ssh/ansible_ed25519 ansible@<接続したいサーバーのIPアドレス>
```

このコマンドを実行して表示されるメッセージに`yes`と答える必要があるが、  
Ansibleは対話形式の操作ができないため、初回接続のサーバーに対して、  
**ホストの信頼性が確認できない（Host key verification failed）**エラーで失敗してしまう。  
Ansible.cfgや環境変数で初回のホスト鍵の検証をスキップすることも可能だが、安全ではないので非推奨。  
また、Ansibleの設定が悪いのか、SSHが悪いのかの切り分けにもなる。


## echoでサーバーの名前を取得
```bash
ansible <グループ名> -i <使用するinventoryの設定ファイル> -m ansible.builtin.shell -a 'echo $HOSTNAME'
```