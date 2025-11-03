import { createClient } from "@/lib/supabase/server"
import { createAdminClient } from "@/lib/supabase/admin"
import { NextResponse } from "next/server"

export async function POST(request: Request) {
  try {
    const { displayName, agencyName, workspaceName } = await request.json()

    if (!displayName || !agencyName || !workspaceName) {
      return NextResponse.json(
        { error: "All fields are required" },
        { status: 400 }
      )
    }

    const supabase = await createClient()

    // Get current user
    const {
      data: { user },
      error: userError,
    } = await supabase.auth.getUser()

    if (userError || !user) {
      return NextResponse.json({ error: "Unauthorized" }, { status: 401 })
    }

    // Check if workspace name is available
    const { data: existingAgency } = await supabase
      .from("agencies")
      .select("id")
      .eq("custom_subdomain", workspaceName)
      .single()

    if (existingAgency) {
      return NextResponse.json(
        { error: "Workspace name already taken" },
        { status: 400 }
      )
    }

    // Use admin client for ALL operations to completely bypass RLS
    const adminClient = createAdminClient()

    // Create agency (store workspace name in custom_subdomain field for now)
    const { data: agency, error: agencyError } = await adminClient
      .from("agencies")
      .insert({
        agency_name: agencyName,
        custom_subdomain: workspaceName,
        dashboard_name: agencyName,
      })
      .select()
      .single()

    if (agencyError) {
      console.error("Agency creation error:", agencyError)
      return NextResponse.json(
        { error: "Failed to create agency" },
        { status: 500 }
      )
    }

    // Create agency member (workspace owner) using admin client to bypass RLS
    const { error: memberError } = await adminClient
      .from("agency_members")
      .insert({
        agency_id: agency.id,
        user_id: user.id,
        display_name: displayName,
        email: user.email!,
        role: "workspace_owner",
      })

    if (memberError) {
      console.error("Member creation error:", memberError)
      // Rollback: delete agency
      await adminClient.from("agencies").delete().eq("id", agency.id)
      return NextResponse.json(
        { error: "Failed to create workspace member" },
        { status: 500 }
      )
    }

    return NextResponse.json({
      success: true,
      agency,
      workspaceName,
    })
  } catch (error) {
    console.error("Workspace creation error:", error)
    return NextResponse.json(
      { error: "Internal server error" },
      { status: 500 }
    )
  }
}
