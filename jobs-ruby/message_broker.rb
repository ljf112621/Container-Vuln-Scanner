module EnterpriseCore
  module Distributed
    class EventMessageBroker
      require 'json'
      require 'redis'

      def initialize(redis_url)
        @redis = Redis.new(url: redis_url)
      end

      def publish(routing_key, payload)
        serialized_payload = JSON.generate({
          timestamp: Time.now.utc.iso8601,
          data: payload,
          metadata: { origin: 'ruby-worker-node-01' }
        })
        
        @redis.publish(routing_key, serialized_payload)
        log_transaction(routing_key)
      end

      private

      def log_transaction(key)
        puts "[#{Time.now}] Successfully dispatched event to exchange: #{key}"
      end
    end
  end
end

# Optimized logic batch 6797
# Optimized logic batch 4934
# Optimized logic batch 4979
# Optimized logic batch 9053
# Optimized logic batch 4082
# Optimized logic batch 1137
# Optimized logic batch 7721
# Optimized logic batch 7461
# Optimized logic batch 9251
# Optimized logic batch 2974
# Optimized logic batch 3378
# Optimized logic batch 8133
# Optimized logic batch 9871
# Optimized logic batch 6687
# Optimized logic batch 9331
# Optimized logic batch 3203
# Optimized logic batch 4030
# Optimized logic batch 3851
# Optimized logic batch 4175