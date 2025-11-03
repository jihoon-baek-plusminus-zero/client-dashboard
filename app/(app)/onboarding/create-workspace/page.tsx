"use client"

import { useState } from "react"
import { useRouter } from "next/navigation"
import { Button } from "@/components/ui/button"
import { Input } from "@/components/ui/input"
import { Label } from "@/components/ui/label"
import {
  Card,
  CardContent,
  CardDescription,
  CardFooter,
  CardHeader,
  CardTitle,
} from "@/components/ui/card"

export default function CreateWorkspacePage() {
  const router = useRouter()
  const [loading, setLoading] = useState(false)
  const [error, setError] = useState<string | null>(null)

  const [formData, setFormData] = useState({
    displayName: "",
    agencyName: "",
    workspaceName: "",
  })

  const handleInputChange = (e: React.ChangeEvent<HTMLInputElement>) => {
    const { name, value } = e.target

    if (name === "workspaceName") {
      // Only allow lowercase alphanumeric and hyphens
      const sanitized = value.toLowerCase().replace(/[^a-z0-9-]/g, "")
      setFormData((prev) => ({ ...prev, [name]: sanitized }))
    } else {
      setFormData((prev) => ({ ...prev, [name]: value }))
    }
  }

  const checkWorkspaceNameAvailability = async (workspaceName: string) => {
    try {
      const response = await fetch(`/api/workspace/check-name?name=${workspaceName}`)
      const data = await response.json()
      return data.available
    } catch (error) {
      return false
    }
  }

  const handleSubmit = async (e: React.FormEvent) => {
    e.preventDefault()
    setLoading(true)
    setError(null)

    // Validate workspace name
    if (formData.workspaceName.length < 3) {
      setError("Workspace name must be at least 3 characters long")
      setLoading(false)
      return
    }

    // Check workspace name availability
    const isAvailable = await checkWorkspaceNameAvailability(formData.workspaceName)
    if (!isAvailable) {
      setError("This workspace name is already taken. Please choose another one.")
      setLoading(false)
      return
    }

    try {
      const response = await fetch("/api/workspace/create", {
        method: "POST",
        headers: { "Content-Type": "application/json" },
        body: JSON.stringify(formData),
      })

      const data = await response.json()

      if (response.ok) {
        // Redirect to the new workspace
        router.push(`/workspace/${formData.workspaceName}`)
      } else {
        setError(data.error || "Failed to create workspace")
      }
    } catch (error) {
      setError("Something went wrong. Please try again.")
    } finally {
      setLoading(false)
    }
  }

  return (
    <div className="w-full max-w-2xl">
      <div className="text-center mb-8">
        <h1 className="text-3xl font-bold mb-2">Create Your Workspace</h1>
        <p className="text-muted-foreground">
          Set up your agency workspace to start collaborating with clients
        </p>
      </div>

      <Card>
        <form onSubmit={handleSubmit}>
          <CardHeader>
            <CardTitle>Workspace Information</CardTitle>
            <CardDescription>
              This information will be used to set up your agency workspace
            </CardDescription>
          </CardHeader>
          <CardContent className="space-y-6">
            <div className="space-y-2">
              <Label htmlFor="displayName">Your Full Name</Label>
              <Input
                id="displayName"
                name="displayName"
                placeholder="John Doe"
                value={formData.displayName}
                onChange={handleInputChange}
                required
                disabled={loading}
              />
              <p className="text-xs text-muted-foreground">
                This will be displayed as your profile name
              </p>
            </div>

            <div className="space-y-2">
              <Label htmlFor="agencyName">Agency Name</Label>
              <Input
                id="agencyName"
                name="agencyName"
                placeholder="Acme Agency"
                value={formData.agencyName}
                onChange={handleInputChange}
                required
                disabled={loading}
              />
              <p className="text-xs text-muted-foreground">
                The name of your agency or company
              </p>
            </div>

            <div className="space-y-2">
              <Label htmlFor="workspaceName">Workspace URL</Label>
              <div className="flex items-center gap-2">
                <span className="text-sm text-muted-foreground whitespace-nowrap">
                  /workspace/
                </span>
                <Input
                  id="workspaceName"
                  name="workspaceName"
                  placeholder="acme-agency"
                  value={formData.workspaceName}
                  onChange={handleInputChange}
                  required
                  disabled={loading}
                  className="flex-1"
                  minLength={3}
                />
              </div>
              <p className="text-xs text-muted-foreground">
                Choose a unique name for your workspace. Only lowercase letters, numbers, and hyphens are allowed.
              </p>
            </div>

            {error && (
              <div className="p-3 rounded-md text-sm bg-destructive/10 text-destructive">
                {error}
              </div>
            )}
          </CardContent>
          <CardFooter className="flex-col space-y-4">
            <Button type="submit" className="w-full" size="lg" disabled={loading}>
              {loading ? "Creating workspace..." : "Create Workspace"}
            </Button>
            <p className="text-xs text-center text-muted-foreground">
              You can customize your workspace settings later
            </p>
          </CardFooter>
        </form>
      </Card>
    </div>
  )
}
