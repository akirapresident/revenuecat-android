# OAuth Client Registration Request - Email Template

**To:** support@revenuecat.com  
**Subject:** OAuth Client Registration Request for Mobile Application

---

Hello RevenueCat Support Team,

I hope this message finds you well. I am reaching out to request OAuth client registration for a mobile application I am developing.

## Background

I am building a Flutter mobile application for iOS and Android that allows developers to monitor and track their RevenueCat subscriptions and metrics directly from their mobile devices. Currently, there is no dedicated, well-designed Android application available for this purpose, which is why I decided to create one.

## Application Details

- **Application Name:** RevenueCat Mobile App
- **Platform:** Flutter (iOS and Android)
- **Purpose:** 
  - Monitor subscriptions and metrics across all projects
  - Track revenue, active subscriptions, trials, and other key metrics
  - Create widgets and provide quick access to subscription data
  - Offer a native mobile experience for RevenueCat dashboard functionality

## OAuth Client Information

- **Client Name:** RevenueCat Mobile App
- **Client URI:** https://github.com/akirapresident/revenuecat-android
- **Redirect URIs:**
  - `revenuecatmobile://oauth/callback`
- **Client Type:** Public (native mobile application)
- **Requested Scopes:**
  - `project_configuration:projects:read`
  - `project_configuration:apps:read`
  - `customer_information:purchases:read`
  - `customer_information:subscriptions:read`
  - `charts_metrics:overview:read`

## Why OAuth Access is Needed

I require OAuth 2.0 access because:

1. **Multi-Project Access:** API keys are project-specific, but my application needs to access all projects associated with a user's account. OAuth tokens provide developer-level access across all projects.

2. **Better User Experience:** OAuth allows users to authenticate once and access all their projects seamlessly, without needing to manage multiple API keys.

3. **Security:** OAuth provides a more secure authentication method with token expiration and refresh capabilities, which is essential for a mobile application.

4. **Feature Requirements:** To provide features like widgets, push notifications, and comprehensive project overviews, I need access to all projects a user has access to, which is only possible through OAuth tokens.

## Implementation Plan

I plan to implement the Authorization Code flow with PKCE (Proof Key for Code Exchange) as required for public clients. The application will:

- Use a WebView for the OAuth authorization flow
- Securely store only access tokens (never credentials)
- Implement automatic token refresh
- Follow all OAuth 2.0 best practices

## Additional Information

This application is intended to be open-source and will help the RevenueCat community by providing a native mobile experience for subscription management. I believe this will be valuable for developers who want to monitor their subscriptions on the go.

I would be happy to provide any additional information or documentation you may need. Thank you for your time and consideration.

Best regards,  
[Your Name]

---

**Note:** Replace `[Your Name]` with your actual name before sending.

