module Main (main) where

import Network.Socket

main :: IO ()
main = do
    sock <- socket AF_INET Stream defaultProtocol

    -- Connect to 10.255.255.1 (non-routable private IP)
    -- This will cause SYN packets to be sent but dropped by routing
    let addr = SockAddrInet 80 (tupleToHostAddress (10, 255, 255, 1))

    putStrLn "Attempting connection (this will hang)..."
    connect sock addr  -- This will hang indefinitely
    putStrLn "Connected!" -- Never reached
