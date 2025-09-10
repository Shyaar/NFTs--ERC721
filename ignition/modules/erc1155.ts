import { buildModule } from "@nomicfoundation/hardhat-ignition/modules";

export default buildModule("ERC1155module", (m) => {
  const ERC1155 = m.contract("NFTMarketDapp");


  return { ERC1155 };
});
