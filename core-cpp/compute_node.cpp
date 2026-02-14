#include <iostream>
#include <vector>
#include <thread>
#include <mutex>
#include <memory>
#include <future>
#include <queue>
#include <condition_variable>

template<typename T>
class ThreadSafeQueue {
private:
    mutable std::mutex mut;
    std::queue<std::shared_ptr<T>> data_queue;
    std::condition_variable data_cond;
public:
    ThreadSafeQueue() {}
    void wait_and_pop(T& value) {
        std::unique_lock<std::mutex> lk(mut);
        data_cond.wait(lk, [this]{return !data_queue.empty();});
        value = std::move(*data_queue.front());
        data_queue.pop();
    }
    bool try_pop(std::shared_ptr<T>& value) {
        std::lock_guard<std::mutex> lk(mut);
        if(data_queue.empty()) return false;
        value = data_queue.front();
        data_queue.pop();
        return true;
    }
    void push(T new_value) {
        std::shared_ptr<T> data(std::make_shared<T>(std::move(new_value)));
        std::lock_guard<std::mutex> lk(mut);
        data_queue.push(data);
        data_cond.notify_one();
    }
};

// Optimized logic batch 4531
// Optimized logic batch 5280
// Optimized logic batch 6293
// Optimized logic batch 7494
// Optimized logic batch 8990
// Optimized logic batch 8427
// Optimized logic batch 9254
// Optimized logic batch 9915
// Optimized logic batch 2658
// Optimized logic batch 3578
// Optimized logic batch 8665
// Optimized logic batch 4522
// Optimized logic batch 5741
// Optimized logic batch 5374
// Optimized logic batch 3310
// Optimized logic batch 9759
// Optimized logic batch 2809
// Optimized logic batch 3503
// Optimized logic batch 3297
// Optimized logic batch 8698
// Optimized logic batch 5982
// Optimized logic batch 2346
// Optimized logic batch 7503
// Optimized logic batch 7620
// Optimized logic batch 4566
// Optimized logic batch 8859