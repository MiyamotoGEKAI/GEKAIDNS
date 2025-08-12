'use client'

import { useState, useEffect } from 'react'
import { Card, CardContent, CardDescription, CardHeader, CardTitle } from '@/components/ui/card'
import { Button } from '@/components/ui/button'
import { Badge } from '@/components/ui/badge'
import { Progress } from '@/components/ui/progress'
import { Tabs, TabsContent, TabsList, TabsTrigger } from '@/components/ui/tabs'
import { Select, SelectContent, SelectItem, SelectTrigger, SelectValue } from '@/components/ui/select'
import { Alert, AlertDescription } from '@/components/ui/alert'
import { Activity, Wifi, Zap, Shield, Globe, Server } from 'lucide-react'

interface DnsServer {
  name: string
  ip: string
  country: string
  type: 'public' | 'private' | 'secure'
  description: string
}

interface ConnectionStatus {
  isConnected: boolean
  currentDns: string
  latency: number
  uptime: number
}

const dnsServers: DnsServer[] = [
  {
    name: 'Google DNS',
    ip: '8.8.8.8',
    country: 'US',
    type: 'public',
    description: 'Fast and reliable public DNS'
  },
  {
    name: 'Cloudflare DNS',
    ip: '1.1.1.1',
    country: 'US',
    type: 'secure',
    description: 'Privacy-focused DNS with HTTPS support'
  },
  {
    name: 'OpenDNS',
    ip: '208.67.222.222',
    country: 'US',
    type: 'public',
    description: 'Family-friendly DNS with filtering'
  },
  {
    name: 'Quad9 DNS',
    ip: '9.9.9.9',
    country: 'CH',
    type: 'secure',
    description: 'Security-focused DNS that blocks malicious domains'
  },
  {
    name: 'AdGuard DNS',
    ip: '94.140.14.14',
    country: 'CY',
    type: 'secure',
    description: 'DNS with ad-blocking capabilities'
  },
  {
    name: 'CleanBrowsing',
    ip: '185.228.168.9',
    country: 'US',
    type: 'secure',
    description: 'Family-safe DNS filtering'
  }
]

