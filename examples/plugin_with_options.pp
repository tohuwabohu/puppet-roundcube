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
    options_hash => {
      'password_minimum_length'   => 16,
      'password_require_nonalpha' => true,
      'password_force_new_user'   => true,
    },
  }
}
