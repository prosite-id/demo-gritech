import { useQuery } from '@tanstack/react-query'
import { api } from '@/lib/api'

type Health = { status: string; version: string }

export default function Home() {
  const { data, isPending, error } = useQuery({
    queryKey: ['health'],
    queryFn: () => api<Health>('/health'),
  })

  return (
    <main className="mx-auto max-w-2xl p-8">
      <h1 className="text-3xl font-bold text-brand-dark">Portal Griya Teknologi</h1>
      <p className="mt-4 text-sm text-slate-600">
        Status backend:{' '}
        <span className="font-medium">
          {isPending ? 'memeriksa…' : error ? 'tidak terhubung' : `${data.status} (v${data.version})`}
        </span>
      </p>
    </main>
  )
}
