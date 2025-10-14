class ArithmeticCalculator

    def self.add(n1, n2)
        result = n1 + n2
    end

    def self.subtraction(n1, n2)
        result = n1 - n2
    end 

    def self.multiply(n1, n2)
        result = n1 * n2
    end 

    def self.divide(n1, n2) #handling division by zero to avoid crashes and return a readable message
        # a message if dividing by zero 
        return 'Error: division by zero' if n2 == 0
        n1.to_f / n2.to_f
    end 
end