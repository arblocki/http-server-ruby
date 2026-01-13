require "socket"

# You can use print statements as follows for debugging, they'll be visible when running tests.
puts("Logs from your program will appear here!")

server = TCPServer.new("localhost", 4221)

HTTP_VERSION = "HTTP/1.1"

# Print headers to socket
def printHeaders(socket, headers)
    headers.each {|key, value| 
        socket.print "#{key}: #{value}\r\n"
    }
    # end headers
    socket.print "\r\n"
end

loop do
    client_socket = server.accept

    requestLine = client_socket.gets.chomp
    
    # Parse headers
    requestHeaders = {}
    while (line = client_socket.gets) && line != "\r\n"
        key, val = line.chomp.split(': ')
        requestHeaders[key.downcase] = val
    end

    statusCode = 404
    reason = "Not Found"

    # Determine status code based on path
    verb, path, httpVersion = requestLine.split(' ')
    body = ''
    if path == '/'
        statusCode = 200
        reason = "OK"
    elsif path[0, 6] == '/echo/'
        statusCode = 200
        reason = "OK"
        body = path[6..-1]
    elsif path == '/user-agent'
        statusCode = 200
        reason = "OK"
        body = requestHeaders['user-agent']
    end

    # Status line
    client_socket.print "#{HTTP_VERSION} #{statusCode} #{reason}\r\n"

    # Headers
    responseHeaders = {
        "Content-Type": "text/plain",
        "Content-Length": body.length
    }
    printHeaders(client_socket, responseHeaders)

    # Body
    client_socket.print body

    client_socket.close
end
