class HomeController < ApplicationController
  def index
    require "net/http"
    require 'json'
    @url = "https://www.airnowapi.org/aq/observation/zipCode/current/?format=application/json&zipCode=30677&distance=25&API_KEY=50DB9DD3-D070-431A-A129-AD2E3F975EF3"
    @uri = URI.parse(@url)
    @response = Net::HTTP.get_response(@uri)
    @output = JSON.parse(@response.body)

    #check for empty result
    if @output.empty?
      @final_output = "Error"
    else
      @final_output =  @output[0]["AQI"]
    end
    if @final_output == "Error"
      @api_color = "gray"
    elsif @final_output <= 50
      @api_color = "green"
      @api_description = "Good (0 - 50) - Air quality is satisfactory, and air pollution poses little or no risk."
    elsif @final_output >= 50 and @final_output <= 100
      @api_color = "yellow"
      @api_description = "Moderate (51 - 100) - Air quality is acceptable. However, there may be a risk for some people, particularly those who are unusually sensitive to air pollution."
    elsif @final_output >= 101 and @final_output <= 150
      @api_color = "orange"
      @api_description = "Unhealthy for Sensitive Groups (101 - 150) - Members of sensitive groups may experience health effects. The general public is less likely to be affected."
    elsif @final_output >= 151 and @final_output <= 200
      @api_color = "red"
      @api_description = "Unhealthy (151 - 200) - Some members of the general public may experience health effects; members of sensitive groups may experience more serious health effects."
    elsif @final_output >= 201 and @final_output <= 300
      @api_color = "purple"
      @api_description = "Very Unhealthy (201 - 300) - Health alert: The risk of health effects is increased for everyone."
    elsif @final_output >= 301 and @final_output <= 500
      @api_color = "maroon"
      @api_description = "Hazardous (301 - higher) - Health warning of emergency conditions: everyone is more likely to be affected."
    end
  end

  def zipcode
    @zip_query = params[:zipcode]

    if params[:zipcode] == ""
      @zip_query = " Hey you forgot to enter a zip code."
    elsif params[:zipcode] != ""
      require "net/http"
      require 'json'
      @url = "https://www.airnowapi.org/aq/observation/zipCode/current/?format=application/json&zipCode=" + @zip_query + "&distance=25&API_KEY=50DB9DD3-D070-431A-A129-AD2E3F975EF3"
      @uri = URI.parse(@url)
      @response = Net::HTTP.get_response(@uri)
      @output = JSON.parse(@response.body)

      #check for empty result
      if @output.empty?
        @final_output = "Error"
      else
        @final_output =  @output[0]["AQI"]
      end
      if @final_output == "Error"
        @api_color = "gray"
      elsif @final_output <= 50
        @api_color = "green"
        @api_description = "Good (0 - 50) - Air quality is satisfactory, and air pollution poses little or no risk."
      elsif @final_output >= 50 and @final_output <= 100
        @api_color = "yellow"
        @api_description = "Moderate (51 - 100) - Air quality is acceptable. However, there may be a risk for some people, particularly those who are unusually sensitive to air pollution."
      elsif @final_output >= 101 and @final_output <= 150
        @api_color = "orange"
        @api_description = "Unhealthy for Sensitive Groups (101 - 150) - Members of sensitive groups may experience health effects. The general public is less likely to be affected."
      elsif @final_output >= 151 and @final_output <= 200
        @api_color = "red"
        @api_description = "Unhealthy (151 - 200) - Some members of the general public may experience health effects; members of sensitive groups may experience more serious health effects."
      elsif @final_output >= 201 and @final_output <= 300
        @api_color = "purple"
        @api_description = "Very Unhealthy (201 - 300) - Health alert: The risk of health effects is increased for everyone."
      elsif @final_output >= 301 and @final_output <= 500
        @api_color = "maroon"
        @api_description = "Hazardous (301 - higher) - Health warning of emergency conditions: everyone is more likely to be affected."
      end
    end
    render :zipcode, status: 201
  end
end
