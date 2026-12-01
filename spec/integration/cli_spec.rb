# encoding: utf-8

require File.dirname(__FILE__) + '/integration_helper'
require 'locomotive/wagon/cli'
require 'open3'

describe Locomotive::Wagon::CLI do

  subject { capture(:stdout) { command } }

  describe '#version' do

    let(:command) { Locomotive::Wagon::CLI::Main.start(['version']) }
    it { is_expected.to include Locomotive::Wagon::VERSION }

  end

  # in a process of its own: this one has loaded YAML already, the wagon command did not
  describe 'generate snippet' do

    before { make_working_copy_of_site(:blog) }
    after  { remove_working_copy_of_site(:blog) }

    it 'reads the site config and creates the snippet' do
      path = working_copy_of_site(:blog)
      wagon = File.expand_path('../../bin/wagon', __dir__)
      _, err, status = Open3.capture3(RbConfig.ruby, wagon, 'generate', 'snippet', 'newsletter', '-p', path, stdin_data: '')

      expect(status).to be_success, err
      expect(File).to exist(File.join(path, 'app', 'views', 'snippets', 'newsletter.liquid'))
    end

  end

end
