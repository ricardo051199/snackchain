# Snack Chain
Snack Chain es una maquina exppendedora desarrollada sobre la blockchain de Sui, diseñada para gestionar automáticamente su inventario, actualizando el stock en tiempo real y ejecutando acciones como dispensar productos o distribuir ganancias sin necesidad de intermediarios.

## Crear tarjeta
Para crear una tarjeta para usarlo con la maquina es necesario realizar una llamada al metódo `createCard`:
```bash
sui client call \
  --package $PACKAGE_ID \
  --module snack_chain \
  --function createCard \
  --args "owner name" \
```

## Agregar fondos a la tarjeta
Para agregar fondos a la tarjeta es necesario realizar una llamada al metódo `addFounds`:
```bash
sui client call \
  --package $PACKAGE_ID \
  --module snack_chain \
  --function addFounds \
  --args amount $CARD_ID \
```

## Registrar una nueva maquina
Para registrar una nueva maquina es necesario realizar una llamada al metódo `createMachine`:
```bash
sui client call \
  --package $PACKAGE_ID \
  --module snack_chain \
  --function createMachine \
```

## Agregar producto a la maquina
Para agregar un producto a la maquina es necesario realizar una llamada al metódo `addProduct`:
```bash
sui client call \
  --package $PACKAGE_ID \
  --module snack_chain \
  --function addProduct \
  --args "product name" price stock $MACHINE_ID
```

## Obtener producto de la maquina
Para obtener la informacion de un producto de la maquina es necesario realizar una llamada al metódo `getProduct`:
```bash
sui client call \
  --package $PACKAGE_ID \
  --module snack_chain \
  --function getProduct \
  --args codeProduct $MACHINE_ID
```

## Obtener productos de la maquina
Para obtener la informacion de los productos de la maquina es necesario realizar una llamada al metódo `getProducts`:
```bash
sui client call \
  --package $PACKAGE_ID \
  --module snack_chain \
  --function getProducts \
  --args $MACHINE_ID
```

## Comprar producto
Para comprar un producto de la maquina es necesario realizar una llamada al metódo `buyProduct`:
```bash
sui client call \
  --package $PACKAGE_ID \
  --module snack_chain \
  --function buyProduct \
  --args codeProduct $CARD_ID $MACHINE_ID
```