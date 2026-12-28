-- One tenant with an owner and an upload token, as a set-up instance has them.
insert into tenants (id, slug, display_name, is_active) values ('00000000-0000-0000-0000-0000000000a1', 'acme', 'Acme', true);
insert into subjects (id, name) values ('00000000-0000-0000-0000-0000000000b1', 'Owner');
insert into passkey_credentials (id, subject_id, credential_id, public_key, sign_count, transports, created_at)
  values (gen_random_uuid(), '00000000-0000-0000-0000-0000000000b1', '\x01', '\x01', 0, '{}', now());
insert into tenant_roles (id, tenant_id, name, slug, permissions, is_system)
  values ('00000000-0000-0000-0000-0000000000c1', '00000000-0000-0000-0000-0000000000a1', 'Owner', 'owner', '["*"]', true);
insert into tenant_members (id, tenant_id, subject_id)
  values ('00000000-0000-0000-0000-0000000000d1', '00000000-0000-0000-0000-0000000000a1', '00000000-0000-0000-0000-0000000000b1');
insert into tenant_member_roles (id, tenant_member_id, tenant_role_id)
  values (gen_random_uuid(), '00000000-0000-0000-0000-0000000000d1', '00000000-0000-0000-0000-0000000000c1');
insert into oauth_grants (id, tenant_id, subject_id, grant_type, scopes, token_hash)
  values (gen_random_uuid(), '00000000-0000-0000-0000-0000000000a1', '00000000-0000-0000-0000-0000000000b1', 'direct',
    '{glucose.readwrite}', encode(sha256('noc_test'), 'hex'));
