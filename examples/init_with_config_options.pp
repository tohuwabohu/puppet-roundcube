node default {
  file {
    [
      '/opt',
      '/var/cache/puppet',
      '/var/cache/puppet/archives',
      '/var/www',
    ]:
      ensure => directory,
  }

  class { 'roundcube':
    imap_host    => 'ssl://localhost',
    imap_port    => 993,
    des_key      => 'beefbeefbeefbeefbeefbeef',
    options_hash => {
      'language'    => 'en_US', # override auto-detection
      'support_url' => 'http://example.com/helpdesk',
    },
  }
}
