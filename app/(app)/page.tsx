import Link from "next/link"
import { Button } from "@/components/ui/button"
import { Card, CardContent } from "@/components/ui/card"

export default function AppHome() {
  return (
    <div className="w-full max-w-md">
      <div className="text-center mb-8">
        <h1 className="text-4xl font-bold mb-3">Client Dashboard</h1>
        <p className="text-lg text-muted-foreground">
          Collaborate seamlessly with your clients
        </p>
      </div>

      <Card>
        <CardContent className="pt-6 space-y-4">
          <Link href="/signup" className="block">
            <Button className="w-full" size="lg">
              Get Started
            </Button>
          </Link>
          <Link href="/login" className="block">
            <Button variant="outline" className="w-full" size="lg">
              Sign In
            </Button>
          </Link>
        </CardContent>
      </Card>

      <div className="mt-12 space-y-6">
        <div className="text-center">
          <h2 className="text-lg font-semibold mb-4">Features</h2>
        </div>
        <div className="grid gap-4">
          <div className="p-4 rounded-lg border bg-card">
            <h3 className="font-medium mb-1">White Labeling</h3>
            <p className="text-sm text-muted-foreground">
              Customize your workspace with your brand
            </p>
          </div>
          <div className="p-4 rounded-lg border bg-card">
            <h3 className="font-medium mb-1">Real-time Collaboration</h3>
            <p className="text-sm text-muted-foreground">
              Chat, boards, and project management in one place
            </p>
          </div>
          <div className="p-4 rounded-lg border bg-card">
            <h3 className="font-medium mb-1">Secure & Private</h3>
            <p className="text-sm text-muted-foreground">
              Enterprise-grade security for your client data
            </p>
          </div>
        </div>
      </div>
    </div>
  )
}
