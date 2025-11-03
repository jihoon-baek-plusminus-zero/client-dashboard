import { createAdminClient } from "@/lib/supabase/admin"
import { NextResponse } from "next/server"

export async function GET(request: Request) {
  const { searchParams } = new URL(request.url)
  const name = searchParams.get("name")

  if (!name) {
    return NextResponse.json({ error: "Workspace name is required" }, { status: 400 })
  }

  // Use admin client to bypass RLS for public workspace name check
  const supabase = createAdminClient()

  // Check if workspace name already exists (stored in custom_subdomain field)
  const { data, error } = await supabase
    .from("agencies")
    .select("id")
    .eq("custom_subdomain", name)
    .maybeSingle()

  if (error) {
    console.error("Workspace name check error:", error)
    return NextResponse.json({ error: "Database error" }, { status: 500 })
  }

  return NextResponse.json({ available: !data })
}
