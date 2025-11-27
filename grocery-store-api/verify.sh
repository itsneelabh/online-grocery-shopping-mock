#!/bin/bash

BASE_URL="http://localhost:8081"

echo "Checking Status..."
curl -s "$BASE_URL/status" | grep "UP" && echo "Status OK" || echo "Status FAILED"

echo "Listing Products..."
curl -s "$BASE_URL/products?results=1" | grep "id" && echo "List Products OK" || echo "List Products FAILED"

echo "Creating Cart..."
CART_RESP=$(curl -s -X POST "$BASE_URL/carts")
echo $CART_RESP
CART_ID=$(echo $CART_RESP | grep -o '"cartId":"[^"]*"' | cut -d'"' -f4)
echo "Cart ID: $CART_ID"

if [ -z "$CART_ID" ]; then
    echo "Create Cart FAILED"
    exit 1
fi

echo "Adding Item to Cart..."
ITEM_RESP=$(curl -s -X POST -d '{"productId": 4643, "quantity": 1}' "$BASE_URL/carts/$CART_ID/items")
echo $ITEM_RESP
ITEM_ID=$(echo $ITEM_RESP | grep -o '"itemId":[0-9]*' | cut -d':' -f2)
echo "Item ID: $ITEM_ID"

if [ -z "$ITEM_ID" ]; then
    echo "Add Item FAILED"
    # Don't exit, try to continue
fi

echo "Getting Cart..."
curl -s "$BASE_URL/carts/$CART_ID" | grep "$CART_ID" && echo "Get Cart OK" || echo "Get Cart FAILED"

echo "Creating Order..."
ORDER_RESP=$(curl -s -X POST -d "{\"cartId\": \"$CART_ID\", \"customerName\": \"John Doe\"}" "$BASE_URL/orders")
echo $ORDER_RESP
ORDER_ID=$(echo $ORDER_RESP | grep -o '"orderId":"[^"]*"' | cut -d'"' -f4)
echo "Order ID: $ORDER_ID"

if [ -z "$ORDER_ID" ]; then
    echo "Create Order FAILED"
else
    echo "Getting Order..."
    curl -s "$BASE_URL/orders/$ORDER_ID" | grep "John Doe" && echo "Get Order OK" || echo "Get Order FAILED"
fi
