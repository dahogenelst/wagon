# encoding: utf-8

require File.dirname(__FILE__) + '/../integration_helper'

require 'locomotive/wagon'
require 'locomotive/wagon/cli'
require 'locomotive/wagon/generators/site'

describe 'Locomotive::Wagon::Generators::Site::Blank' do

  let(:path)    { File.expand_path('../../tmp', __dir__) }
  let(:gemfile) { File.read(File.join(path, 'new_site', 'Gemfile')) }

  before do
    FileUtils.mkdir_p(path)
    Locomotive::Wagon.init(Locomotive::Wagon::Generators::Site.get(:blank).klass, ['new_site', path, '-s'], {})
  end

  after { FileUtils.rm_rf(File.join(path, 'new_site')) }

  # the fork is not on rubygems.org: the site runs the gems of the release it was generated with, from GitHub
  it 'pins Wagon and its gems to the tags of their releases' do
    expect(gemfile).to include "gem 'locomotivecms_wagon',  github: 'dahogenelst/wagon',  tag: 'v#{Locomotive::Wagon::VERSION}'"
    expect(gemfile).to include "gem 'locomotivecms_steam',  github: 'dahogenelst/steam',  tag: 'v#{Locomotive::Steam::VERSION}'"
    expect(gemfile).to include "gem 'locomotivecms_coal',   github: 'dahogenelst/coal',   tag: 'v#{Locomotive::Coal::VERSION}'"
    expect(gemfile).to include "gem 'locomotivecms_common', github: 'dahogenelst/common', tag: 'v#{Locomotive::Common::VERSION}'"
  end

end
