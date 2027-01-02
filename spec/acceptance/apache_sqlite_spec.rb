require 'spec_helper_acceptance'

describe 'Apache + SQLite (1.6.x)' do
  it_behaves_like 'the example', 'apache_sqlite_1.6.pp' do
    describe curl_command('http://localhost') do
      its(:response_code) { is_expected.to eq(200) }
      its(:body) { is_expected.to contain('Welcome to Roundcube Webmail') }
    end
  end
end

describe 'Apache + SQLite (1.7.x)' do
  it_behaves_like 'the example', 'apache_sqlite_1.7.pp' do
    describe curl_command('http://localhost') do
      its(:response_code) { is_expected.to eq(200) }
      its(:body) { is_expected.to contain('Welcome to Roundcube Webmail') }
    end
  end
end
