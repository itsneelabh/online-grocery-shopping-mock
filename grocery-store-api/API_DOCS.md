# Grocery Store API Documentation

**Version**: 1.0.0  
**Base URL**: `http://localhost:8081`

## Table of Contents

- [Overview](#overview)
- [Authentication](#authentication)
- [Endpoints](#endpoints)
  - [Status](#status)
  - [Products](#products)
  - [Carts](#carts)
  - [Orders](#orders)
- [Error Responses](#error-responses)
- [Examples](#examples)

## Overview

The Grocery Store API is a RESTful service that simulates an online grocery store backend. It provides capabilities for browsing products, managing shopping carts, and creating orders.

All responses are in JSON format. The API uses standard HTTP response codes to indicate success or failure.

## Authentication

This API does not require authentication. It's designed for testing and development purposes.

## Endpoints

### Status

#### Check API Status

**Endpoint**: `GET /status`

**Description**: Returns the operational status of the API.

**Response**: `200 OK`

```json
{
  "status": "UP"
}
```

**Example**:
```bash
curl http://localhost:8081/status
```

---

### Products

#### List Products

**Endpoint**: `GET /products`

**Description**: Retrieves a list of available grocery products. Supports filtering by category and limiting results.

**Query Parameters**:

| Parameter | Type | Required | Description |
|-----------|------|----------|-------------|
| `category` | string | No | Filter products by category (`coffee`, `fresh-produce`, `meat-seafood`, `candy`, `dairy`) |
| `results` | integer | No | Limit the number of results (max 20) |

**Response**: `200 OK`

```json
[
  {
    "id": 4643,
    "category": "coffee",
    "name": "Starbucks Coffee Variety Pack, 100% Arabica",
    "manufacturer": "Generic Brand",
    "price": 40.91,
    "current-stock": 14,
    "inStock": true
  },
  {
    "id": 4644,
    "category": "fresh-produce",
    "name": "Organic Bananas",
    "manufacturer": "Generic Brand",
    "price": 2.99,
    "current-stock": 50,
    "inStock": true
  }
]
```

**Response Fields**:

| Field | Type | Description |
|-------|------|-------------|
| `id` | integer | Unique product identifier |
| `category` | string | Product category |
| `name` | string | Product name |
| `manufacturer` | string | Product manufacturer |
| `price` | number | Product price |
| `current-stock` | integer | Current stock quantity |
| `inStock` | boolean | Whether the product is available |

**Examples**:

```bash
# Get all products
curl http://localhost:8081/products

# Get products in coffee category
curl http://localhost:8081/products?category=coffee

# Get limited results
curl http://localhost:8081/products?results=5

# Combine filters
curl http://localhost:8081/products?category=fresh-produce&results=3
```

---

#### Get Product Details

**Endpoint**: `GET /products/{productId}`

**Description**: Retrieves detailed information about a specific product.

**Path Parameters**:

| Parameter | Type | Required | Description |
|-----------|------|----------|-------------|
| `productId` | integer | Yes | The unique product ID |

**Response**: `200 OK`

```json
{
  "id": 4643,
  "category": "coffee",
  "name": "Starbucks Coffee Variety Pack, 100% Arabica",
  "manufacturer": "Starbucks",
  "price": 40.91,
  "current-stock": 14,
  "inStock": true
}
```

**Error Responses**:
- `400 Bad Request`: Invalid product ID format
- `404 Not Found`: Product not found

**Example**:

```bash
curl http://localhost:8081/products/4643
```

---

### Carts

#### Create Cart

**Endpoint**: `POST /carts`

**Description**: Creates a new shopping cart.

**Request Body**: None required

**Response**: `201 Created`

```json
{
  "created": true,
  "cartId": "b016ab37-6669-4173-81a6-ce333970340d"
}
```

**Response Fields**:

| Field | Type | Description |
|-------|------|-------------|
| `created` | boolean | Whether the cart was successfully created |
| `cartId` | string | Unique cart identifier (UUID format) |

**Example**:

```bash
curl -X POST http://localhost:8081/carts
```

---

#### Get Cart

**Endpoint**: `GET /carts/{cartId}`

**Description**: Retrieves the contents of a shopping cart.

**Path Parameters**:

| Parameter | Type | Required | Description |
|-----------|------|----------|-------------|
| `cartId` | string | Yes | The unique cart ID |

**Response**: `200 OK`

```json
{
  "cartId": "b016ab37-6669-4173-81a6-ce333970340d",
  "items": [
    {
      "id": 66546,
      "productId": 4643,
      "quantity": 1
    }
  ],
  "created": "2025-11-27T04:44:53.651032218Z"
}
```

**Response Fields**:

| Field | Type | Description |
|-------|------|-------------|
| `cartId` | string | Cart identifier |
| `items` | array | Array of cart items |
| `items[].id` | integer | Unique item identifier |
| `items[].productId` | integer | Product ID |
| `items[].quantity` | integer | Item quantity |
| `created` | string | ISO 8601 timestamp of cart creation |

**Error Responses**:
- `404 Not Found`: Cart not found

**Example**:

```bash
curl http://localhost:8081/carts/b016ab37-6669-4173-81a6-ce333970340d
```

---

#### Add Item to Cart

**Endpoint**: `POST /carts/{cartId}/items`

**Description**: Adds a product to a shopping cart.

**Path Parameters**:

| Parameter | Type | Required | Description |
|-----------|------|----------|-------------|
| `cartId` | string | Yes | The unique cart ID |

**Request Body**:

```json
{
  "productId": 4643,
  "quantity": 2
}
```

**Request Fields**:

| Field | Type | Required | Description |
|-------|------|----------|-------------|
| `productId` | integer | Yes | Product ID to add |
| `quantity` | integer | Yes | Quantity to add (must be > 0) |

**Response**: `201 Created`

```json
{
  "created": true,
  "itemId": 66546
}
```

**Response Fields**:

| Field | Type | Description |
|-------|------|-------------|
| `created` | boolean | Whether the item was successfully added |
| `itemId` | integer | Unique item identifier |

**Error Responses**:
- `400 Bad Request`: Invalid request body or product ID
- `404 Not Found`: Cart not found

**Example**:

```bash
curl -X POST http://localhost:8081/carts/b016ab37-6669-4173-81a6-ce333970340d/items \
  -H "Content-Type: application/json" \
  -d '{"productId": 4643, "quantity": 2}'
```

---

#### Update Item in Cart

**Endpoint**: `PATCH /carts/{cartId}/items/{itemId}`

**Description**: Updates the quantity of an item in a shopping cart.

**Path Parameters**:

| Parameter | Type | Required | Description |
|-----------|------|----------|-------------|
| `cartId` | string | Yes | The unique cart ID |
| `itemId` | integer | Yes | The unique item ID |

**Request Body**:

```json
{
  "quantity": 5
}
```

**Request Fields**:

| Field | Type | Required | Description |
|-------|------|----------|-------------|
| `quantity` | integer | Yes | New quantity (must be > 0) |

**Response**: `204 No Content`

**Error Responses**:
- `400 Bad Request`: Invalid request body or item ID
- `404 Not Found`: Cart or item not found

**Example**:

```bash
curl -X PATCH http://localhost:8081/carts/b016ab37-6669-4173-81a6-ce333970340d/items/66546 \
  -H "Content-Type: application/json" \
  -d '{"quantity": 5}'
```

---

#### Delete Item from Cart

**Endpoint**: `DELETE /carts/{cartId}/items/{itemId}`

**Description**: Removes an item from a shopping cart.

**Path Parameters**:

| Parameter | Type | Required | Description |
|-----------|------|----------|-------------|
| `cartId` | string | Yes | The unique cart ID |
| `itemId` | integer | Yes | The unique item ID |

**Response**: `204 No Content`

**Error Responses**:
- `400 Bad Request`: Invalid item ID format
- `404 Not Found`: Cart or item not found

**Example**:

```bash
curl -X DELETE http://localhost:8081/carts/b016ab37-6669-4173-81a6-ce333970340d/items/66546
```

---

### Orders

#### Create Order

**Endpoint**: `POST /orders`

**Description**: Creates an order from a shopping cart.

**Request Body**:

```json
{
  "cartId": "b016ab37-6669-4173-81a6-ce333970340d",
  "customerName": "John Doe"
}
```

**Request Fields**:

| Field | Type | Required | Description |
|-------|------|----------|-------------|
| `cartId` | string | Yes | Cart ID to create order from |
| `customerName` | string | Yes | Customer name |

**Response**: `201 Created`

```json
{
  "created": true,
  "orderId": "order_b8dc09cf"
}
```

**Response Fields**:

| Field | Type | Description |
|-------|------|-------------|
| `created` | boolean | Whether the order was successfully created |
| `orderId` | string | Unique order identifier |

**Error Responses**:
- `400 Bad Request`: Missing required fields
- `404 Not Found`: Cart not found

**Example**:

```bash
curl -X POST http://localhost:8081/orders \
  -H "Content-Type: application/json" \
  -d '{"cartId": "b016ab37-6669-4173-81a6-ce333970340d", "customerName": "John Doe"}'
```

---

#### Get Order

**Endpoint**: `GET /orders/{orderId}`

**Description**: Retrieves details of a specific order.

**Path Parameters**:

| Parameter | Type | Required | Description |
|-----------|------|----------|-------------|
| `orderId` | string | Yes | The unique order ID |

**Response**: `200 OK`

```json
{
  "id": "order_b8dc09cf",
  "items": [
    {
      "id": 66546,
      "productId": 4643,
      "quantity": 1
    }
  ],
  "customerName": "John Doe",
  "total": 17.27,
  "processedAt": "2025-11-27T04:44:53.70278351Z"
}
```

**Response Fields**:

| Field | Type | Description |
|-------|------|-------------|
| `id` | string | Order identifier |
| `items` | array | Array of order items |
| `items[].id` | integer | Item identifier |
| `items[].productId` | integer | Product ID |
| `items[].quantity` | integer | Item quantity |
| `customerName` | string | Customer name |
| `total` | number | Order total amount |
| `processedAt` | string | ISO 8601 timestamp of order processing |

**Error Responses**:
- `404 Not Found`: Order not found

**Example**:

```bash
curl http://localhost:8081/orders/order_b8dc09cf
```

---

## Error Responses

The API uses standard HTTP status codes:

| Status Code | Description |
|-------------|-------------|
| `200` | Success |
| `201` | Created |
| `204` | No Content (successful deletion/update) |
| `400` | Bad Request (invalid parameters or body) |
| `404` | Not Found (resource doesn't exist) |
| `500` | Internal Server Error |

Error responses include a plain text error message in the response body.

---

## Examples

### Complete Workflow Example

Here's a complete example workflow from browsing products to creating an order:

```bash
# 1. Check API status
curl http://localhost:8081/status

# 2. Browse products
curl http://localhost:8081/products?category=coffee&results=5

# 3. Get product details
curl http://localhost:8081/products/4643

# 4. Create a cart
CART_RESPONSE=$(curl -s -X POST http://localhost:8081/carts)
CART_ID=$(echo $CART_RESPONSE | grep -o '"cartId":"[^"]*"' | cut -d'"' -f4)

# 5. Add items to cart
curl -X POST http://localhost:8081/carts/$CART_ID/items \
  -H "Content-Type: application/json" \
  -d '{"productId": 4643, "quantity": 2}'

# 6. View cart
curl http://localhost:8081/carts/$CART_ID

# 7. Create order
ORDER_RESPONSE=$(curl -s -X POST http://localhost:8081/orders \
  -H "Content-Type: application/json" \
  -d "{\"cartId\": \"$CART_ID\", \"customerName\": \"John Doe\"}")
ORDER_ID=$(echo $ORDER_RESPONSE | grep -o '"orderId":"[^"]*"' | cut -d'"' -f4)

# 8. View order
curl http://localhost:8081/orders/$ORDER_ID
```

---

## Notes

- All timestamps are in ISO 8601 format (UTC)
- Cart IDs are UUIDs
- Order IDs have the format `order_<random_string>`
- Product IDs and item IDs are integers
- The API stores data in-memory, so all data is lost when the server restarts
