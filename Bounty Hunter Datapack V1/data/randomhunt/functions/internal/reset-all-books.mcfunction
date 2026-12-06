tag @a[nbt={Inventory:[{tag:{customid:"EVENT_BOOK"}}]}] add GIVEBOOK
clear @a[tag=GIVEBOOK] written_book{customid:"EVENT_BOOK"}
execute as @e[tag=GIVEBOOK] run function randomhunt:a/give-command-book
tag @a remove GIVEBOOK