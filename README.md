# Stedi Healthcare Eligibility – Swift SDK

A **Swift SDK** for [Stedi’s Healthcare Eligibility API](https://www.stedi.com/docs/api-reference/post-healthcare-eligibility): real-time 270/271 eligibility checks in JSON, with typed request/response models and async/await.

Use it in iOS/macOS apps (e.g. Xcode) to verify patient coverage, benefits, and cost-sharing without building HTTP calls by hand.

> **Note:** This is a **community-maintained SDK** and is not officially supported by Stedi. For official docs and API keys, see [Stedi Healthcare](https://www.stedi.com/docs/healthcare) and [Stedi API Reference](https://www.stedi.com/docs/api-reference).

---

## Features

- **Typed API** – `EligibilityCheckRequestContent` and `EligibilityCheckResponseContent` with `Codable` for JSON.
- **Async/await** – `StediClient.checkEligibility(_:xForwardedFor:)` returns the response or throws `StediError`.
- **Auth** – API key in the `Authorization` header (raw value, per [Stedi docs](https://www.stedi.com/docs/api-reference/index#passing-the-api-key)).
- **Configurable** – Optional custom base URL and `URLSession` (e.g. timeouts, pinning).
- **Swift Package** – Add as a local or remote dependency in Xcode.

---

## Requirements

- Swift 5.9+
- iOS 15+ / macOS 12+

---

## Adding the package in Xcode

1. **File → Add Package Dependencies…**
2. **If this repo is local:**  
   - Click **Add Local…** and select the `stedi-swift` folder (the one that contains `Package.swift`).  
   - Or add the package by **URL** if you push this to a Git repo:  
     `https://github.com/YourOrg/stedi-swift` (or your repo URL).
3. Add the **StediHealthcareEligibility** library to your app target.

---

## Usage

1. Create a client with your [Stedi API key](https://portal.stedi.com/app/settings/api-keys):

```swift
import StediHealthcareEligibility

let client = StediClient(apiKey: "YOUR_STEDI_API_KEY")
```

2. Build the request (provider, subscriber, payer ID required):

```swift
let provider = Provider(
    npi: "1999999984",
    organizationName: "ACME Health Services"
)

let subscriber = RequestSubscriber(
    dateOfBirth: "19900101",
    firstName: "Jane",
    lastName: "Doe",
    memberId: "123456789"
)

let request = EligibilityCheckRequestContent(
    provider: provider,
    subscriber: subscriber,
    tradingPartnerServiceId: "AHS",
    encounter: Encounter(serviceTypeCodes: ["30"])
)
```

3. Call the API and handle the response:

```swift
do {
    let response = try await client.checkEligibility(request)

    if let errors = response.errors, !errors.isEmpty {
        for e in errors {
            print("Error: \(e.code ?? "") – \(e.description ?? "")")
        }
        return
    }

    if let benefits = response.benefitsInformation {
        for b in benefits {
            print("Benefit: \(b.name ?? "") – code \(b.code ?? "")")
        }
    }

    if let plan = response.planInformation {
        print("Plan: \(plan.planNumber ?? ""), Group: \(plan.groupNumber ?? "")")
    }
} catch let error as StediError {
    print("Stedi error: \(error.localizedDescription)")
} catch {
    print("Error: \(error)")
}
```

---

## Service type codes (STC)

Common values for `Encounter.serviceTypeCodes`:

- `"30"` – Health Benefit Plan Coverage (default if omitted).
- `"35"` – Dental Care (use for dental-only payers).

See [Stedi Service Type Codes](https://www.stedi.com/docs/healthcare/eligibility-stc-procedure-codes#full-stc-list).

---

## CMS and `X-Forwarded-For`

For [CMS traceability](https://www.stedi.com/docs/healthcare/send-eligibility-checks#cms-traceability-requirements) (e.g. from November 2025), pass the upstream IP list:

```swift
let response = try await client.checkEligibility(request, xForwardedFor: "203.0.113.50, 198.51.100.1")
```

---

## Error handling

- **`StediError.invalidConfiguration`** – Invalid base URL or path.
- **`StediError.transport(Error)`** – Network failure (e.g. no connection, timeout).
- **`StediError.httpStatus(Int, Data?)`** – Non-2xx response (e.g. 403 invalid key, 429 throttling).
- **`StediError.decoding(Error)`** – Response body could not be decoded.

Payer-level rejections (AAA errors) are in `EligibilityCheckResponseContent.errors`, not thrown.

---

## Project layout

```
stedi-swift/
├── Package.swift
├── README.md
└── Sources/
    └── StediHealthcareEligibility/
        ├── StediHealthcareEligibility.swift
        ├── StediClient.swift
        ├── StediError.swift
        └── Models/
            ├── RequestModels.swift   # Provider, RequestSubscriber, Encounter, etc.
            └── ResponseModels.swift   # EligibilityCheckResponseContent, BenefitsInformation, etc.
```

---

## References

- [Stedi Healthcare Eligibility – Real-Time Check (JSON)](https://www.stedi.com/docs/api-reference/post-healthcare-eligibility)
- [Stedi Authentication](https://www.stedi.com/docs/api-reference/index#authentication)
- [Stedi OpenAPI (healthcare)](https://github.com/Stedi/openApi/blob/main/healthcare.json)
- [Rust equivalent: stedi-rs](https://docs.rs/stedi-rs/latest/stedi_rs/) (same API, different language)

---

## License

Use and adapt as needed for your project. Stedi’s API and docs are subject to [Stedi’s terms](https://www.stedi.com/legal/terms-of-service).
