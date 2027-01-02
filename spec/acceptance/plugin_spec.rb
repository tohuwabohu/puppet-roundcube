require 'spec_helper_acceptance'

describe 'roundcube::plugin' do
  it_behaves_like 'the example', 'plugin.pp' do
    describe file('/var/www/roundcubemail/plugins/password/config.inc.php') do
      it { should be_file }
      it { should be_owned_by 'www-data' }
      it { should be_grouped_into 'www-data' }
      it { should be_mode 440 }
    end

    describe file('/var/www/roundcubemail/config/config.inc.php') do
      its(:content) { should match /^\s*'password',$/ }
    end

    describe command('php -l /var/www/roundcubemail/config/config.inc.php') do
      its(:stdout) { should match /No syntax errors/ }
    end
  end

  it_behaves_like 'the example', 'plugin_with_options.pp' do
    describe file('/var/www/roundcubemail/plugins/password/config.inc.php') do
      its(:content) { should match /^\$config\['password_minimum_length'\] = 16;$/ }
    end

    describe command('php -l /var/www/roundcubemail/config/config.inc.php') do
      its(:stdout) { should match /No syntax errors/ }
    end
  end

  it_behaves_like 'the example', 'plugin_with_template.pp' do
    describe file('/var/www/roundcubemail/plugins/password/config.inc.php') do
      its(:content) { should match /^\$config\['password_minimum_length'\] = 32;$/ }
    end

    describe command('php -l /var/www/roundcubemail/config/config.inc.php') do
      its(:stdout) { should match /No syntax errors/ }
    end
  end

  it_behaves_like 'the example', 'plugin_with_version.pp' do
    describe file('/var/www/roundcubemail/plugins/rcsample') do
      it { should be_directory }
    end

    describe file('/var/www/roundcubemail/plugins/rcsample/config.inc.php') do
      it { should be_file }
      it { should be_owned_by 'www-data' }
      it { should be_grouped_into 'www-data' }
      it { should be_mode 440 }
    end

    describe file('/var/www/roundcubemail/config/config.inc.php') do
      its(:content) { should match /^\s*'rcsample',$/ }
    end

    describe command('php -l /var/www/roundcubemail/config/config.inc.php') do
      its(:stdout) { should match /No syntax errors/ }
    end
  end
end
