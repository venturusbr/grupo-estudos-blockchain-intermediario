#!/bin/bash
set -e

# Caminho absoluto da pasta da prática
DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$DIR"

echo "=== Iniciando Configuração da Rede Hyperledger Besu IBFT 2.0 ==="

# 1. Limpeza de configurações anteriores
echo "Limpando dados e configurações antigas..."
rm -rf config data networkFiles docker-compose.yml

# 2. Criação das pastas de destino
echo "Criando novas pastas..."
mkdir -p config data/node-1 data/node-2 data/node-3 data/node-4

# 3. Geração da Genesis e Chaves usando o Besu Operator via Docker
echo "Executando Besu Operator para gerar chaves e genesis.json..."
docker run --rm -u $(id -u):$(id -g) -v "$DIR":/opt/besu/data hyperledger/besu:latest \
  operator generate-blockchain-config \
  --config-file=/opt/besu/data/ibftConfigFile.json \
  --to=/opt/besu/data/networkFiles \
  --private-key-file-name=key

# 4. Copiar genesis.json gerado para a pasta config
echo "Copiando genesis.json..."
cp networkFiles/genesis.json config/genesis.json

# 5. Distribuir as chaves privadas geradas para os respectivos nós
echo "Distribuindo chaves dos validadores..."
keys_dirs=(networkFiles/keys/0x*)
for i in {0..3}; do
  node_num=$((i+1))
  node_dir="data/node-$node_num"
  key_dir="${keys_dirs[$i]}"
  
  # Copia chaves
  cp "$key_dir/key" "$node_dir/key"
  cp "$key_dir/key.pub" "$node_dir/key.pub"
  
  # Extrai endereço do validador (nome da pasta é o endereço)
  val_address=$(basename "$key_dir")
  echo "Node $node_num Validador: $val_address"
done

# 6. Criar o arquivo static-nodes.json dinamicamente com os enodes dos 4 nós
echo "Gerando static-nodes.json para auto-descoberta dos nós..."
static_nodes="["
for i in {0..3}; do
  node_num=$((i+1))
  pubkey=$(cat "data/node-$node_num/key.pub" | sed 's/0x//')
  enode="\"enode://$pubkey@172.20.0.1$node_num:30303\""
  if [ $i -lt 3 ]; then
    static_nodes="$static_nodes$enode,"
  else
    static_nodes="$static_nodes$enode"
  fi
done
static_nodes="$static_nodes]"

# Grava static-nodes.json no data-path de cada nó
for i in {1..4}; do
  echo "$static_nodes" > "data/node-$i/static-nodes.json"
done

# 7. Criar o arquivo docker-compose.yml
echo "Criando docker-compose.yml..."
cat <<EOF > docker-compose.yml
services:
  node-1:
    image: hyperledger/besu:latest
    container_name: node-1
    hostname: node-1
    user: "\${UID:-1000}:\${GID:-1000}"
    volumes:
      - ./config/genesis.json:/opt/besu/genesis.json:ro
      - ./data/node-1:/opt/besu/data
    command:
      - --genesis-file=/opt/besu/genesis.json
      - --data-path=/opt/besu/data
      - --node-private-key-file=/opt/besu/data/key
      - --p2p-host=172.20.0.11
      - --p2p-port=30303
      - --rpc-http-enabled=true
      - --rpc-http-api=ETH,NET,IBFT,WEB3
      - --rpc-http-host=0.0.0.0
      - --rpc-http-port=8545
      - --rpc-http-cors-origins=*
      - --host-allowlist=*
    ports:
      - "8545:8545"
    networks:
      besu-net:
        ipv4_address: 172.20.0.11

  node-2:
    image: hyperledger/besu:latest
    container_name: node-2
    hostname: node-2
    user: "\${UID:-1000}:\${GID:-1000}"
    volumes:
      - ./config/genesis.json:/opt/besu/genesis.json:ro
      - ./data/node-2:/opt/besu/data
    command:
      - --genesis-file=/opt/besu/genesis.json
      - --data-path=/opt/besu/data
      - --node-private-key-file=/opt/besu/data/key
      - --p2p-host=172.20.0.12
      - --p2p-port=30303
      - --rpc-http-enabled=true
      - --rpc-http-api=ETH,NET,IBFT,WEB3
      - --rpc-http-host=0.0.0.0
      - --rpc-http-port=8545
      - --rpc-http-cors-origins=*
      - --host-allowlist=*
    ports:
      - "8546:8545"
    networks:
      besu-net:
        ipv4_address: 172.20.0.12

  node-3:
    image: hyperledger/besu:latest
    container_name: node-3
    hostname: node-3
    user: "\${UID:-1000}:\${GID:-1000}"
    volumes:
      - ./config/genesis.json:/opt/besu/genesis.json:ro
      - ./data/node-3:/opt/besu/data
    command:
      - --genesis-file=/opt/besu/genesis.json
      - --data-path=/opt/besu/data
      - --node-private-key-file=/opt/besu/data/key
      - --p2p-host=172.20.0.13
      - --p2p-port=30303
      - --rpc-http-enabled=true
      - --rpc-http-api=ETH,NET,IBFT,WEB3
      - --rpc-http-host=0.0.0.0
      - --rpc-http-port=8545
      - --rpc-http-cors-origins=*
      - --host-allowlist=*
    ports:
      - "8547:8545"
    networks:
      besu-net:
        ipv4_address: 172.20.0.13

  node-4:
    image: hyperledger/besu:latest
    container_name: node-4
    hostname: node-4
    user: "\${UID:-1000}:\${GID:-1000}"
    volumes:
      - ./config/genesis.json:/opt/besu/genesis.json:ro
      - ./data/node-4:/opt/besu/data
    command:
      - --genesis-file=/opt/besu/genesis.json
      - --data-path=/opt/besu/data
      - --node-private-key-file=/opt/besu/data/key
      - --p2p-host=172.20.0.14
      - --p2p-port=30303
      - --rpc-http-enabled=true
      - --rpc-http-api=ETH,NET,IBFT,WEB3
      - --rpc-http-host=0.0.0.0
      - --rpc-http-port=8545
      - --rpc-http-cors-origins=*
      - --host-allowlist=*
    ports:
      - "8548:8545"
    networks:
      besu-net:
        ipv4_address: 172.20.0.14

networks:
  besu-net:
    driver: bridge
    ipam:
      config:
        - subnet: 172.20.0.0/16
EOF

# Limpar pasta temporária de chaves
rm -rf networkFiles

echo "=== Configuração Concluída com Sucesso! ==="
echo "Para rodar a rede:"
echo "  1. Exporte a variável UID e GID no seu terminal para evitar problemas de permissões com volumes:"
echo "     export UID=\$(id -u) && export GID=\$(id -g)"
echo "  2. Inicie a rede: docker compose up -d"
echo "  3. Verifique os logs: docker compose logs -f"
echo "  4. Pare a rede: docker compose down"
