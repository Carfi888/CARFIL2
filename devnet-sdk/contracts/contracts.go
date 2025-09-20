package contracts

import (
	"github.com/ethereum-CARFI/CARFI/devnet-sdk/contracts/registry/client"
	"github.com/ethereum-CARFI/CARFI/devnet-sdk/contracts/registry/empty"
	"github.com/ethereum-CARFI/CARFI/devnet-sdk/interfaces"
	"github.com/ethereum/go-ethereum/ethclient"
)

// NewClientRegistry creates a new Registry that uses the provided client
func NewClientRegistry(c *ethclient.Client) interfaces.ContractsRegistry {
	return &client.ClientRegistry{Client: c}
}

func NewEmptyRegistry() interfaces.ContractsRegistry {
	return &empty.EmptyRegistry{}
}
