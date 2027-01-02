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

  roundcube::plugin { 'roundcube/rcsample':
    ensure => 'v0.2.3',
  }
}
