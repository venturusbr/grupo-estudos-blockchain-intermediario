#!/bin/bash

# Cores para formatação
GREEN='\033[0;32m'
NC='\033[0m' # Sem cor
BLUE='\033[0;34m'
YELLOW='\033[1;33m'

echo -e "${BLUE}=== Consultas JSON-RPC na Rede Hyperledger Besu (IBFT 2.0) ===${NC}"
echo ""

# 1. Consultar o bloco atual no Node 1
echo -e "${YELLOW}1. Consultando o bloco mais recente no Node 1 (Porta 8545):${NC}"
BLOCK_HEX=$(curl -s -X POST --data '{"jsonrpc":"2.0","method":"eth_blockNumber","params":[],"id":1}' \
  -H "Content-Type: application/json" http://localhost:8545 | grep -o '"result":"[^"]*' | grep -o '[^"]*$')

if [ -z "$BLOCK_HEX" ]; then
  echo "Erro: O nó 1 não está respondendo. Certifique-se de que a rede foi iniciada com 'docker compose up -d'."
  exit 1
fi

BLOCK_DEC=$((BLOCK_HEX))
echo -e "${GREEN}Bloco Atual (Hex): $BLOCK_HEX (Decimal: $BLOCK_DEC)${NC}"
echo ""

# 2. Consultar o número de conexões (peers) do Node 1
echo -e "${YELLOW}2. Consultando número de conexões (Peers) do Node 1:${NC}"
PEERS_HEX=$(curl -s -X POST --data '{"jsonrpc":"2.0","method":"net_peerCount","params":[],"id":1}' \
  -H "Content-Type: application/json" http://localhost:8545 | grep -o '"result":"[^"]*' | grep -o '[^"]*$')
PEERS_DEC=$((PEERS_HEX))
echo -e "${GREEN}Peers Conectados: $PEERS_DEC${NC}"
echo ""

# 3. Listar os validadores da rede a partir do bloco atual no Node 1
echo -e "${YELLOW}3. Consultando a lista de validadores do consenso IBFT 2.0 (bloco atual):${NC}"
curl -s -X POST --data "{\"jsonrpc\":\"2.0\",\"method\":\"ibft_getValidatorsByBlockNumber\",\"params\":[\"$BLOCK_HEX\"],\"id\":1}" \
  -H "Content-Type: application/json" http://localhost:8545 | jq . || \
curl -s -X POST --data "{\"jsonrpc\":\"2.0\",\"method\":\"ibft_getValidatorsByBlockNumber\",\"params\":[\"$BLOCK_HEX\"],\"id\":1}" \
  -H "Content-Type: application/json" http://localhost:8545
echo ""
echo ""

# 4. Mostrar os signatários que aprovaram o bloco mais recente
echo -e "${YELLOW}4. Consultando quem assinou o bloco mais recente:${NC}"
curl -s -X POST --data "{\"jsonrpc\":\"2.0\",\"method\":\"ibft_getSignerMetrics\",\"params\":[\"0x1\",\"$BLOCK_HEX\"],\"id\":1}" \
  -H "Content-Type: application/json" http://localhost:8545 | jq . || \
curl -s -X POST --data "{\"jsonrpc\":\"2.0\",\"method\":\"ibft_getSignerMetrics\",\"params\":[\"0x1\",\"$BLOCK_HEX\"],\"id\":1}" \
  -H "Content-Type: application/json" http://localhost:8545
echo ""
echo ""

# 5. Fazer a mesma consulta no Node 2 para mostrar sincronização
echo -e "${YELLOW}5. Consultando o bloco mais recente no Node 2 (Porta 8546) para mostrar consistência imediata:${NC}"
NODE2_HEX=$(curl -s -X POST --data '{"jsonrpc":"2.0","method":"eth_blockNumber","params":[],"id":1}' \
  -H "Content-Type: application/json" http://localhost:8546 | grep -o '"result":"[^"]*' | grep -o '[^"]*$')
NODE2_DEC=$((NODE2_HEX))
echo -e "${GREEN}Bloco Atual no Node 2: $NODE2_DEC${NC}"
echo ""
