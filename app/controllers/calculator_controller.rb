require 'arithmetic_calculator'

class CalculatorController < ApplicationController

    def calculate #renders the form to enter the numbers 
    end
    
    def sum 
        read_params
        @result = ArithmeticCalculator.add(@num1, @num2)
    end 

    def subtract
        read_params
        @result = ArithmeticCalculator.subtraction(@num1, @num2)
    end 

    def multiply
        read_params
        @result = ArithmeticCalculator.multiply(@num1, @num2)
    end 

    def divide
        read_params
        @result = ArithmeticCalculator.divide(@num1, @num2)
    end 

    private 
    
    # a helper to parse the parameters into numbers
    def read_params
        #saving the raw string values for display and numberic values for calculation 

        @num1_raw = params[:number1]
        @num2_raw = params[:number2]

        # converting to float for calculations 
        @num1 = @num1_raw.to_f
        @num2 = @num2_raw.to_f
    end
end

=begin

    # the user data is sent via the parameters 
    # :numer1 key contains the first number 
    # :number2 key contains the second number 
    # the numbers are entered as text
    # retrieve teh number submited by the user 
    def sum
    @num1 = params[:number1]
    @num2 = params[:number2]

    # we use the arithmetic_calculator.rb of the lib folder 

    @result = ArithmeticCalculator.add(@num1.to_i, @num2.to_i)
    end

=end 