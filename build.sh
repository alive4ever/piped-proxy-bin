set -e
useradd -m builder
passwd -d builder
tar -cf - ./piped-proxy | su - builder -c "tar -C /home/builder -xf -"
su - builder -c "PATH=$PATH && rustup default stable && cargo --version && rustc --version && cd ./piped-proxy && cargo build --release && cd -"
mkdir -p ./out
tar -C /home/builder/piped-proxy/target/release -cf - piped-proxy | gzip -n > ./out/piped-proxy-$(uname -m).tar.gz
