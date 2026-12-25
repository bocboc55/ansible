FROM debian:bookworm-slim

# ここで入れるものはAnsibleを使うための前提条件。実際には手作業で入れることになる。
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

RUN echo "ansible ALL=(ALL) NOPASSWD:ALL" > /etc/sudoers.d/ansible && \
    chmod 0440 /etc/sudoers.d/ansible

# SSH(22番ポート)を使うことの明示
EXPOSE 22

# 公開鍵の追加
COPY --chown=ansible:ansible \
    .ssh/*.pub \
    /home/ansible/.ssh/authorized_keys

# 公開鍵のアクセス鍵をAnsibleユーザーに限定し、パスワードでのログインを禁止
RUN chmod 600 /home/ansible/.ssh/authorized_keys && \
    printf 'PubkeyAuthentication yes\nPasswordAuthentication no\n' \
    > /etc/ssh/sshd_config.d/ansible.conf

CMD ["/usr/sbin/sshd", "-D", "-e"]