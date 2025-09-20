package stack

import (
	"github.com/ethereum-CARFI/CARFI/op-service/apis"
	"github.com/ethereum-CARFI/CARFI/op-service/eth"
)

type ELNode interface {
	Common
	ChainID() eth.ChainID
	EthClient() apis.EthClient
}
