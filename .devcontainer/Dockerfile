FROM  mcr.microsoft.com/devcontainers/base:2-debian12 as toolchain
# ビルド用のステージ。コンテナの実行時に残しておきたくない不要なツールや一時ファイルなどを作る。
# このステージはビルドが完了したら破棄される。Dockerは一番最後のFROM以降をイメージとして保持する。

RUN apt-get update && \
    apt-get install -y --no-install-recommends \
    python3 \
    python3-venv \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

COPY requirements.txt /tmp/requirements.txt

# ansibleはvenvにインストールすることを前提にしており生の環境に入れるとEP 668で拒否される。aptが壊れることが多発したらしい。
# 公式ではpipxを使っていたが、requirements.txtが使えないのでvenvを作ってパスを通す。
RUN python3 -m venv /opt/venv \
    && /opt/venv/bin/pip install --no-cache-dir -r /tmp/requirements.txt

# ===================================================
# 最終的に作られるイメージ
# コンテナを動かすために必要なものだけ入れる
FROM  mcr.microsoft.com/devcontainers/base:2-debian12

RUN apt-get update && \
    apt-get install -y --no-install-recommends \
    vim \
    curl \
    python3 \
    python3-pip \
    && apt-get clean \
    && rm -rf /var/lib/apt/lists/*

# 日本語化
ENV LANG=ja_JP.UTF-8
ENV LANGUAGE=ja_JP:ja
ENV LC_ALL=ja_JP.UTF-8
ENV TZ=Asia/Tokyo
RUN sed -i -e 's/# ja_JP.UTF-8 UTF-8/ja_JP.UTF-8 UTF-8/' /etc/locale.gen \
    && locale-gen \
    && ln -snf /usr/share/zoneinfo/$TZ /etc/localtime \
    && echo $TZ > /etc/timezone

# ビルドステージで作ったvenvをコピーし、PATHを通すことでactivate不要にする
COPY --from=toolchain /opt/venv /opt/venv
ENV PATH="/opt/venv/bin:$PATH"