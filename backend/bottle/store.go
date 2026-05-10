package bottle

import (
	"context"
	"encoding/json"
	"fmt"

	"github.com/redis/go-redis/v9"
)

const (
	keyIDs = "db:bottles:ids"
	keyFmt = "db:bottle:%s"
)

type Store struct {
	rdb *redis.Client
	ctx context.Context
}

func NewStore(rdb *redis.Client) *Store {
	return &Store{rdb: rdb, ctx: context.Background()}
}

func (s *Store) Seed(bottles []Bottle) error {
	for _, b := range bottles {
		data, err := json.Marshal(b)
		if err != nil {
			return err
		}
		if err := s.rdb.Set(s.ctx, fmt.Sprintf(keyFmt, b.ID), data, 0).Err(); err != nil {
			return err
		}
		if err := s.rdb.SAdd(s.ctx, keyIDs, b.ID).Err(); err != nil {
			return err
		}
	}
	return nil
}

func (s *Store) Random() (*Bottle, error) {
	id, err := s.rdb.SRandMember(s.ctx, keyIDs).Result()
	if err == redis.Nil {
		return nil, fmt.Errorf("no bottles in pool")
	}
	if err != nil {
		return nil, err
	}
	return s.get(id)
}

func (s *Store) Relay(id string) (*Bottle, error) {
	b, err := s.get(id)
	if err != nil {
		return nil, err
	}
	b.PassedCount++
	data, err := json.Marshal(b)
	if err != nil {
		return nil, err
	}
	return b, s.rdb.Set(s.ctx, fmt.Sprintf(keyFmt, id), data, 0).Err()
}

func (s *Store) Exists() (bool, error) {
	n, err := s.rdb.SCard(s.ctx, keyIDs).Result()
	return n > 0, err
}

func (s *Store) get(id string) (*Bottle, error) {
	data, err := s.rdb.Get(s.ctx, fmt.Sprintf(keyFmt, id)).Bytes()
	if err != nil {
		return nil, err
	}
	var b Bottle
	return &b, json.Unmarshal(data, &b)
}
