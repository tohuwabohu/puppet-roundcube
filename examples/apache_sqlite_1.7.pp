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
    version  => '1.7.1',
    checksum => '1e0382bcefd627ab0b6285d3181ddfba5b444fdcf6d49f33f5ea15fbf97864ef',
    db_dsn   => 'sqlite:////tmp/roundcube.db?mode=0646',
  }
}
