<!--stratified-action
{
  "created": 1793047506,
  "edges": [
    {
      "dst": "settings-ui",
      "reason": "reciprocal of settings-ui accomplished-by impl-dial8-macos-views-authentication-signinview-swift",
      "type": "serves"
    }
  ],
  "impl_path": "dial8 MacOS/Views/Authentication/SignInView.swift",
  "is_bead": true,
  "name": "impl-dial8-macos-views-authentication-signinview-swift",
  "node_type": "impl",
  "origin": "ingest",
  "realized_at": "0.15.0",
  "realized_fp": "1792961450:5912",
  "status": "drafting",
  "stratum": "implementation",
  "uid": "n0091",
  "version": 1
}
-->

The sign-in screen: a GeometryReader layout with the "Get started with Dial8" headline, a white "Continue with Google" button that grabs the first app window and calls [[impl-dial8-macos-services-authenticationmanager-swift|flow]].signInWithGoogle(presentationAnchor:), and a disabled state driven by `authManager.isAuthenticated`. A commented-out Apple sign-in button records the intended future provider, and the caption block links the privacy policy in the browser. It is the first surface [[impl-dial8-macos-views-onboardingview-swift|flow]] shows, and it carries no persistence of its own — all account state lives in the manager behind the environment object.
