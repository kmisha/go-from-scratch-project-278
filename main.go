package main

import (
	"log"
	"net/http"

	"github.com/gin-gonic/gin"
)

func newRouter() *gin.Engine {
	router := gin.Default()
	router.GET("/ping", func(c *gin.Context) {
		c.String(http.StatusOK, "pong")
	})

	return router
}

func main() {
	if err := newRouter().Run(":8080"); err != nil {
		log.Fatal(err)
	}
}
