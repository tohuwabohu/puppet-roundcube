package { [ 'cron', 'unzip' ]: }

class { 'php':
  extensions => {
    gd       => {},
    ldap     => {},
    mbstring => {},
    sqlite3  => {},
  }
}