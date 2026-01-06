# OAuth Client Registration Request - Email Template

**To:** support@revenuecat.com  
**Subject:** OAuth Client Registration Request

---

Hello,

I would like to request OAuth client registration for a mobile application I'm developing.

**Reason:** There is currently no good, decent Android application available to track RevenueCat subscriptions. I'm building a Flutter app (iOS and Android) that will allow developers to monitor their subscriptions, create widgets, and access their RevenueCat data on mobile devices.

**OAuth Client Information:**
- Client Name: RevenueCat Mobile App
- Client URI: https://github.com/akirapresident/revenuecat-android
- Redirect URIs: `revenuecatmobile://oauth/callback`
- Client Type: Public

**Requested Scopes:**
- `project_configuration:projects:read`
- `project_configuration:apps:read`
- `customer_information:purchases:read`
- `customer_information:subscriptions:read`
- `charts_metrics:overview:read`

I need OAuth access because API keys are project-specific, but my app needs to access all projects in a user's account. OAuth tokens will provide the developer-level access I need.

Please let me know if you need any additional information.

Thank you,
[Your Name]

