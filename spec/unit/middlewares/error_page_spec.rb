# encoding: utf-8

require 'spec_helper'

require 'rack/mock'
require 'locomotive/steam'
require_relative '../../../lib/locomotive/wagon/middlewares/error_page'

describe Locomotive::Wagon::Middlewares::ErrorPage do

  let(:app)        { ->(env) { raise 'Liquid broke' } }
  let(:middleware) { described_class.new(app) }

  subject { middleware.call(Rack::MockRequest.env_for('/')) }

  before { allow(Locomotive::Common::Logger).to receive(:info) }

  it 'renders the error page with a 500, so a broken page does not look fine' do
    status, _headers, body = subject
    expect(status).to eq 500
    expect(body.join).to include 'Wagon - Rendering error', 'Liquid broke'
  end

end
