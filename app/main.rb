require "socket"

# You can use print statements as follows for debugging, they'll be visible when running tests.
puts("Logs from your program will appear here!")

# TODO: Uncomment the code below to pass the first stage

server = TCPServer.new("localhost", 4221)

HTTP_VERSION = "HTTP/1.1"

loop do
    client_socket = server.accept

    requestLine = client_socket.gets.chomp
    
    # Parse headers
    headers = []
    while (line = client_socket.gets) && line != "\r\n"
        headers << line.chomp
    end

    statusCode = 404
    reason = "Not Found"

    # Determine status code based on path
    verb, path, httpVersion = requestLine.split(' ')
    if path == '/'
        statusCode = 200
        reason = "OK"
    end

    # Status line
    client_socket.print "#{HTTP_VERSION} #{statusCode} #{reason}\r\n"

    # Headers
    client_socket.print "\r\n"

    client_socket.close
end
