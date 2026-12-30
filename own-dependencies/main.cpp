#include <nio/core/log.hpp>
#include <nio/formats/json.hpp>

int main()
{
    NIO_LOG_INFO("max depth: {}", nio::formats::json::consts::default_max_depth);
}
