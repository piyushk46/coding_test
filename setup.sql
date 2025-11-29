DROP TABLE IF EXISTS public.users;

-- Create users table
CREATE TABLE public.users (
    id serial4 NOT NULL,
    "name" varchar NOT NULL,
    age int4 NOT NULL,
    address jsonb NULL,
    additional_info jsonb NULL,
    CONSTRAINT users_pkey PRIMARY KEY (id)
);

-- Create indexes for better performance
CREATE INDEX IF NOT EXISTS idx_users_age ON public.users(age);
CREATE INDEX IF NOT EXISTS idx_users_address ON public.users USING gin(address);
CREATE INDEX IF NOT EXISTS idx_users_additional_info ON public.users USING gin(additional_info);

-- Add comments for documentation
COMMENT ON TABLE public.users IS 'Stores user data imported from CSV files';
COMMENT ON COLUMN public.users.name IS 'Full name (firstName + lastName)';
COMMENT ON COLUMN public.users.age IS 'User age in years';
COMMENT ON COLUMN public.users.address IS 'Address information stored as JSONB';
COMMENT ON COLUMN public.users.additional_info IS 'Additional fields from CSV stored as JSONB';
SELECT 'Database setup completed successfully!' as status;