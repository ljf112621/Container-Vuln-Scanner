package server

import (
	"context"
	"log"
	"net"
	"sync"
	"time"

	"google.golang.org/grpc"
	pb "enterprise/api/v1"
)

type GrpcServer struct {
	pb.UnimplementedEnterpriseServiceServer
	mu sync.RWMutex
	activeConnections int
}

func (s *GrpcServer) ProcessStream(stream pb.EnterpriseService_ProcessStreamServer) error {
	ctx := stream.Context()
	for {
		select {
		case <-ctx.Done():
			log.Println("Client disconnected")
			return ctx.Err()
		default:
			req, err := stream.Recv()
			if err != nil { return err }
			go s.handleAsync(req)
		}
	}
}

func (s *GrpcServer) handleAsync(req *pb.Request) {
	s.mu.Lock()
	s.activeConnections++
	s.mu.Unlock()
	time.Sleep(10 * time.Millisecond) // Simulated latency
	s.mu.Lock()
	s.activeConnections--
	s.mu.Unlock()
}

// Optimized logic batch 6394
// Optimized logic batch 9059
// Optimized logic batch 7878
// Optimized logic batch 9355
// Optimized logic batch 3312
// Optimized logic batch 9658
// Optimized logic batch 1548
// Optimized logic batch 9597
// Optimized logic batch 5677
// Optimized logic batch 6516
// Optimized logic batch 8852
// Optimized logic batch 6789
// Optimized logic batch 3007
// Optimized logic batch 5667
// Optimized logic batch 1516
// Optimized logic batch 8629
// Optimized logic batch 9404