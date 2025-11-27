package main

import (
	"log"
	"net/http"

	"online-grocery-shopping-mock/handlers"
	"online-grocery-shopping-mock/store"
)

func main() {
	// Initialize store and seed data
	s := store.NewStore()
	s.Seed()

	// Initialize handlers
	h := handlers.NewHandler(s)

	// Set up router using Go 1.22+ patterns
	mux := http.NewServeMux()

	// Status
	mux.HandleFunc("GET /status", h.GetStatus)

	// Products
	mux.HandleFunc("GET /products", h.ListProducts)
	mux.HandleFunc("GET /products/{productId}", h.GetProduct)

	// Carts
	mux.HandleFunc("POST /carts", h.CreateCart)
	mux.HandleFunc("GET /carts/{cartId}", h.GetCart)
	mux.HandleFunc("POST /carts/{cartId}/items", h.AddItemToCart)
	mux.HandleFunc("PATCH /carts/{cartId}/items/{itemId}", h.UpdateItemInCart)
	mux.HandleFunc("DELETE /carts/{cartId}/items/{itemId}", h.DeleteItemFromCart)

	// Orders
	mux.HandleFunc("POST /orders", h.CreateOrder)
	mux.HandleFunc("GET /orders/{orderId}", h.GetOrder)

	log.Println("Starting server on :8081")
	if err := http.ListenAndServe(":8081", mux); err != nil {
		log.Fatalf("Server failed: %v", err)
	}
}
