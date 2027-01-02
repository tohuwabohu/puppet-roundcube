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

  class { 'roundcube': }

  roundcube::plugin { 'password':
    config_file_template => 'roundcube/config/options.php.erb',
    options_hash         => {
      'password_minimum_length'   => 32,
      'password_require_nonalpha' => true,
      'password_force_new_user'   => true,
    },
  }
}
