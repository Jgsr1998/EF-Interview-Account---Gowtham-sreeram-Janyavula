class SyncListingsJob < ApplicationJob
  queue_as :default

  def perform
    ListingImporter.call
    HubspotSyncService.call
  end
end
