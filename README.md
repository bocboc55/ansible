# Ansible
Ansibleの勉強

## 公開鍵の作成
```bash
ssh-keygen -t ed25519 -f ~/.ssh/ansible_ed25519
```

## 秘密鍵はvolumeで保存
```bash
sudo chown -R vscode:vscode ~/.ssh
chmod 700 ~/.ssh
cp <秘密鍵の保存先> ~/.ssh/ansible_ed25519
chmod 600 ~/.ssh/ansible_ed25519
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

## playbook.yamlの実行

```bash
ansible-playbook -i inventory.yaml playbook/playbook.yaml
```

## 冪等性

Ansibleはplaybookに定義されているタスクが既にサーバーで実現されている場合は何も変更しない（冪等性がある）。
以下のタスクが定義されているplaybookを2回実行すると、2回目はディレクトリの作成が行われていないことが分かる。

1. ディレクトリを作成する
2. uptaimeコマンドの結果を取得する
3. 結果ファイルを書き込む

1回目
```bash
ansible-playbook -i inventory.yaml playbook/playbook.yaml
/opt/venv/lib/python3.11/site-packages/ansible/_internal/_ssh/_ssh_agent.py:18: CryptographyDeprecationWarning: DSA is deprecated and support will be removed in a future release. Use a more modern signature algorithm.
  from cryptography.hazmat.primitives.asymmetric.dsa import (

PLAY [標準出力をファイルに保存するプレイブック] **************************************************************************************

TASK [Gathering Facts] ***************************************************************************************************************
ok: [node3]
ok: [node1]
ok: [node2]

TASK [ディレクトリを作成する] ********************************************************************************************************
changed: [node2]
changed: [node1]
changed: [node3]

TASK [uptimeコマンドの結果を取得する] ************************************************************************************************
changed: [node2]
changed: [node1]
changed: [node3]

TASK [結果をファイルに書き込む] ******************************************************************************************************
changed: [node1]
changed: [node2]
changed: [node3]

PLAY RECAP ***************************************************************************************************************************
node1                      : ok=4    changed=3    unreachable=0    failed=0    skipped=0    rescued=0    ignored=0   
node2                      : ok=4    changed=3    unreachable=0    failed=0    skipped=0    rescued=0    ignored=0   
node3                      : ok=4    changed=3    unreachable=0    failed=0    skipped=0    rescued=0    ignored=0   

```

2回目
```bash
ansible-playbook -i inventory.yaml playbook/playbook.yaml
/opt/venv/lib/python3.11/site-packages/ansible/_internal/_ssh/_ssh_agent.py:18: CryptographyDeprecationWarning: DSA is deprecated and support will be removed in a future release. Use a more modern signature algorithm.
  from cryptography.hazmat.primitives.asymmetric.dsa import (

PLAY [標準出力をファイルに保存するプレイブック] **************************************************************************************

TASK [Gathering Facts] ***************************************************************************************************************
ok: [node3]
ok: [node2]
ok: [node1]

TASK [ディレクトリを作成する] ********************************************************************************************************
ok: [node2]
ok: [node1]
ok: [node3]

TASK [uptimeコマンドの結果を取得する] ************************************************************************************************
changed: [node2]
changed: [node3]
changed: [node1]

TASK [結果をファイルに書き込む] ******************************************************************************************************
changed: [node3]
changed: [node1]
changed: [node2]

PLAY RECAP ***************************************************************************************************************************
node1                      : ok=4    changed=2    unreachable=0    failed=0    skipped=0    rescued=0    ignored=0   
node2                      : ok=4    changed=2    unreachable=0    failed=0    skipped=0    rescued=0    ignored=0   
node3                      : ok=4    changed=2    unreachable=0    failed=0    skipped=0    rescued=0    ignored=0   

```