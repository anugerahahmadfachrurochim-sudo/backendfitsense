INSERT INTO app_text (
    id, text_key, page, locale, value, sort_order, version, is_active, created_at, updated_at
) VALUES
    ('app-text-id-settings.notifications_empty', 'settings.notifications_empty', 'settings', 'id', 'Belum ada notifikasi', 900, 'app-text-v1', TRUE, NOW(), NOW()),
    ('app-text-en-settings.notifications_empty', 'settings.notifications_empty', 'settings', 'en', 'No notifications yet', 900, 'app-text-v1', TRUE, NOW(), NOW()),
    ('app-text-id-settings.notifications_empty_message', 'settings.notifications_empty_message', 'settings', 'id', 'Notifikasi baru akan muncul di sini.', 901, 'app-text-v1', TRUE, NOW(), NOW()),
    ('app-text-en-settings.notifications_empty_message', 'settings.notifications_empty_message', 'settings', 'en', 'New notifications will appear here.', 901, 'app-text-v1', TRUE, NOW(), NOW()),
    ('app-text-id-settings.notifications_mark_all_read', 'settings.notifications_mark_all_read', 'settings', 'id', 'Tandai semua dibaca', 902, 'app-text-v1', TRUE, NOW(), NOW()),
    ('app-text-en-settings.notifications_mark_all_read', 'settings.notifications_mark_all_read', 'settings', 'en', 'Mark all as read', 902, 'app-text-v1', TRUE, NOW(), NOW()),
    ('app-text-id-settings.notifications_detail', 'settings.notifications_detail', 'settings', 'id', 'Detail notifikasi', 903, 'app-text-v1', TRUE, NOW(), NOW()),
    ('app-text-en-settings.notifications_detail', 'settings.notifications_detail', 'settings', 'en', 'Notification detail', 903, 'app-text-v1', TRUE, NOW(), NOW()),
    ('app-text-id-settings.notifications_delete', 'settings.notifications_delete', 'settings', 'id', 'Hapus notifikasi', 904, 'app-text-v1', TRUE, NOW(), NOW()),
    ('app-text-en-settings.notifications_delete', 'settings.notifications_delete', 'settings', 'en', 'Delete notification', 904, 'app-text-v1', TRUE, NOW(), NOW()),
    ('app-text-id-settings.notifications_open', 'settings.notifications_open', 'settings', 'id', 'Buka halaman terkait', 905, 'app-text-v1', TRUE, NOW(), NOW()),
    ('app-text-en-settings.notifications_open', 'settings.notifications_open', 'settings', 'en', 'Open related page', 905, 'app-text-v1', TRUE, NOW(), NOW()),
    ('app-text-id-settings.notifications_unavailable', 'settings.notifications_unavailable', 'settings', 'id', 'Halaman tujuan tidak tersedia.', 906, 'app-text-v1', TRUE, NOW(), NOW()),
    ('app-text-en-settings.notifications_unavailable', 'settings.notifications_unavailable', 'settings', 'en', 'The destination page is not available.', 906, 'app-text-v1', TRUE, NOW(), NOW()),
    ('app-text-id-settings.notifications_read', 'settings.notifications_read', 'settings', 'id', 'Sudah dibaca', 907, 'app-text-v1', TRUE, NOW(), NOW()),
    ('app-text-en-settings.notifications_read', 'settings.notifications_read', 'settings', 'en', 'Read', 907, 'app-text-v1', TRUE, NOW(), NOW()),
    ('app-text-id-settings.notifications_unread', 'settings.notifications_unread', 'settings', 'id', 'Belum dibaca', 908, 'app-text-v1', TRUE, NOW(), NOW()),
    ('app-text-en-settings.notifications_unread', 'settings.notifications_unread', 'settings', 'en', 'Unread', 908, 'app-text-v1', TRUE, NOW(), NOW()),
    ('app-text-id-settings.notifications_deleted', 'settings.notifications_deleted', 'settings', 'id', 'Notifikasi dihapus.', 909, 'app-text-v1', TRUE, NOW(), NOW()),
    ('app-text-en-settings.notifications_deleted', 'settings.notifications_deleted', 'settings', 'en', 'Notification deleted.', 909, 'app-text-v1', TRUE, NOW(), NOW())
ON CONFLICT (text_key, locale) DO UPDATE SET
    value = EXCLUDED.value,
    sort_order = EXCLUDED.sort_order,
    is_active = TRUE,
    updated_at = NOW();
