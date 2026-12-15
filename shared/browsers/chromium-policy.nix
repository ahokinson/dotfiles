/**
  Return the managed Chromium policy as an attribute set. Keys and value types
  must work both in NixOS managed JSON and in the per-user macOS preferences
  plist.

  Browser sign-in and network prediction are disabled. DNS resolution stays
  with the operating system.
*/
{
  "SyncDisabled" = true;
  "BrowserSignin" = 0;
  "SigninInterceptionEnabled" = false;
  "BrowserGuestModeEnabled" = false;
  "BrowserAddPersonEnabled" = false;

  "MetricsReportingEnabled" = false;
  "UrlKeyedAnonymizedDataCollectionEnabled" = false;
  "CloudReportingEnabled" = false;

  "SafeBrowsingProtectionLevel" = 1;

  "AutofillAddressEnabled" = false;
  "AutofillCreditCardEnabled" = false;
  "PaymentMethodQueryEnabled" = false;
  "PasswordManagerEnabled" = false;
  "ImportAutofillFormData" = false;
  "PasswordLeakDetectionEnabled" = false;

  "SpellCheckServiceEnabled" = false;

  "PromotionsEnabled" = false;
  "DefaultBrowserSettingEnabled" = false;
  "NTPContentSuggestionsEnabled" = false;

  "AlternateErrorPagesEnabled" = false;
  "SearchSuggestEnabled" = false;
  "NetworkPredictionOptions" = 2;
  "BackgroundModeEnabled" = false;
  "AllowDeletingBrowserHistory" = true;

  "TranslateEnabled" = false;
  "BrowserNetworkTimeQueriesEnabled" = false;
  "DnsOverHttpsMode" = "off";

  "GenAiDefaultSettings" = 2;
  "AIModeSettings" = 1;
  "ThirdPartyAiChatSettings" = 1;

  "ExtensionSettings" = {
    "ddkjiahejlhfcafbddmgiahcphecmpfh" = {
      installation_mode = "force_installed";
      update_url = "https://clients2.google.com/service/update2/crx";
    };
  };
}
