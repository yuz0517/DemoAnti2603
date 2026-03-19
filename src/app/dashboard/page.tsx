import { LogoutButton } from "@/components/auth/logout-button"

export default function DashboardPage() {
  return (
    <div className="flex flex-col items-center justify-center min-h-screen p-4 bg-background text-foreground">
      <h1 className="text-3xl font-bold mb-4">대시보드</h1>
      <p className="text-muted-foreground mb-8">환영합니다! 성공적으로 로그인하셨습니다.</p>
      <LogoutButton />
    </div>
  )
}
