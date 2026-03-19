import { ForgotPasswordForm } from "@/components/auth/forgot-password-form"
import { ThemeToggle } from "@/components/theme-toggle"

export default function ForgotPasswordPage() {
  return (
    <main className="flex min-h-screen flex-col items-center justify-center p-4 bg-background">
      <div className="absolute top-4 right-4">
        <ThemeToggle />
      </div>
      <div className="w-full max-w-sm">
        <div className="text-center mb-6">
          <h1 className="text-3xl font-bold">DemoBoard</h1>
          <p className="text-muted-foreground mt-2">
            Recover your account access
          </p>
        </div>
        <ForgotPasswordForm />
      </div>
    </main>
  )
}
