"use client"

import { useState } from "react"
import { useRouter } from "next/navigation"
import { Button } from "@/components/ui/button"
import { toast } from "sonner"
import { createClient } from "@/utils/supabase/client"

export function LogoutButton() {
  const router = useRouter()
  const [isLoading, setIsLoading] = useState(false)

  const handleLogout = async () => {
    setIsLoading(true)
    const supabase = createClient()
    const { error } = await supabase.auth.signOut()
    
    setIsLoading(false)
    if (error) {
      toast.error("로그아웃 실패", { description: error.message })
    } else {
      toast.success("로그아웃 완료", { description: "성공적으로 로그아웃되었습니다." })
      router.push("/")
      router.refresh()
    }
  }

  return (
    <Button onClick={handleLogout} disabled={isLoading} variant="destructive">
      {isLoading ? "로그아웃 중..." : "로그아웃"}
    </Button>
  )
}
