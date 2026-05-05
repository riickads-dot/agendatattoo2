-- ============================================
-- INK AGENDA — Schema Supabase
-- Cole este arquivo no SQL Editor do Supabase
-- ============================================

-- 1. CLIENTES
create table if not exists clients (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  phone text,
  instagram text,
  notes text,
  color text default 'purple',
  created_at timestamptz default now()
);

-- 2. AGENDAMENTOS
create table if not exists appointments (
  id uuid primary key default gen_random_uuid(),
  client_name text not null,
  client_id uuid references clients(id) on delete set null,
  date date not null,
  time time not null,
  duration numeric(4,1) default 2,
  value numeric(10,2) default 0,
  style text default 'Floral',
  body_area text default 'Braço',
  status text default 'confirmed'
    check (status in ('confirmed','pending','done','cancelled')),
  color text default 'purple',
  notes text,
  reminder_sent boolean default false,
  created_at timestamptz default now()
);

-- 3. CONFIGURAÇÕES DO TATUADOR
create table if not exists settings (
  id int primary key default 1,
  artist_name text default 'Tatuador',
  studio text default '',
  phone text default '',
  hourly_rate numeric(10,2) default 300,
  work_start time default '09:00',
  work_end time default '19:00',
  evolution_api_url text default '',
  evolution_api_key text default '',
  evolution_instance text default ''
);

-- Insere linha padrão de configurações
insert into settings (id) values (1)
on conflict (id) do nothing;

-- 4. ROW LEVEL SECURITY (RLS)
-- Habilita RLS nas tabelas
alter table clients enable row level security;
alter table appointments enable row level security;
alter table settings enable row level security;

-- Políticas abertas (para uso sem auth, ideal para início)
-- ATENÇÃO: em produção, configure autenticação e restrinja essas políticas
create policy "Allow all clients" on clients for all using (true) with check (true);
create policy "Allow all appointments" on appointments for all using (true) with check (true);
create policy "Allow all settings" on settings for all using (true) with check (true);

-- 5. DADOS DE EXEMPLO (opcional — remova se não quiser)
insert into clients (name, phone, instagram, color) values
  ('Mariana Silva', '(11) 98765-1234', '@mariana.tats', 'purple'),
  ('Pedro Alves', '(11) 91234-5678', '@pedroinks', 'coral'),
  ('Carlos Mendes', '(11) 99876-4321', '', 'teal'),
  ('Ana Kowalski', '(11) 93456-7890', '@anakowalski', 'blue'),
  ('Lucia Ferreira', '(11) 97890-1234', '@luferreira', 'amber');

-- Insere agendamentos de exemplo (sem client_id para simplificar)
insert into appointments (client_name, date, time, duration, value, style, body_area, status, color) values
  ('Mariana Silva', current_date, '09:00', 3, 900, 'Floral', 'Braço', 'confirmed', 'purple'),
  ('Pedro Alves', current_date + 1, '12:00', 4, 1200, 'Blackwork', 'Costas', 'pending', 'coral'),
  ('Carlos Mendes', current_date + 2, '09:00', 2, 600, 'Geométrico', 'Antebraço', 'confirmed', 'teal'),
  ('Ana Kowalski', current_date + 2, '15:00', 3, 900, 'Aquarela', 'Ombro', 'confirmed', 'purple'),
  ('Lucia Ferreira', current_date + 4, '09:00', 2, 600, 'Old School', 'Perna', 'pending', 'amber');
