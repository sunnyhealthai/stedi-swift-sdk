// Request models for Stedi Healthcare Eligibility API (270/271 JSON).
// Matches Stedi OpenAPI schemas: EligibilityCheckRequestContent, Provider, RequestSubscriber, RequestDependent, Encounter.

import Foundation

// MARK: - Eligibility Check Request

/// Request body for a real-time 270/271 eligibility check in JSON format.
/// Required: `provider`, `subscriber`, `tradingPartnerServiceId`.
/// See: https://www.stedi.com/docs/api-reference/post-healthcare-eligibility
public struct EligibilityCheckRequestContent: Codable, Sendable {
    public var controlNumber: String?
    public var dependents: [RequestDependent]?
    public var eligibilitySearchId: String?
    public var encounter: Encounter?
    public var externalPatientId: String?
    public var informationReceiverName: String?
    public var portalPassword: String?
    public var portalUsername: String?
    public var provider: Provider
    public var submitterTransactionIdentifier: String?
    public var subscriber: RequestSubscriber
    public var tradingPartnerName: String?
    public var tradingPartnerServiceId: String

    public init(
        provider: Provider,
        subscriber: RequestSubscriber,
        tradingPartnerServiceId: String,
        controlNumber: String? = nil,
        dependents: [RequestDependent]? = nil,
        eligibilitySearchId: String? = nil,
        encounter: Encounter? = nil,
        externalPatientId: String? = nil,
        informationReceiverName: String? = nil,
        portalPassword: String? = nil,
        portalUsername: String? = nil,
        submitterTransactionIdentifier: String? = nil,
        tradingPartnerName: String? = nil
    ) {
        self.provider = provider
        self.subscriber = subscriber
        self.tradingPartnerServiceId = tradingPartnerServiceId
        self.controlNumber = controlNumber
        self.dependents = dependents
        self.eligibilitySearchId = eligibilitySearchId
        self.encounter = encounter
        self.externalPatientId = externalPatientId
        self.informationReceiverName = informationReceiverName
        self.portalPassword = portalPassword
        self.portalUsername = portalUsername
        self.submitterTransactionIdentifier = submitterTransactionIdentifier
        self.tradingPartnerName = tradingPartnerName
    }
}

// MARK: - Provider

/// Entity requesting the eligibility check (e.g. practitioner, medical group, hospital).
/// Provide `organizationName` (organization) or `firstName` + `lastName` (individual), plus an identifier (typically `npi`).
public struct Provider: Codable, Sendable {
    public var address: RequestAddress?
    public var contactNumber: String?
    public var contractNumber: String?
    public var devicePinNumber: String?
    public var facilityIdNumber: String?
    public var facilityNetworkIdNumber: String?
    public var firstName: String?
    public var lastName: String?
    public var medicaidProviderNumber: String?
    public var medicareProviderNumber: String?
    public var npi: String?
    public var organizationName: String?
    public var ssn: String?
    public var stateLicenseNumber: String?
    public var taxId: String?

    public init(
        npi: String? = nil,
        organizationName: String? = nil,
        firstName: String? = nil,
        lastName: String? = nil,
        address: RequestAddress? = nil,
        contactNumber: String? = nil,
        contractNumber: String? = nil,
        devicePinNumber: String? = nil,
        facilityIdNumber: String? = nil,
        facilityNetworkIdNumber: String? = nil,
        medicaidProviderNumber: String? = nil,
        medicareProviderNumber: String? = nil,
        ssn: String? = nil,
        stateLicenseNumber: String? = nil,
        taxId: String? = nil
    ) {
        self.npi = npi
        self.organizationName = organizationName
        self.firstName = firstName
        self.lastName = lastName
        self.address = address
        self.contactNumber = contactNumber
        self.contractNumber = contractNumber
        self.devicePinNumber = devicePinNumber
        self.facilityIdNumber = facilityIdNumber
        self.facilityNetworkIdNumber = facilityNetworkIdNumber
        self.medicaidProviderNumber = medicaidProviderNumber
        self.medicareProviderNumber = medicareProviderNumber
        self.ssn = ssn
        self.stateLicenseNumber = stateLicenseNumber
        self.taxId = taxId
    }
}

