module snack_chain::snack_chain;

use std::string::String;

////////////////////////////////// MSG. ERROR //////////////////////////////////
#[error]
const EProductNotFound: vector<u8> = b"No se encontro el producto";

#[error]
const ESoldOut: vector<u8> = b"Producto agotado";

#[error]
const EInsufficientFunds: vector<u8> = b"Fondos insuficientes";

////////////////////////////////// STRUCTURES //////////////////////////////////
public struct SnackCard has key, store {
    id: UID,
    owner: String,
    balance: u64
}

public struct VendingMachine has key, store {
    id: UID,
    snacks: vector<Product>,
    balance: u64
}

public struct Product has store {
    code: u64,
    name: String,
    price: u64,
    stock: u64
}

////////////////////////////////// CARD FUNCTIONS //////////////////////////////////
public fun createCard(owner: String, balance: u64, ctx: &mut TxContext) {
    let card = SnackCard {
        id: object::new(ctx),
        owner,
        balance
    };
    transfer::transfer(user, tx_context::sender(ctx));
}

public fun addFounds(amount: u64, card: &mut SnackCard) {
    card.balance = card.balance + amount;
}

////////////////////////////////// MACHINE FUNCTIONS //////////////////////////////////
public fun createMachine(ctx: &mut TxContext) {
    let machine = VendingMachine {
        id: object::new(ctx),
        snacks: vector[],
        balance: 0
    };
    transfer::transfer(user, tx_context::sender(ctx));
}

public fun addProduct(name: String, price: u64, stock: u64, machine: &mut VendingMachine) {
    let product = Product {
        code: vector::length(&mi_vector) + 1,
        name: name,
        price: price,
        stock: stock
    };
    machine.snacks.push_back(product);
}

public fun getProduct(code: u64, machine: &mut VendingMachine): Product {
    assert!(code <= vector::length(&machine.snacks) && code > 0, EProductNotFound);
    return vector::borrow(machine.snacks, code - 1);
}

public fun getProducts(machine: &mut VendingMachine): vector<Product> {
    return machine.snacks;
}

public fun buyProduct(code: u64, card: &mut SnackCard, machine: &mut VendingMachine) {
    assert!(code <= vector::length(&machine.snacks) && code > 0, EProductNotFound);
    
    let product = vector::borrow_mut(&mut machine.snacks, code - 1);

    assert!(product.stock == 0, ESoldOut);
    assert!(card.balance >= product.price, EInsufficientFunds);
    
    product.stock = product.stock - 1;
    card.balance = card.balance - product.price;
}