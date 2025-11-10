import { MeshWallet, BlockfrostProvider, MeshTxBuilder } from "@meshsdk/core"
const blockchainProvider = new BlockfrostProvider(process.env.BLOCKFROST_API_KEY || "");

import dotenv from "dotenv"
dotenv.config()

const seed = [
  'obvious',  'peace',    'spoon',
  'consider', 'biology',  'canoe',
  'idle',     'aerobic',  'course',
  'furnace',  'convince', 'float',
  'lady',     'solve',    'gravity',
  'uniform',  'spirit',   'flame',
  'dinner',   'chef',     'invite',
  'section',  'huge',     'seed'
];

if (!seed) throw "Te olvidastesde colocar una seed!"

// console.log(MeshWallet.brew())

const wallet = new MeshWallet({
    networkId: 0,
    fetcher: blockchainProvider,
    submitter: blockchainProvider,
    key: {
        type: 'mnemonic',
        words: seed
  },
});




use cardano.Transation

pub type VestingDatum {
    beneficiario: VerificationKeyHash,
    deadline: Int,
}

validator placeholder {
        spen(
            datum: Option<VestingDatum>,
            _redeemer: Data,
            _utxo: OutputReference,
            self: Transation,
        ) {

            expect Some(VestingDatum {beneficiario, deadline}) = datum
            let is_signed = list.has(self.extra_signatories, beneficiario)
            let is_after_deadline =
            when self.validity_range.lower_bound.blund_type is {
                Finite(tiempo_minimo) -> deadline
                _ -> fail

            }
            is_signed? && is_after_deadline?
        }



}

async function transfer() {
    const WalletAddres = await wallet.getChangeAddress();
    console.log("WalletAdd = ", WalletAddres)

    const utxos = await wallet.getUtxos();
    console.log("Utxos =", utxos)

    const txBuilder = new MeshTxBuilder({
        fetcher:  BlockfrostProvider,
        verbose: false
    })

    const unsignedTX = await txBuilder
    .txOut(
        'addr_test1qqqke47zrlev5a22ma6kjr0el0raephd4209hczznth9k0xuw9xcfwzqj3mhe4znfsny5x3ak5gv6p7gjgrjewqdh2fsef7fpr',
        [{unit:'lovalace', quantity:'3000'}]

    )
    .changeAddress(WalletAddres)
    .selectUtxosFrom(utxos)
    .complete();

    const signedTX = await wallet.signTx(unsignedTX)
    const TxHash = await wallet.submitTx(signedTX)
    console.log("TXHash =", TxHash)

}

transfer();
