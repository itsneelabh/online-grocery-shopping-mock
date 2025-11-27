# API Specification: Online Grocery Store

**Reference**: Based on [Simple Grocery Store API](https://github.com/vdespa/introduction-to-postman-course/blob/main/simple-grocery-store-api.md)
**Version**: 1.0.0
**Status**: Draft
**Base URL**: `http://localhost:8081`

---

## 1. Overview

This document defines the REST API for the **Online Grocery Store** microservice. It mimics the popular testing API by Valentin Despa, providing a realistic simulation of a grocery backend.

**Tech Stack**:
- Language: Go 1.25+
- HTTP Router: Standard `net/http`
- Storage: In-Memory (Thread-safe)
- Format: JSON

## 2. Endpoints

### Status
`GET /status`
- **Response**: `200 OK` `{"status": "UP"}`

### Products

#### List Products
`GET /products`

**Query Parameters**:
- `category` (optional): Filter by category (e.g., `coffee`, `fresh-produce`, `meat-seafood`, `candy`, `dairy`)
- `results` (optional): Limit number of results (max 20)

**Response**: `200 OK`
```json
[
  {
    "id": 4643,
    "category": "coffee",
    "name": "Starbucks Coffee Variety Pack, 100% Arabica",
    "inStock": true
  },
  ...
]
```

#### Get Product
`GET /products/{productId}`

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
**Errors**: `404 Not Found` (if ID invalid)

---

### Carts

#### Create Cart
`POST /carts`

**Response**: `201 Created`
```json
{
  "created": true,
  "cartId": "123456789"
}
```

#### Get Cart
`GET /carts/{cartId}`

**Response**: `200 OK`
```json
{
  "cartId": "123456789",
  "items": [
    {
      "id": 123,
      "productId": 4643,
      "quantity": 1
    }
  ],
  "created": "2025-11-26T10:00:00.000Z"
}
```

#### Add Item to Cart
`POST /carts/{cartId}/items`

**Request**:
```json
{
  "productId": 4643,
  "quantity": 1
}
```

**Response**: `201 Created`
```json
{
  "created": true,
  "itemId": 123
}
```
**Errors**:
- `400 Bad Request`: Invalid product ID or quantity.
- `404 Not Found`: Cart not found.

#### Update Item in Cart
`PATCH /carts/{cartId}/items/{itemId}`

**Request**:
```json
{
  "quantity": 3
}
```

**Response**: `204 No Content`

#### Delete Item from Cart
`DELETE /carts/{cartId}/items/{itemId}`

**Response**: `204 No Content`

---

### Orders

#### Create Order
`POST /orders`

**Request**:
```json
{
  "cartId": "123456789",
  "customerName": "John Doe"
}
```

**Response**: `201 Created`
```json
{
  "created": true,
  "orderId": "order_abc123"
}
```
**Errors**:
- `400 Bad Request`: Missing fields.
- `404 Not Found`: Cart not found.

#### Get Order
`GET /orders/{orderId}`

**Response**: `200 OK`
```json
{
  "id": "order_abc123",
  "items": [...],
  "customerName": "John Doe",
  "total": 40.91,
  "processedAt": "2025-11-26T10:05:00.000Z"
}
```

## 3. Implementation Details

- **Concurrency**: Use `sync.RWMutex` for all storage maps.
- **Data Seeding**: On startup, seed ~20 products across 5 categories.
- **IDs**: Use simple integer IDs for products, UUIDs/random strings for carts and orders.
