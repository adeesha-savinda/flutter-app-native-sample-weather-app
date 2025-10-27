# Weather App
This Flutter application serves as a reference implementation for the Asgardeo [App-Native Authentication](https://wso2.com/asgardeo/docs/references/app-native-authentication/). This authentication feature is also available in WSO2 Identity Server.

The API enables the seamless integration of an Identity Provider (IDP) directly into native applications. This allows for the implementation of advanced security and user experience features, such as Multi-Factor Authentication (MFA), Single Sign-On (SSO), and social logins.

This application is built using Flutter and implements the BLoC state management pattern. It interfaces with the OpenWeather API to retrieve and present current weather information to the user.

![High-Level Architecture](images/high_level_architecture.png)

## Getting Started
Follow these instructions to set up and run the application.

**Prerequisites**

You must have an active [Asgardeo](https://wso2.com/asgardeo/) organization. You can [try it free](https://asgardeo.io/signup?visitor_id=68f498827c89f2.19024448&utm_source=site&utm_medium=organic). Else, you can [download WSO2 Identity Server](https://wso2.com/identity-server/) and set it up for free as well.

An API Key from [Open Weather](https://openweathermap.org/api) needs to be obtained.

### 1. Creating Application in Asgardeo
To interface with Asgardeo, you must first register your application.

> **Disclaimer:** This application currently supports "Username & Password" and "Email OTP" authenticators only. The rest of the authenticators will be added progressively.

1. On the menu to your left hand click **Applications**
2. Click on **+ New Application** to create a new application
3. Select **Mobile Application** from the list
4. Add a suitable name such as **Flutter Weather App** and provide a redirect URI such as **myapp://auth**
5. Mark **Client Id, Redirect URI, and Discovery URI** as you need them later
6. Go to **Advanced** > and tick **Enable app-native authentication API** and make sure to click **Update** at the bottom
7. Configure the **Login Flow** to be **Username & Password** as first factor and **Email OTP** as the second factor.

Create a new application in Asgardeo
![Create a new application in Asgardeo](images/1_2_create_app.png)

Create Mobile App
![Create Mobile App](images/3_create_mobile_app.png)

Add mobile app details
![Mobile App Details](images/4_mobile_app_details.png)

App Configs
![App Configs](images/5_app_configs.png)

Enable App-Native API
![Enable App-Native API](images/6_enable_app_native.png)

Configure Login Flow
![Configure Login Flow](images/7_login_flow.png)

### 2. Configure Environment Variables
Create a `.env` file in the root of the project. Copy the contents of the `.env.example` file (if one exists) or add the following keys.

``` 
# Open Weather API Configs
OPENWEATHER_API_URL=https://api.openweathermap.org/data/2.5/weather
OPENWEATHER_API_KEY=<YOUR-OPEN-WEATHER-API-KEY>

# IDP Configurations
IDP_URL=https://api.asgardeo.io/t/<YOUR-ORG>
CLIENT_ID=YOUR-CLIENT-ID
REDIRECT_URI=MY-APP://AUTH
SCOPE=openid
```
