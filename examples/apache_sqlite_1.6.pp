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

  class { 'apache':
    mpm_module => 'prefork',
    docroot    => '/var/www/roundcubemail',
  }

  class { 'apache::mod::php': }

  class { 'php': }

  class { 'roundcube':
    db_dsn => 'sqlite:////tmp/roundcube.db?mode=0646',
  }
}
