class EmpireApiService
    include HTTParty
    base_uri 'https://api.empireflippers.com/api/v1'

    def fetch_listings
        res = self.class.get('/listings/list')

        if res.success?
            JSON.parse(res.body)
        else
            Rails.logger.error("API Error: #{res.code}")
            { "data" => [] }
        end
    end
end