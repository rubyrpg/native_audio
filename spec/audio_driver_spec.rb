require_relative 'spec_helper'

RSpec.describe NativeAudio do
  describe '.audio_driver' do
    it 'resolves the backend once instead of re-reading the environment on every call' do
      driver = NativeAudio.audio_driver

      allow(ENV).to receive(:[]).and_call_original
      allow(ENV).to receive(:[]).with('DUMMY_AUDIO_BACKEND').and_return('true')

      3.times { expect(NativeAudio.audio_driver).to equal(driver) }
      expect(ENV).not_to have_received(:[]).with('DUMMY_AUDIO_BACKEND')
    end
  end
end
