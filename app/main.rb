require "socket"

# You can use print statements as follows for debugging, they'll be visible when running tests.
print("Logs from your program will appear here!")

# TODO: Uncomment the code below to pass the first stage

server = TCPServer.new("localhost", 4221)
client_socket, client_address = server.accept

HTTP_VERSION = "HTTP/1.1"

loop do
    client = server.accept

    statusCode = 200
    reason = "OK"

    # Status line
    client.print "#{HTTP_VERSION} #{statusCode} #{reason}\r\n"

    # Headers
    client.print "\r\n"

    # Final
    client.print "\r\n"

    client.close
end
