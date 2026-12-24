# encoding: utf-8

require 'spec_helper'

require 'locomotive/steam'
require 'locomotive/wagon/decorators/concerns/to_hash_concern'
require 'locomotive/wagon/decorators/concerns/persist_assets_concern'
require 'locomotive/wagon/decorators/content_entry_decorator'

describe Locomotive::Wagon::ContentEntryDecorator do

  let(:content_type)  { instance_double('ContentType', fields: fields) }
  let(:entry)         { instance_double('ContentEntry', attributes.merge(content_type: content_type, localized_attributes: [])) }
  let(:decorator)     { described_class.new(entry, 'en', '.') }

  before { Chronic.time_class = Time.zone }

  before do
    allow(decorator).to receive(:_slug).and_return('sample')
    allow(decorator).to receive(:seo_title).and_return('my content entry')
    allow(decorator).to receive(:meta_keywords).and_return('test')
    allow(decorator).to receive(:meta_description).and_return('Lorem ipsum')
    allow(decorator).to receive(:_visible).and_return(visible)
  end

  let(:visible) { true }

  describe '#to_hash' do

    describe 'no field' do

      let(:fields)      { instance_double('Fields', by_name: nil, no_associations: []) }
      let(:attributes)  { {} }

      subject { decorator.to_hash }

      it { is_expected.to eq({}) }

    end

    describe 'string field' do

      let(:field)       { instance_double('Field', name: 'title', type: 'string') }
      let(:fields)      { instance_double('Fields', by_name: field, no_associations: [field]) }
      let(:attributes)  { { title: 'Hello world' } }

      subject { decorator.to_hash }

      it { is_expected.to eq({ _slug: 'sample', _visible: true, title: 'Hello world', seo_title: 'my content entry', meta_keywords: 'test', meta_description: 'Lorem ipsum' }) }

    end

    describe 'a hidden entry' do

      let(:field)       { instance_double('Field', name: 'title', type: 'string') }
      let(:fields)      { instance_double('Fields', by_name: field, no_associations: [field]) }
      let(:attributes)  { { title: 'Draft' } }
      let(:visible)     { false }

      subject { decorator.to_hash }

      it 'stays hidden in the back-office' do
        expect(subject[:_visible]).to eq false
      end

    end

    describe 'text field' do

      let(:field)         { instance_double('Field', name: 'body', type: 'text') }
      let(:fields)        { instance_double('Fields', by_name: field, no_associations: [field]) }
      let(:attributes)    { { body: 'Hello world ! http://domain.tld/samples/foo.png ! <img src="/samples/bar.png" /> <div style="background: url(/samples/42.png);"/>' } }
      let(:asset_pusher)  { SimpleAssetPusher.new }

      before { allow(decorator).to receive(:__content_assets_pusher__).and_return(asset_pusher) }

      subject { decorator.to_hash }

      it 'only replaces assets wrapped by a double quotes' do
        is_expected.to eq({ _slug: 'sample', _visible: true, seo_title: 'my content entry', meta_keywords: 'test', meta_description: 'Lorem ipsum', body: 'Hello world ! http://domain.tld/samples/foo.png ! <img src="done" /> <div style="background: url(done);"/>' })
        expect(asset_pusher.assets).to eq(['/samples/bar.png', '/samples/42.png'])
      end

      context 'a file name with dots inside (an uploaded file named after a sentence)' do

        let(:attributes) { { body: '<img src="/samples/assets/in_het_bloed._LDL-cholesterol.-ok.jpg" /> <img src="/samples/assets/had....jpg" /> See /samples/a.pdf.' } }

        it 'replaces the whole path, without the period that ends a sentence' do
          expect(subject[:body]).to eq '<img src="done" /> <img src="done" /> See done.'
          expect(asset_pusher.assets).to eq(['/samples/assets/in_het_bloed._LDL-cholesterol.-ok.jpg', '/samples/assets/had....jpg', '/samples/a.pdf'])
        end

      end

    end

    describe 'date field' do

      let(:field)       { instance_double('Field', name: 'posted_at', type: 'date') }
      let(:fields)      { instance_double('Fields', by_name: field, no_associations: [field]) }
      let(:attributes)  { { posted_at: Chronic.parse('2015-09-26').to_date } }

      subject { decorator.to_hash }

      it { is_expected.to eq({ _slug: 'sample', _visible: true, seo_title: 'my content entry', meta_keywords: 'test', meta_description: 'Lorem ipsum', posted_at: '2015-09-26' }) }

      context 'nil field' do
        let(:attributes)  { { posted_at: nil } }
        it { is_expected.to eq({}) }
      end

    end

    describe 'date time field' do

      let(:field)       { instance_double('Field', name: 'posted_at', type: 'date_time') }
      let(:fields)      { instance_double('Fields', by_name: field, no_associations: [field]) }
      let(:attributes)  { { posted_at: Chronic.parse('2015-11-11 18:00:00').to_datetime } }

      subject { decorator.to_hash }

      it { is_expected.to eq({ _slug: 'sample', _visible: true, seo_title: 'my content entry', meta_keywords: 'test', meta_description: 'Lorem ipsum', posted_at: '2015-11-11T17:00:00Z' }) }

      context 'nil field' do
        let(:attributes)  { { posted_at: nil } }
        it { is_expected.to eq({}) }
      end

    end

  end

  class SimpleAssetPusher
    attr_reader :assets
    def persist(asset); (@assets ||= []).push(asset); 'done'; end
  end

end
