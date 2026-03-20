class HubspotSyncService
  def self.call
    token = ENV['HUBSPOT_API_KEY']

    if token.blank?
      puts "HUBSPOT_API_KEY missing"
      return
    end

    client = Hubspot::Client.new(access_token: token)

    puts "Total Listings: #{Listing.count}"

    Listing.find_each do |listing|
      next if listing.hubspot_deal_id.present?

      begin
        puts "Processing Listing #{listing.listing_number} (status: #{listing.status})"

        deal = client.crm.deals.basic_api.create(
            simple_public_object_input_for_create: {
                properties: {
                    "dealname" => "Listing #{listing.listing_number}",
                    "amount" => listing.listing_price.to_s,
                    "closedate" => (Time.now + 30.days).to_i * 1000,
                    "description" => listing.summary
                }
            }
        )

        puts "Deal Created: #{deal.id}"

        listing.update!(hubspot_deal_id: deal.id)

      rescue => e
        puts "ERROR for #{listing.listing_number}: #{e.message}"
      end
    end
  end
end