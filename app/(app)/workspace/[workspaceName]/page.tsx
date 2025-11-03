"use client"

import { useParams } from "next/navigation"
import { useEffect, useState } from "react"
import { Card, CardContent, CardHeader, CardTitle } from "@/components/ui/card"

export default function WorkspacePage() {
  const params = useParams()
  const workspaceName = params.workspaceName as string
  const [loading, setLoading] = useState(true)
  const [workspace, setWorkspace] = useState<any>(null)

  useEffect(() => {
    // TODO: Fetch workspace data from API
    setLoading(false)
  }, [workspaceName])

  if (loading) {
    return (
      <div className="flex items-center justify-center min-h-screen">
        <p className="text-muted-foreground">Loading workspace...</p>
      </div>
    )
  }

  return (
    <div className="container mx-auto p-8">
      <div className="mb-8">
        <h1 className="text-4xl font-bold mb-2">Welcome to {workspaceName}</h1>
        <p className="text-muted-foreground">
          Your workspace is ready to use
        </p>
      </div>

      <div className="grid gap-6 md:grid-cols-2 lg:grid-cols-3">
        <Card>
          <CardHeader>
            <CardTitle>Projects</CardTitle>
          </CardHeader>
          <CardContent>
            <p className="text-sm text-muted-foreground">
              Manage your projects and collaborate with clients
            </p>
          </CardContent>
        </Card>

        <Card>
          <CardHeader>
            <CardTitle>Clients</CardTitle>
          </CardHeader>
          <CardContent>
            <p className="text-sm text-muted-foreground">
              View and manage your client relationships
            </p>
          </CardContent>
        </Card>

        <Card>
          <CardHeader>
            <CardTitle>Team Members</CardTitle>
          </CardHeader>
          <CardContent>
            <p className="text-sm text-muted-foreground">
              Invite and manage your team members
            </p>
          </CardContent>
        </Card>
      </div>
    </div>
  )
}
