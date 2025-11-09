module guestbook::guestbook;

use std::string::String;

public struct Message has store {
    author: address,
    content: String,
}

public struct Guestbook has key {
    id: UID,
    no_of_message: u64,
    messages: vector<Message>,
}

fun init(ctx: &mut TxContext) {
    let guestbook = Guestbook {
        id: object::new(ctx),
        no_of_message: 0,
        messages: vector::empty<Message>(),
    };

    sui::transfer::share_object(guestbook);
}

public fun add_message(guestbook: &mut Guestbook, message: Message) {
    guestbook.no_of_message = guestbook.no_of_message + 1;
    guestbook.messages.push_back(message);
}

public fun create_message(content: String, ctx: &mut TxContext): Message {
    Message {
        content,
        author: ctx.sender(),
    }
}




sui client ptb --gas-budget 2000000 --move-call 0x8cd15a3aed2b5b9ad752e79f177e90ed5d27287d9dc4e63c88a20441d14968a4::guestbook::create_message "'Hello! I am Andrei Boscu!'" --assign "msg" --move-call 0x8cd15a3aed2b5b9ad752e79f177e90ed5d27287d9dc4e63c88a20441d14968a4::guestbook::add_message "@0x588dbef2d7181dc1ba42f17c2dcad4ad94e5a0f5b0d999876ccadfca10f6bac5" "msg"