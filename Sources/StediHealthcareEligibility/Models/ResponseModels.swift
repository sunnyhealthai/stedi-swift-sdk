// Response models for Stedi Healthcare Eligibility API (270/271 JSON).
// Matches Stedi OpenAPI: EligibilityCheckResponseContent, BenefitsInformation, EligibilityCheckError, etc.

import Foundation

// MARK: - Eligibility Check Response

/// Response body from a real-time 270/271 eligibility check.
/// Check `errors` for payer AAA rejections; use `benefitsInformation`, `subscriber`, `planInformation` for success.
public struct EligibilityCheckResponseContent: Codable, Sendable {
    public var benefitsInformation: [BenefitsInformation]?
    public var controlNumber: String?
    public var dependents: [ResponseDependent]?
    public var eligibilitySearchId: String?
    public var errors: [EligibilityCheckError]?
    public var id: String?
    public var implementationTransactionSetSyntaxError: String?
    public var meta: EligibilityMetaDataJSON?
    public var payer: Payer?
    public var planDateInformation: PlanDateInformation?
    public var planInformation: PlanInformation?
    public var planStatus: [PlanStatus]?
    public var provider: ResponseProvider?
    public var reassociationKey: String?
    public var status: String?
    public var subscriber: ResponseSubscriber?
    public var subscriberTraceNumbers: [SubscriberTraceNumber]?
    public var tradingPartnerServiceId: String?
    public var transactionSetAcknowledgement: String?
    public var warnings: [Warning]?
    public var x12: String?
}

// MARK: - Eligibility Check Error (AAA errors)

/// Payer AAA error: reason for rejection and possible follow-up actions.
public struct EligibilityCheckError: Codable, Sendable {
    public var code: String?
    public var description: String?
    public var field: String?
    public var followupAction: String?
    public var location: String?
    public var possibleResolutions: String?
}

// MARK: - Benefits Information

/// Benefit type returned by the payer (coverage, deductibles, copays, etc.).
public struct BenefitsInformation: Codable, Sendable {
    public var additionalInformation: [BenefitsAdditionalInformation]?
    public var benefitAmount: String?
    public var benefitPercent: String?
    public var benefitQuantity: String?
    public var benefitsDateInformation: BenefitsDateInformation?
    public var code: String?
    public var name: String?
    public var planCoverage: String?
    public var quantityQualifier: String?
    public var quantityQualifierCode: String?
    public var serviceTypeCodes: [String]?
    public var serviceTypes: [String]?
    public var timeQualifier: String?
    public var timeQualifierCode: String?
}

public struct BenefitsAdditionalInformation: Codable, Sendable {
    public var description: String?
}

public struct BenefitsDateInformation: Codable, Sendable {
    public var dateTimeQualifier: String?
    public var dateTimePeriodFormatQualifier: String?
    public var dateTimePeriod: String?
}

// MARK: - Plan Information

public struct PlanInformation: Codable, Sendable {
    public var groupNumber: String?
    public var planNumber: String?
    public var planDescription: String?
}

public struct PlanDateInformation: Codable, Sendable {
    public var dateTimeQualifier: String?
    public var dateTimePeriodFormatQualifier: String?
    public var dateTimePeriod: String?
}

public struct PlanStatus: Codable, Sendable {
    public var statusCode: String?
    public var statusName: String?
}

// MARK: - Response Subscriber / Dependent

public struct ResponseSubscriber: Codable, Sendable {
    public var dateOfBirth: String?
    public var firstName: String?
    public var lastName: String?
    public var memberId: String?
    public var groupNumber: String?
    public var gender: String?
    public var address: ResponseAddress?
}

public struct ResponseDependent: Codable, Sendable {
    public var dateOfBirth: String?
    public var firstName: String?
    public var lastName: String?
    public var memberId: String?
    public var individualRelationshipCode: String?
    public var address: ResponseAddress?
}

public struct ResponseAddress: Codable, Sendable {
    public var address1: String?
    public var address2: String?
    public var city: String?
    public var state: String?
    public var postalCode: String?
    public var countryCode: String?
}

// MARK: - Response Provider / Payer / Meta / Trace / Warning

public struct ResponseProvider: Codable, Sendable {
    public var npi: String?
    public var organizationName: String?
    public var firstName: String?
    public var lastName: String?
}

public struct Payer: Codable, Sendable {
    public var id: String?
    public var name: String?
}

public struct EligibilityMetaDataJSON: Codable, Sendable {
    public var applicationMode: String?
    public var createdAt: String?
}

public struct SubscriberTraceNumber: Codable, Sendable {
    public var traceTypeCode: String?
    public var referenceIdentification: String?
}

public struct Warning: Codable, Sendable {
    public var description: String?
    public var code: String?
}
