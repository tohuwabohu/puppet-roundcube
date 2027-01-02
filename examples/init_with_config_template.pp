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
    config_file_template => 'roundcube/config/options.php.erb',
    options_hash         => {
      'support_url' => 'http://example.com/',
    },
  }
}
