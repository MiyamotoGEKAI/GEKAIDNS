import { NextRequest, NextResponse } from 'next/server'

export async function GET(request: NextRequest) {
  try {
    const { searchParams } = new URL(request.url)
    const server = searchParams.get('server')

    if (!server) {
      return NextResponse.json(
        { error: 'DNS server parameter is required' },
        { status: 400 }
      )
    }

    // Simulate DNS speed test - in a real implementation, this would
    // actually ping the DNS server and measure response time
    const simulatedLatency = Math.floor(Math.random() * 200) + 20
    
    // Simulate some servers being faster than others
    let latency = simulatedLatency
    if (server === '1.1.1.1') latency = Math.floor(Math.random() * 30) + 10 // Cloudflare - fast
    if (server === '8.8.8.8') latency = Math.floor(Math.random() * 40) + 15 // Google - fast
    if (server === '9.9.9.9') latency = Math.floor(Math.random() * 50) + 20 // Quad9 - moderate
    if (server === '208.67.222.222') latency = Math.floor(Math.random() * 60) + 25 // OpenDNS - moderate
    if (server === '94.140.14.14') latency = Math.floor(Math.random() * 70) + 30 // AdGuard - slower
    if (server === '185.228.168.9') latency = Math.floor(Math.random() * 80) + 35 // CleanBrowsing - slower

    // Simulate occasional failures
    if (Math.random() < 0.05) { // 5% chance of failure
      return NextResponse.json({
        success: false,
        error: 'Connection timeout'
      })
    }

    return NextResponse.json({
      success: true,
      server,
      latency,
      timestamp: Date.now()
    })
  } catch (error) {
    console.error('DNS test failed:', error)
    return NextResponse.json(
      { error: 'Failed to test DNS server' },
      { status: 500 }
    )
  }
}