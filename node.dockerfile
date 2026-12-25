FROM debian:bookworm-slim

RUN apt-get update && \
    apt-get install -y --no-install-recommends \
        # AnsibleはSSHで管理対象のノードを操作する
        openssh-server \
        # Ansibleのpythonモジュールの実行
        python3 \
        # 権限昇格
        sudo \
    && rm -rf /var/lib/apt/lists/*

# SSH接続用のansibleユーザーの追加
RUN useradd -m -s /bin/bash ansible && \
    mkdir -p /home/ansible/.ssh /run/sshd && \
    chown -R ansible:ansible /home/ansible/.ssh && \
    chmod 700 /home/ansible/.ssh

EXPOSE 22


CMD ["/usr/sbin/sshd", "-D", "-e"]