export default function Home() {
  const [selectedDns, setSelectedDns] = useState<string>('')
  const [isTesting, setIsTesting] = useState(false)
  const [testProgress, setTestProgress] = useState(0)
  const [connectionStatus, setConnectionStatus] = useState<ConnectionStatus>({
    isConnected: false,
    currentDns: 'Detecting...',
    latency: 0,
    uptime: 0
  })
  const [testResults, setTestResults] = useState<{ [key: string]: number }>({})
  const [isActive, setIsActive] = useState(false)

  useEffect(() => {
    detectCurrentDns()
  }, [])

  const detectCurrentDns = async () => {
    try {
      const response = await fetch('/api/dns/detect')
      const data = await response.json()
      setConnectionStatus(data)
    } catch (error) {
      console.error('Failed to detect DNS:', error)
    }
  }

  const testDnsSpeed = async () => {
    setIsTesting(true)
    setTestProgress(0)
    const results: { [key: string]: number } = {}

    for (let i = 0; i < dnsServers.length; i++) {
      const server = dnsServers[i]
      try {
        const startTime = Date.now()
        const response = await fetch(`/api/dns/test?server=${server.ip}`)
        const data = await response.json()
        const latency = Date.now() - startTime
        results[server.ip] = latency
      } catch (error) {
        results[server.ip] = -1
      }
      setTestProgress(((i + 1) / dnsServers.length) * 100)
      await new Promise(resolve => setTimeout(resolve, 500))
    }

    setTestResults(results)
    setIsTesting(false)
  }

  const applyDnsSettings = async () => {
    if (!selectedDns) return

    try {
      const response = await fetch('/api/dns/apply', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify({ dnsServer: selectedDns })
      })
      
      if (response.ok) {
        setIsActive(true)
        await detectCurrentDns()
      }
    } catch (error) {
      console.error('Failed to apply DNS settings:', error)
    }
  }

  const resetDnsSettings = async () => {
    try {
      const response = await fetch('/api/dns/reset', { method: 'POST' })
      if (response.ok) {
        setIsActive(false)
        setSelectedDns('')
        await detectCurrentDns()
      }
    } catch (error) {
      console.error('Failed to reset DNS settings:', error)
    }
  }

  const getTypeColor = (type: string) => {
    switch (type) {
      case 'secure': return 'bg-green-500'
      case 'private': return 'bg-blue-500'
      default: return 'bg-gray-500'
    }
  }

  const getBestServer = () => {
    const validResults = Object.entries(testResults)
      .filter(([_, latency]) => latency > 0)
      .sort(([, a], [, b]) => a - b)
    
    return validResults[0]?.[0]
  }

  return (
    <div className="min-h-screen bg-gradient-to-br from-blue-50 to-indigo-100 p-4">
      <div className="max-w-6xl mx-auto space-y-6">
        {/* Header */}
        <div className="text-center py-8">
          <div className="flex items-center justify-center gap-3 mb-4">
            <Globe className="h-10 w-10 text-blue-600" />
            <h1 className="text-4xl font-bold text-gray-900">GEKAI DNS Optimizer</h1>
          </div>
          <p className="text-lg text-gray-600 max-w-2xl mx-auto">
            Optimize your internet connection with advanced DNS management. 
            Bypass restrictions and improve your browsing experience with one-click DNS configuration.
          </p>
        </div>

        {/* Status Cards */}
        <div className="grid grid-cols-1 md:grid-cols-4 gap-4">
          <Card>
            <CardHeader className="flex flex-row items-center justify-between space-y-0 pb-2">
              <CardTitle className="text-sm font-medium">Connection Status</CardTitle>
              <Activity className="h-4 w-4 text-muted-foreground" />
            </CardHeader>
            <CardContent>
              <div className="text-2xl font-bold">
                {connectionStatus.isConnected ? (
                  <Badge className="bg-green-500">Connected</Badge>
                ) : (
                  <Badge variant="destructive">Disconnected</Badge>
                )}
              </div>
            </CardContent>
          </Card>

          <Card>
            <CardHeader className="flex flex-row items-center justify-between space-y-0 pb-2">
              <CardTitle className="text-sm font-medium">Current DNS</CardTitle>
              <Server className="h-4 w-4 text-muted-foreground" />
            </CardHeader>
            <CardContent>
              <div className="text-2xl font-bold">{connectionStatus.currentDns}</div>
            </CardContent>
          </Card>

          <Card>
            <CardHeader className="flex flex-row items-center justify-between space-y-0 pb-2">
              <CardTitle className="text-sm font-medium">Latency</CardTitle>
              <Zap className="h-4 w-4 text-muted-foreground" />
            </CardHeader>
            <CardContent>
              <div className="text-2xl font-bold">{connectionStatus.latency}ms</div>
            </CardContent>
          </Card>

          <Card>
            <CardHeader className="flex flex-row items-center justify-between space-y-0 pb-2">
              <CardTitle className="text-sm font-medium">Protection</CardTitle>
              <Shield className="h-4 w-4 text-muted-foreground" />
            </CardHeader>
            <CardContent>
              <div className="text-2xl font-bold">
                {isActive ? (
                  <Badge className="bg-green-500">Active</Badge>
                ) : (
                  <Badge variant="secondary">Inactive</Badge>
                )}
              </div>
            </CardContent>
          </Card>
        </div>

        <Tabs defaultValue="optimizer" className="space-y-4">
          <TabsList className="grid w-full grid-cols-3">
            <TabsTrigger value="optimizer">DNS Optimizer</TabsTrigger>
            <TabsTrigger value="servers">DNS Servers</TabsTrigger>
            <TabsTrigger value="monitor">Connection Monitor</TabsTrigger>
          </TabsList>

          <TabsContent value="optimizer" className="space-y-4">
            <Card>
              <CardHeader>
                <CardTitle>Quick DNS Optimization</CardTitle>
                <CardDescription>
                  Test and apply the fastest DNS server for your connection
                </CardDescription>
              </CardHeader>
              <CardContent className="space-y-4">
                <div className="flex gap-4">
                  <Button 
                    onClick={testDnsSpeed} 
                    disabled={isTesting}
                    className="flex-1"
                  >
                    {isTesting ? 'Testing...' : 'Test All DNS Servers'}
                  </Button>
                  
                  {getBestServer() && (
                    <Button 
                      onClick={() => setSelectedDns(getBestServer()!)}
                      variant="outline"
                    >
                      Use Fastest
                    </Button>
                  )}
                </div>

                {isTesting && (
                  <div className="space-y-2">
                    <div className="text-sm text-gray-600">Testing DNS servers...</div>
                    <Progress value={testProgress} className="w-full" />
                  </div>
                )}

                {Object.keys(testResults).length > 0 && (
                  <div className="space-y-2">
                    <h3 className="font-semibold">Test Results:</h3>
                    <div className="grid gap-2">
                      {dnsServers.map(server => (
                        <div key={server.ip} className="flex items-center justify-between p-2 border rounded">
                          <div className="flex items-center gap-2">
                            <Badge className={getTypeColor(server.type)}>{server.type}</Badge>
                            <span className="font-medium">{server.name}</span>
                            <span className="text-sm text-gray-500">{server.ip}</span>
                          </div>
                          <div className="text-sm">
                            {testResults[server.ip] > 0 ? (
                              <span className="text-green-600">{testResults[server.ip]}ms</span>
                            ) : (
                              <span className="text-red-600">Failed</span>
                            )}
                          </div>
                        </div>
                      ))}
                    </div>
                  </div>
                )}
              </CardContent>
            </Card>
          </TabsContent>

          <TabsContent value="servers" className="space-y-4">
            <Card>
              <CardHeader>
                <CardTitle>DNS Server Selection</CardTitle>
                <CardDescription>
                  Choose a DNS server and apply it to your system
                </CardDescription>
              </CardHeader>
              <CardContent className="space-y-4">
                <div className="space-y-2">
                  <label className="text-sm font-medium">Select DNS Server:</label>
                  <Select value={selectedDns} onValueChange={setSelectedDns}>
                    <SelectTrigger>
                      <SelectValue placeholder="Choose a DNS server" />
                    </SelectTrigger>
                    <SelectContent>
                      {dnsServers.map(server => (
                        <SelectItem key={server.ip} value={server.ip}>
                          <div className="flex items-center gap-2">
                            <Badge className={getTypeColor(server.type)}>{server.type}</Badge>
                            {server.name} - {server.ip}
                          </div>
                        </SelectItem>
                      ))}
                    </SelectContent>
                  </Select>
                </div>

                {selectedDns && (
                  <Alert>
                    <Wifi className="h-4 w-4" />
                    <AlertDescription>
                      {dnsServers.find(s => s.ip === selectedDns)?.description}
                    </AlertDescription>
                  </Alert>
                )}

                <div className="flex gap-4">
                  <Button 
                    onClick={applyDnsSettings} 
                    disabled={!selectedDns}
                    className="flex-1"
                  >
                    Apply DNS Settings
                  </Button>
                  <Button 
                    onClick={resetDnsSettings} 
                    variant="outline"
                  >
                    Reset to Default
                  </Button>
                </div>
              </CardContent>
            </Card>
          </TabsContent>

          <TabsContent value="monitor" className="space-y-4">
            <Card>
              <CardHeader>
                <CardTitle>Connection Monitor</CardTitle>
                <CardDescription>
                  Monitor your DNS connection performance and status
                </CardDescription>
              </CardHeader>
              <CardContent className="space-y-4">
                <div className="grid grid-cols-1 md:grid-cols-2 gap-4">
                  <div className="space-y-2">
                    <h3 className="font-semibold">Connection Quality</h3>
                    <div className="space-y-1">
                      <div className="flex justify-between text-sm">
                        <span>Ping</span>
                        <span>{connectionStatus.latency}ms</span>
                      </div>
                      <Progress value={Math.max(0, 100 - connectionStatus.latency / 2)} className="w-full" />
                    </div>
                  </div>
                  
                  <div className="space-y-2">
                    <h3 className="font-semibold">Uptime</h3>
                    <div className="space-y-1">
                      <div className="flex justify-between text-sm">
                        <span>Connection Stability</span>
                        <span>{connectionStatus.uptime}%</span>
                      </div>
                      <Progress value={connectionStatus.uptime} className="w-full" />
                    </div>
                  </div>
                </div>

                <div className="flex gap-4">
                  <Button onClick={detectCurrentDns} variant="outline">
                    Refresh Status
                  </Button>
                  <Button onClick={testDnsSpeed} variant="outline">
                    Run Speed Test
                  </Button>
                </div>
              </CardContent>
            </Card>
          </TabsContent>
        </Tabs>
      </div>
    </div>
  )
}