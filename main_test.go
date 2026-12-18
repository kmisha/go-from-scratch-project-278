package main

import (
	"net/http"
	"net/http/httptest"
	"testing"
)

func TestPing(t *testing.T) {
	response := httptest.NewRecorder()
	request := httptest.NewRequest(http.MethodGet, "/ping", nil)

	newRouter().ServeHTTP(response, request)

	if response.Code != http.StatusOK || response.Body.String() != "pong" {
		t.Fatalf("GET /ping returned %d %q, want 200 pong", response.Code, response.Body.String())
	}
}
