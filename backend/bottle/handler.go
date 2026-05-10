package bottle

import (
	"net/http"

	"github.com/gin-gonic/gin"
)

type Handler struct {
	store *Store
}

func NewHandler(store *Store) *Handler {
	return &Handler{store: store}
}

func (h *Handler) RegisterRoutes(r *gin.Engine) {
	v1 := r.Group("/api/v1")
	v1.GET("/bottles/random", h.random)
	v1.POST("/bottles/:id/relay", h.relay)

	r.POST("/api/admin/seed", h.seed)
}

func (h *Handler) random(c *gin.Context) {
	b, err := h.store.Random()
	if err != nil {
		c.JSON(http.StatusNotFound, gin.H{"error": err.Error()})
		return
	}
	c.JSON(http.StatusOK, b)
}

func (h *Handler) relay(c *gin.Context) {
	b, err := h.store.Relay(c.Param("id"))
	if err != nil {
		c.JSON(http.StatusNotFound, gin.H{"error": err.Error()})
		return
	}
	c.JSON(http.StatusOK, b)
}

func (h *Handler) seed(c *gin.Context) {
	exists, err := h.store.Exists()
	if err != nil {
		c.JSON(http.StatusInternalServerError, gin.H{"error": err.Error()})
		return
	}
	if exists {
		c.JSON(http.StatusOK, gin.H{"message": "already seeded"})
		return
	}
	bottles := DefaultBottles()
	if err := h.store.Seed(bottles); err != nil {
		c.JSON(http.StatusInternalServerError, gin.H{"error": err.Error()})
		return
	}
	c.JSON(http.StatusOK, gin.H{"message": "seeded", "count": len(bottles)})
}