// MARK: - Request Subscriber

/// Primary policyholder or a dependent with a unique member ID.
/// At minimum supply at least one of: `memberId`, `dateOfBirth`, or `lastName`.
public struct RequestSubscriber: Codable, Sendable {
    public var address: RequestAddress?
    public var dateOfBirth: String?
    public var firstName: String?
    public var gender: Gender?
    public var groupNumber: String?
    public var lastName: String?
    public var memberId: String?
    public var middleName: String?
    public var suffix: String?

    public init(
        dateOfBirth: String? = nil,
        firstName: String? = nil,
        lastName: String? = nil,
        memberId: String? = nil,
        groupNumber: String? = nil,
        gender: Gender? = nil,
        address: RequestAddress? = nil,
        middleName: String? = nil,
        suffix: String? = nil
    ) {
        self.dateOfBirth = dateOfBirth
        self.firstName = firstName
        self.lastName = lastName
        self.memberId = memberId
        self.groupNumber = groupNumber
        self.gender = gender
        self.address = address
        self.middleName = middleName
        self.suffix = suffix
    }
}

/// Gender code for subscriber/dependent. API expects "M" or "F".
public enum Gender: String, Codable, Sendable {
    case male = "M"
    case female = "F"
}

// MARK: - Request Dependent

/// A dependent for which to retrieve benefits (max one per eligibility check).
/// Use when the patient is a dependent on the subscriber's plan and cannot be uniquely identified by member ID elsewhere.
public struct RequestDependent: Codable, Sendable {
    public var address: RequestAddress?
    public var dateOfBirth: String?
    public var firstName: String?
    public var gender: Gender?
    public var groupNumber: String?
    public var individualRelationshipCode: String?
    public var lastName: String?
    public var middleName: String?
    public var suffix: String?

    public init(
        dateOfBirth: String? = nil,
        firstName: String? = nil,
        lastName: String? = nil,
        individualRelationshipCode: String? = nil,
        gender: Gender? = nil,
        groupNumber: String? = nil,
        address: RequestAddress? = nil,
        middleName: String? = nil,
        suffix: String? = nil
    ) {
        self.dateOfBirth = dateOfBirth
        self.firstName = firstName
        self.lastName = lastName
        self.individualRelationshipCode = individualRelationshipCode
        self.gender = gender
        self.groupNumber = groupNumber
        self.address = address
        self.middleName = middleName
        self.suffix = suffix
    }
}

// MARK: - Encounter

/// Details about the eligibility or benefit information requested (e.g. date of service, service type codes).
/// Omit `dateOfService` for “today”; omit `serviceTypeCodes` to default to 30 (Health Benefit Plan Coverage).
public struct Encounter: Codable, Sendable {
    public var beginningDateOfService: String?
    public var dateOfService: String?
    public var endDateOfService: String?
    public var serviceTypeCodes: [String]?

    public init(
        serviceTypeCodes: [String]? = nil,
        dateOfService: String? = nil,
        beginningDateOfService: String? = nil,
        endDateOfService: String? = nil
    ) {
        self.serviceTypeCodes = serviceTypeCodes
        self.dateOfService = dateOfService
        self.beginningDateOfService = beginningDateOfService
        self.endDateOfService = endDateOfService
    }
}

// MARK: - Request Address

/// Address (e.g. for provider, subscriber, or dependent).
public struct RequestAddress: Codable, Sendable {
    public var address1: String?
    public var address2: String?
    public var city: String?
    public var countryCode: String?
    public var countrySubDivisionCode: String?
    public var postalCode: String?
    public var state: String?

    public init(
        address1: String? = nil,
        address2: String? = nil,
        city: String? = nil,
        state: String? = nil,
        postalCode: String? = nil,
        countryCode: String? = nil,
        countrySubDivisionCode: String? = nil
    ) {
        self.address1 = address1
        self.address2 = address2
        self.city = city
        self.state = state
        self.postalCode = postalCode
        self.countryCode = countryCode
        self.countrySubDivisionCode = countrySubDivisionCode
    }
}
