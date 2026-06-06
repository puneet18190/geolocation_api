module Providers
  class BaseProvider
    def fetch(_query)
      raise NotImplementedError
    end
  end
end
