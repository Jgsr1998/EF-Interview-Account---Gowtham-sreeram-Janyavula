class ListingImporter

    def self.call
        data = EmpireApiService.new.fetch_listings

        listings = data.dig('data', 'listings') || []

        listings.each do |listing|
            Listing.find_or_initialize_by(listing_number: listing['listing_number']).update(
                listing_price: listing['listing_price'],
                summary: listing['summary'],
                status: listing['status']
            )
        end
    end

end