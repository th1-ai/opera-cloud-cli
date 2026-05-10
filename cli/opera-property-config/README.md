# Opera Property Config CLI

Combined CLI for multiple API services

Printed by [@PiersThackray](https://github.com/PiersThackray) (DigiGrowthAgency).

## Install

The recommended path installs both the `opera-property-config-pp-cli` binary and the `pp-opera-property-config` agent skill in one shot:

```bash
npx -y @mvanhorn/printing-press install opera-property-config
```

For CLI only (no skill):

```bash
npx -y @mvanhorn/printing-press install opera-property-config --cli-only
```


### Without Node

The generated install path is category-agnostic until this CLI is published. If `npx` is not available before publish, install Node or use the category-specific Go fallback from the public-library entry after publish.

### Pre-built binary

Download a pre-built binary for your platform from the [latest release](https://github.com/mvanhorn/printing-press-library/releases/tag/opera-property-config-current). On macOS, clear the Gatekeeper quarantine: `xattr -d com.apple.quarantine <binary>`. On Unix, mark it executable: `chmod +x <binary>`.

<!-- pp-hermes-install-anchor -->
## Install for Hermes

From the Hermes CLI:

```bash
hermes skills install mvanhorn/printing-press-library/cli-skills/pp-opera-property-config --force
```

Inside a Hermes chat session:

```bash
/skills install mvanhorn/printing-press-library/cli-skills/pp-opera-property-config --force
```

## Install for OpenClaw

Tell your OpenClaw agent (copy this):

```
Install the pp-opera-property-config skill from https://github.com/mvanhorn/printing-press-library/tree/main/cli-skills/pp-opera-property-config. The skill defines how its required CLI can be installed.
```

## Quick Start

### 1. Install

See [Install](#install) above.

### 2. Set Up Credentials

Get your access token from your API provider's developer portal, then store it:

```bash
opera-property-config-pp-cli auth set-token YOUR_TOKEN_HERE
```

Or set it via environment variable:

```bash
export OPERA_CLOUD_ACTIVITY_TOKEN="your-token-here"
```

### 3. Verify Setup

```bash
opera-property-config-pp-cli doctor
```

This checks your configuration and credentials.

### 4. Try Your First Command

```bash
opera-property-config-pp-cli account-owners --chain-code example-value
```

## Usage

Run `opera-property-config-pp-cli --help` for the full command reference and flag list.

## Commands

### account-owners

Manage account owners

- **`opera-property-config-pp-cli account-owners get`** - Use this API to get Account Owners. <p><strong>OperationId:</strong>getAccountOwners</p>

### account-priorities

Manage account priorities

- **`opera-property-config-pp-cli account-priorities delete`** - Use this API to remove Account Priorities. <p><strong>OperationId:</strong>deleteAccountPriorities</p>
- **`opera-property-config-pp-cli account-priorities get`** - Use this API to get Account Priorities. <p><strong>OperationId:</strong>getAccountPriorities</p>
- **`opera-property-config-pp-cli account-priorities post`** - Use this API to create Account Priorities. <p><strong>OperationId:</strong>postAccountPriorities</p>
- **`opera-property-config-pp-cli account-priorities put`** - Use this API to update Account Priorities. <p><strong>OperationId:</strong>putAccountPriorities</p>

### account-types

Manage account types

- **`opera-property-config-pp-cli account-types delete`** - Use this API to remove Account Types. <p><strong>OperationId:</strong>deleteAccountTypes</p>
- **`opera-property-config-pp-cli account-types get`** - Use this API to get Account Types. <p><strong>OperationId:</strong>getAccountTypes</p>
- **`opera-property-config-pp-cli account-types post`** - Use this API to create Account Types. <p><strong>OperationId:</strong>postAccountTypes</p>
- **`opera-property-config-pp-cli account-types put`** - Use this API to update Account Types. <p><strong>OperationId:</strong>putAccountTypes</p>

### activity-results

Manage activity results

- **`opera-property-config-pp-cli activity-results delete-config`** - Delete an Activity Result Code from OPERA Cloud. <p><strong>OperationId:</strong>deleteActivityResultsConfig</p>
- **`opera-property-config-pp-cli activity-results get-config`** - Retrieve a list of all configured Activity Result codes and descriptions.  Activity Results appear on the Activities screen in the Results field after the Activity is completed.  And example could be Call Again - an activity is Completed but the result code as part of the completion is to Call Again. <p><strong>OperationId:</strong>getActivityResultsConfig</p> <p>The maximum allowable limit for this API is <strong>25</strong>.</p>
- **`opera-property-config-pp-cli activity-results post-config`** - Create a new Activity Results Code, for example SUCCESS, END, CALLAGAIN.  These codes are used when you complete an activity.  You need to specify an Activity Result Code as part of that completion process. <p><strong>OperationId:</strong>postActivityResultsConfig</p>
- **`opera-property-config-pp-cli activity-results put-config`** - Change or update details of an existing Activity Results Code. <p><strong>OperationId:</strong>putActivityResultsConfig</p>

### address-formats

Manage address formats

- **`opera-property-config-pp-cli address-formats delete`** - You can use this API to delete address formats. <p><strong>OperationId:</strong>deleteAddressFormats</p>
- **`opera-property-config-pp-cli address-formats get`** - You can use this API to get address formats. <p><strong>OperationId:</strong>getAddressFormats</p>
- **`opera-property-config-pp-cli address-formats post`** - You can use this API to create address formats. <p><strong>OperationId:</strong>postAddressFormats</p>
- **`opera-property-config-pp-cli address-formats put`** - You can use this API to change address formats. <p><strong>OperationId:</strong>putAddressFormats</p>

### address-types

Manage address types

- **`opera-property-config-pp-cli address-types delete`** - Use this API to delete an existing Address type. <p><strong>OperationId:</strong>deleteAddressTypes</p>
- **`opera-property-config-pp-cli address-types get`** - Use this API to get Address types. <p><strong>OperationId:</strong>getAddressTypes</p>
- **`opera-property-config-pp-cli address-types post`** - Use this API to create a new Address type. <p><strong>OperationId:</strong>postAddressTypes</p>
- **`opera-property-config-pp-cli address-types put`** - Use this API to update an existing Address type. <p><strong>OperationId:</strong>putAddressTypes</p>

### adjustment-reasons

Manage adjustment reasons

- **`opera-property-config-pp-cli adjustment-reasons delete`** - Use this API to delete Room Rotation Adjustment Reasons. <p><strong>OperationId:</strong>deleteAdjustmentReasons</p>
- **`opera-property-config-pp-cli adjustment-reasons get`** - Use this API to get configured Room Rotation Adjustment Reasons. <p><strong>OperationId:</strong>getAdjustmentReasons</p>
- **`opera-property-config-pp-cli adjustment-reasons post`** - Use this API to post Room Rotation Adjustment Reasons. <p><strong>OperationId:</strong>postAdjustmentReasons</p>
- **`opera-property-config-pp-cli adjustment-reasons put`** - Use this API to update Room Rotation Adjustment Reasons. <p><strong>OperationId:</strong>putAdjustmentReasons</p>

### airports

Manage airports

- **`opera-property-config-pp-cli airports change-template`** - Use this API to update template airports. <p><strong>OperationId:</strong>changeTemplateAirports</p>
- **`opera-property-config-pp-cli airports get-template`** - Use this API to get template airports. <p><strong>OperationId:</strong>getTemplateAirports</p>
- **`opera-property-config-pp-cli airports post-template`** - Use this API to create new template airports. <p><strong>OperationId:</strong>postTemplateAirports</p>
- **`opera-property-config-pp-cli airports remove-template`** - Use this API to delete template airports. <p><strong>OperationId:</strong>removeTemplateAirports</p>

### alert-codes

Manage alert codes

- **`opera-property-config-pp-cli alert-codes delete-templates`** - Delete an existing alert code template. <p><strong>OperationId:</strong>deleteAlertCodeTemplates</p>
- **`opera-property-config-pp-cli alert-codes get-templates`** - Retrieve all configured Alert Code Templates. <p><strong>OperationId:</strong>getAlertCodeTemplates</p>
- **`opera-property-config-pp-cli alert-codes post-templates`** - Create a new Alert Code Template. <p><strong>OperationId:</strong>postAlertCodeTemplates</p>
- **`opera-property-config-pp-cli alert-codes put-templates`** - Update an existing alert code template. <p><strong>OperationId:</strong>putAlertCodeTemplates</p>

### alternate-languages

Manage alternate languages

- **`opera-property-config-pp-cli alternate-languages change-guest-titles`** - Use this API to modify Alternate Language Guest Titles. <p><strong>OperationId:</strong>changeAlternateLanguageGuestTitles</p>
- **`opera-property-config-pp-cli alternate-languages get-guest-titles`** - Use this API to get Alternate Language Guest Titles. <p><strong>OperationId:</strong>getAlternateLanguageGuestTitles</p>
- **`opera-property-config-pp-cli alternate-languages post-guest-titles`** - Use this API to create Alternate Language Guest Titles. <p><strong>OperationId:</strong>postAlternateLanguageGuestTitles</p>
- **`opera-property-config-pp-cli alternate-languages remove-guest-titles`** - Use this API to delete Alternate Language Guest Titles. <p><strong>OperationId:</strong>removeAlternateLanguageGuestTitles</p>

### amenities

Manage amenities

- **`opera-property-config-pp-cli amenities change-template`** - Use this API to update template amenities. <p><strong>OperationId:</strong>changeTemplateAmenities</p>
- **`opera-property-config-pp-cli amenities get-template`** - Use this API to get template amenities. <p><strong>OperationId:</strong>getTemplateAmenities</p>
- **`opera-property-config-pp-cli amenities post-template`** - Use this API to create template amenities. <p><strong>OperationId:</strong>postTemplateAmenities</p>
- **`opera-property-config-pp-cli amenities remove-template`** - Use this API to delete template amenities. <p><strong>OperationId:</strong>removeTemplateAmenities</p>

### articles

Manage articles

- **`opera-property-config-pp-cli articles delete`** - Operation to remove articles. <p><strong>OperationId:</strong>deleteArticles</p>
- **`opera-property-config-pp-cli articles get`** - Use this API to return articles for one or multiple hotels based on search criteria such as hotelIds, transactionCodes, articleCodes, etc.One transaction code can sometimes serve as an umbrella for multiple articles, which can be posted using that transaction code.  For example, a single mini bar food transaction code might cover potato chips, crackers, peanuts, pretzels, and so on. <p><strong>OperationId:</strong>getArticles</p>
- **`opera-property-config-pp-cli articles post`** - Operation to create articles. <p><strong>OperationId:</strong>postArticles</p>
- **`opera-property-config-pp-cli articles put`** - Operation to change articles. <p><strong>OperationId:</strong>putArticles</p>

### attraction-classes

Manage attraction classes

- **`opera-property-config-pp-cli attraction-classes delete`** - Use this API to delete Attraction Classes. <p><strong>OperationId:</strong>deleteAttractionClasses</p>
- **`opera-property-config-pp-cli attraction-classes get`** - Use this API to get Attraction Classes. <p><strong>OperationId:</strong>getAttractionClasses</p>
- **`opera-property-config-pp-cli attraction-classes post`** - Use this API to create Attraction Classes. <p><strong>OperationId:</strong>postAttractionClasses</p>
- **`opera-property-config-pp-cli attraction-classes put`** - Use this API to update Attraction Classes. <p><strong>OperationId:</strong>putAttractionClasses</p>

### attractions

Manage attractions

- **`opera-property-config-pp-cli attractions change-templates`** - This API is used to update an existing attraction template. <p><strong>OperationId:</strong>changeAttractionTemplates</p>
- **`opera-property-config-pp-cli attractions get-templates`** - This API accepts the attraction template request search criteria and fetches the attraction templates that match the criteria. <p><strong>OperationId:</strong>getAttractionTemplates</p>
- **`opera-property-config-pp-cli attractions post-templates`** - This API is used to create a new attraction template based on the request. . <p><strong>OperationId:</strong>postAttractionTemplates</p>
- **`opera-property-config-pp-cli attractions remove-templates`** - Use this API to delete an existing attraction template. <p><strong>OperationId:</strong>removeAttractionTemplates</p>

### authorization-config-rule

Manage authorization config rule

- **`opera-property-config-pp-cli authorization-config-rule delete`** - <p><strong>OperationId:</strong>deleteAuthorizationConfigRule</p>
- **`opera-property-config-pp-cli authorization-config-rule post`** - <p><strong>OperationId:</strong>postAuthorizationConfigRule</p>
- **`opera-property-config-pp-cli authorization-config-rule put`** - <p><strong>OperationId:</strong>putAuthorizationConfigRule</p>

### authorization-config-rules

Manage authorization config rules

- **`opera-property-config-pp-cli authorization-config-rules get`** - <p><strong>OperationId:</strong>getAuthorizationConfigRules</p>

### authorization-rule

Manage authorization rule

- **`opera-property-config-pp-cli authorization-rule get`** - <p><strong>OperationId:</strong>getAuthorizationRule</p>

### authorizer-groups

Manage authorizer groups

- **`opera-property-config-pp-cli authorizer-groups delete`** - Operation to remove Authorizer Groups. <p><strong>OperationId:</strong>deleteAuthorizerGroups</p>
- **`opera-property-config-pp-cli authorizer-groups get`** - Operation to fetch Authorizer Groups. <p><strong>OperationId:</strong>getAuthorizerGroups</p>
- **`opera-property-config-pp-cli authorizer-groups post`** - Operation to create Authorizer Groups. <p><strong>OperationId:</strong>postAuthorizerGroups</p>
- **`opera-property-config-pp-cli authorizer-groups put`** - Operation to change Authorizer Groups. <p><strong>OperationId:</strong>putAuthorizerGroups</p>

### auto-attach-elements

Manage auto attach elements

- **`opera-property-config-pp-cli auto-attach-elements delete`** - Delete an Auto Attach Element Rule on a property. <p><strong>OperationId:</strong>deleteAutoAttachElements</p>

### auto-folio-settlement-types

Manage auto folio settlement types

- **`opera-property-config-pp-cli auto-folio-settlement-types delete`** - Use this API to delete Auto Folio Settlement Types. <p><strong>OperationId:</strong>deleteAutoFolioSettlementTypes</p>
- **`opera-property-config-pp-cli auto-folio-settlement-types get`** - Use this API to get Auto Folio Settlement Types. <p><strong>OperationId:</strong>getAutoFolioSettlementTypes</p>
- **`opera-property-config-pp-cli auto-folio-settlement-types post`** - Use this API to create Auto Folio Settlement Types. <p><strong>OperationId:</strong>postAutoFolioSettlementTypes</p>
- **`opera-property-config-pp-cli auto-folio-settlement-types put`** - Use this API to update Auto Folio Settlement Types. <p><strong>OperationId:</strong>putAutoFolioSettlementTypes</p>

### auto-trace-codes

Manage auto trace codes

- **`opera-property-config-pp-cli auto-trace-codes delete`** - Delete an Auto trace code. <p><strong>OperationId:</strong>deleteAutoTraceCodes</p>
- **`opera-property-config-pp-cli auto-trace-codes get`** - Retrieve a list of all configured Auto Trace Codes for a property. <p><strong>OperationId:</strong>getAutoTraceCodes</p> <p>The maximum allowable limit for this API is <strong>25</strong>.</p>
- **`opera-property-config-pp-cli auto-trace-codes post`** - Create an Auto trace code. <p><strong>OperationId:</strong>postAutoTraceCodes</p>
- **`opera-property-config-pp-cli auto-trace-codes put`** - Update an Auto Trace Code. <p><strong>OperationId:</strong>putAutoTraceCodes</p>

### auto-trace-definitions

Manage auto trace definitions

- **`opera-property-config-pp-cli auto-trace-definitions delete`** - Delete an Auto trace definition code. <p><strong>OperationId:</strong>deleteAutoTraceDefinitions</p>

### auto-trace-owner-assignments

Manage auto trace owner assignments

- **`opera-property-config-pp-cli auto-trace-owner-assignments delete`** - Delete a Trace owner assignment configured for a property. <p><strong>OperationId:</strong>deleteAutoTraceOwnerAssignments</p>

### available-exports

Manage available exports

- **`opera-property-config-pp-cli available-exports get-exports-available`** - Use this API to return available exports based on search criteria such as fetchColumns, fetchDataSetup, fetchDestinationSetup, fetchGenerateConfiguration, limit, exportFileId, idExtension, idContext, type, hotelIds, fileGroup, includeInactive, includeComponents. <p><strong>OperationId:</strong>getExportsAvailable</p>

### available-preferences

Manage available preferences

- **`opera-property-config-pp-cli available-preferences get`** - Use this API to Fetch Available Preferences for a Property. The request can be filtered to search only for preferences marked for reservation. <p><strong>OperationId:</strong>getAvailablePreferences</p>

### bed-type-requests

Manage bed type requests

- **`opera-property-config-pp-cli bed-type-requests delete`** - Use this API to delete bed type requests based on the bedTypeRequestsId, bedTypeRequestsCodes. <p>Bed types are referenced in room type configuration to identify the bed configuration in the room.</p>  <p><strong>OperationId:</strong>deleteBedTypeRequests</p>
- **`opera-property-config-pp-cli bed-type-requests get`** - Use this API to return bed type requests based on search criteria such as fetchInactive, codes, wildCard, description.  <p> Bed types are referenced in room type configuration to identify the bed configuration in the room. <p>  <p><strong>OperationId:</strong>getBedTypeRequests</p>
- **`opera-property-config-pp-cli bed-type-requests post`** - Use this API to create bed type requests. <p>Bed types are referenced in room type configuration to identify the bed configuration in the room.</p>  <p><strong>OperationId:</strong>postBedTypeRequests</p>
- **`opera-property-config-pp-cli bed-type-requests put`** - Use this API to update bed type requests based on the bedTypeRequestsId, bedTypeRequestsToBeChanged. <p>Bed types are referenced in room type configuration to identify the bed configuration in the room.</p>  <p><strong>OperationId:</strong>putBedTypeRequests</p>

### bed-types

Manage bed types

- **`opera-property-config-pp-cli bed-types delete`** - Use this API to delete an existing Bed type. <p><strong>OperationId:</strong>deleteBedTypes</p>
- **`opera-property-config-pp-cli bed-types get`** - Use this API to return bed types based on search criteria such as fetchInactive, codes, wildCard, description. <p>Bed types are referenced in room type configuration to identify the bed configuration in the room.</p>  <p><strong>OperationId:</strong>getBedTypes</p>
- **`opera-property-config-pp-cli bed-types post`** - Use this API to create a new Bed type. <p><strong>OperationId:</strong>postBedTypes</p>
- **`opera-property-config-pp-cli bed-types put`** - Use this API to update an existing Bed type. <p><strong>OperationId:</strong>putBedTypes</p>

### block-cancellation-reasons

Manage block cancellation reasons

- **`opera-property-config-pp-cli block-cancellation-reasons delete`** - Use this API to delete Block Cancellation Reason. <p><strong>OperationId:</strong>deleteBlockCancellationReasons</p>
- **`opera-property-config-pp-cli block-cancellation-reasons get`** - Use this API to get Block Cancellation Reasons. <p><strong>OperationId:</strong>getBlockCancellationReasons</p>
- **`opera-property-config-pp-cli block-cancellation-reasons post`** - Use this API to create Block Cancellation Reasons. <p><strong>OperationId:</strong>postBlockCancellationReasons</p>
- **`opera-property-config-pp-cli block-cancellation-reasons put`** - Use this API to update Block Cancellation Reason. <p><strong>OperationId:</strong>putBlockCancellationReasons</p>

### block-conversions

Manage block conversions

- **`opera-property-config-pp-cli block-conversions change`** - Use this API to update Block Conversions. <p><strong>OperationId:</strong>changeBlockConversions</p>
- **`opera-property-config-pp-cli block-conversions get`** - Use this API to get Block Conversions. <p><strong>OperationId:</strong>getBlockConversions</p>
- **`opera-property-config-pp-cli block-conversions post`** - Use this API to create Block Conversions. <p><strong>OperationId:</strong>postBlockConversions</p>
- **`opera-property-config-pp-cli block-conversions remove`** - Use this API to delete Block Conversions. <p><strong>OperationId:</strong>removeBlockConversions</p>

### block-lost-booking-codes

Manage block lost booking codes

- **`opera-property-config-pp-cli block-lost-booking-codes delete`** - Use this API to delete Block Lost Booking Code. <p><strong>OperationId:</strong>deleteBlockLostBookingCodes</p>
- **`opera-property-config-pp-cli block-lost-booking-codes get`** - Use this API to get Block Lost Booking Codes. <p><strong>OperationId:</strong>getBlockLostBookingCodes</p>
- **`opera-property-config-pp-cli block-lost-booking-codes post`** - Use this API to create Block Lost Booking Codes. <p><strong>OperationId:</strong>postBlockLostBookingCodes</p>
- **`opera-property-config-pp-cli block-lost-booking-codes put`** - Use this API to update Block Lost Booking Code. <p><strong>OperationId:</strong>putBlockLostBookingCodes</p>

### block-rankings

Manage block rankings

- **`opera-property-config-pp-cli block-rankings change`** - Use this API to update Block Ranking. <p><strong>OperationId:</strong>changeBlockRankings</p>
- **`opera-property-config-pp-cli block-rankings get`** - Use this API to get Block Rankings. <p><strong>OperationId:</strong>getBlockRankings</p>
- **`opera-property-config-pp-cli block-rankings post`** - Use this API to create Block Rankings. <p><strong>OperationId:</strong>postBlockRankings</p>
- **`opera-property-config-pp-cli block-rankings remove`** - Use this API to delete Block Ranking. <p><strong>OperationId:</strong>removeBlockRankings</p>

### block-rate-override-reasons

Manage block rate override reasons

- **`opera-property-config-pp-cli block-rate-override-reasons delete`** - Use this API to delete Block Rate Override Reason. <p><strong>OperationId:</strong>deleteBlockRateOverrideReasons</p>
- **`opera-property-config-pp-cli block-rate-override-reasons get`** - Use this API to get Block Rate Override Reasons. <p><strong>OperationId:</strong>getBlockRateOverrideReasons</p>
- **`opera-property-config-pp-cli block-rate-override-reasons post`** - Use this API to create Block Rate Override Reasons. <p><strong>OperationId:</strong>postBlockRateOverrideReasons</p>
- **`opera-property-config-pp-cli block-rate-override-reasons put`** - Use this API to update Block Rate Override Reason. <p><strong>OperationId:</strong>putBlockRateOverrideReasons</p>

### block-refused-reasons

Manage block refused reasons

- **`opera-property-config-pp-cli block-refused-reasons delete`** - Use this API to delete Block Refused Reason. <p><strong>OperationId:</strong>deleteBlockRefusedReasons</p>
- **`opera-property-config-pp-cli block-refused-reasons get`** - Use this API to get Block Refused Reasons. <p><strong>OperationId:</strong>getBlockRefusedReasons</p>
- **`opera-property-config-pp-cli block-refused-reasons post-block-refused-reasonspost-blo`** - Use this API to create Block Refused Reasons. <p><strong>OperationId:</strong>postBlockRefusedReasonspostBlo</p>
- **`opera-property-config-pp-cli block-refused-reasons put`** - Use this API to update Block Refused Reason. <p><strong>OperationId:</strong>putBlockRefusedReasons</p>

### block-status-codes

Manage block status codes

- **`opera-property-config-pp-cli block-status-codes delete`** - You can use this API to delete block status code. <p><strong>OperationId:</strong>deleteBlockStatusCode</p>
- **`opera-property-config-pp-cli block-status-codes get`** - This API fetches a list of configured status codes for the chain. It returns status code, description, and status type such as non-deduct, deduct, cancel, waitlist, inquiry, and actual. Status attributes, such as starting status, function diary visibility, allows pickup, and log catering changes are also returned in the response. Please note, that status codes are configured in a strict sequence that must be followed. In order to find available next statuses for the current block status, please use operation getNextBlockStatusCodes. <p><strong>OperationId:</strong>getBlockStatusCodes</p>
- **`opera-property-config-pp-cli block-status-codes get-next`** - Retrieve the next block Status Codes for a property. <p><strong>OperationId:</strong>getNextBlockStatusCodes</p>
- **`opera-property-config-pp-cli block-status-codes post`** - You can use this API to create a new block status code. <p><strong>OperationId:</strong>postBlockStatusCode</p>
- **`opera-property-config-pp-cli block-status-codes put`** - You can use this API to change block status code. <p><strong>OperationId:</strong>putBlockStatusCode</p>

### booking-types

Manage booking types

- **`opera-property-config-pp-cli booking-types delete`** - Use this API to delete Booking Type. <p><strong>OperationId:</strong>deleteBookingTypes</p>
- **`opera-property-config-pp-cli booking-types get`** - Use this API to get Booking Types. <p><strong>OperationId:</strong>getBookingTypes</p>
- **`opera-property-config-pp-cli booking-types post`** - Use this API to create Booking Types. <p><strong>OperationId:</strong>postBookingTypes</p>
- **`opera-property-config-pp-cli booking-types put`** - Use this API to update Booking Type. <p><strong>OperationId:</strong>putBookingTypes</p>

### brand-codes

Manage brand codes

- **`opera-property-config-pp-cli brand-codes change`** - Use this API to update Brand Code. <p><strong>OperationId:</strong>changeBrandCodes</p>
- **`opera-property-config-pp-cli brand-codes get`** - Use this API to return brand codes based on search criteria such as codes, wildCard, description. Brand codes are used for different hotel brands within a hotel corporation. <p><strong>OperationId:</strong>getBrandCodes</p>
- **`opera-property-config-pp-cli brand-codes post`** - Use this API to create Brand Codes. <p><strong>OperationId:</strong>postBrandCodes</p>
- **`opera-property-config-pp-cli brand-codes remove`** - Use this API to delete Brand Code. <p><strong>OperationId:</strong>removeBrandCodes</p>

### budget-forecast

Manage budget forecast

- **`opera-property-config-pp-cli budget-forecast delete`** - Operation to Delete Budget Forecast information. <p><strong>OperationId:</strong>deleteBudgetForecast</p>
- **`opera-property-config-pp-cli budget-forecast get`** - Operation to fetch Budget Forecast information. <p><strong>OperationId:</strong>getBudgetForecast</p>
- **`opera-property-config-pp-cli budget-forecast set`** - Operation to add/update Budget Forecast information. <p><strong>OperationId:</strong>setBudgetForecast</p>

### building-floor-mappings

Manage building floor mappings

- **`opera-property-config-pp-cli building-floor-mappings get`** - Use this API to get Hotel level floor mappings to buildings. <p><strong>OperationId:</strong>getBuildingFloorMappings</p>
- **`opera-property-config-pp-cli building-floor-mappings set`** - You can use this API to set Hotel level floor mappings to buildings. <p><strong>OperationId:</strong>setBuildingFloorMappings</p>

### building-groups

Manage building groups

- **`opera-property-config-pp-cli building-groups change`** - Use this API to update housekeeping building groups based on buildingGroupsToBeChanged. <p>Building groups are used to group multiple building together for the purpose of housekeeping task assignment; allowing task sheets to be generated per building group.</p> <p><strong>OperationId:</strong>changeBuildingGroups</p>
- **`opera-property-config-pp-cli building-groups get`** - Use this API to return housekeeping building groups based on search criteria such as hotelId, codes, wildCard, descriptionWildCard. <p>Building groups are used to group multiple building together for the purpose of housekeeping task assignment; allowing task sheets to be generated per building group.</p> <p><strong>OperationId:</strong>getBuildingGroups</p>
- **`opera-property-config-pp-cli building-groups post`** - Use this API to create housekeeping building groups. <p>Building groups are used to group multiple building together for the purpose of housekeeping task assignment; allowing task sheets to be generated per building group.</p> <p><strong>OperationId:</strong>postBuildingGroups</p>
- **`opera-property-config-pp-cli building-groups remove`** - Use this API to delete housekeeping building groups based on hotelIds, hotelId. <p>Building groups are used to group multiple building together for the purpose of housekeeping task assignment; allowing task sheets to be generated per building group.</p> <p><strong>OperationId:</strong>deleteBuildingGroups</p>

### buildings

Manage buildings

- **`opera-property-config-pp-cli buildings change`** - Use this API to update buildings based on buildingsToBeChanged. Buildings are used for the purpose of housekeeping task assignment; allowing task sheets to be generated per building. <p><strong>OperationId:</strong>changeBuildings</p>
- **`opera-property-config-pp-cli buildings get`** - Use this API to return buildings based on search criteria such as hotelId, codes, wildCard, descriptionWildCard, buildingGroupCodes, buildingGroupWildCard. Buildings are used for the purpose of housekeeping task assignment; allowing task sheets to be generated per building. <p><strong>OperationId:</strong>getBuildings</p>
- **`opera-property-config-pp-cli buildings post`** - Use this API to create new buildings. Buildings are used for the purpose of housekeeping task assignment; allowing task sheets to be generated per building. <p><strong>OperationId:</strong>postBuildings</p>
- **`opera-property-config-pp-cli buildings remove`** - Use this API to delete buildings based on hotelIds, hotelId. Buildings are used for the purpose of housekeeping task assignment; allowing task sheets to be generated per building. <p><strong>OperationId:</strong>removeBuildings</p>

### business-segments

Manage business segments

- **`opera-property-config-pp-cli business-segments change`** - Use this API to update Business Segments. <p><strong>OperationId:</strong>changeBusinessSegments</p>
- **`opera-property-config-pp-cli business-segments get`** - Use this API to get Business Segments. <p><strong>OperationId:</strong>getBusinessSegments</p>
- **`opera-property-config-pp-cli business-segments post`** - Use this API to create Business Segments. <p><strong>OperationId:</strong>postBusinessSegments</p>
- **`opera-property-config-pp-cli business-segments remove`** - Use this API to delete Business Segments. <p><strong>OperationId:</strong>removeBusinessSegments</p>

### calendar

Manage calendar

- **`opera-property-config-pp-cli calendar get-property`** - Use this API to get detailed information of calendar entries for a date range. <p><strong>OperationId:</strong>getPropertyCalendar</p>

### cancellation-codes

Manage cancellation codes

- **`opera-property-config-pp-cli cancellation-codes delete`** - Use this API to delete Cancellation Codes. <p><strong>OperationId:</strong>deleteCancellationCodes</p>
- **`opera-property-config-pp-cli cancellation-codes get`** - Use this API to get Cancellation Codes. <p><strong>OperationId:</strong>getCancellationCodes</p>
- **`opera-property-config-pp-cli cancellation-codes post`** - Use this API to create Cancellation Codes. <p><strong>OperationId:</strong>postCancellationCodes</p>
- **`opera-property-config-pp-cli cancellation-codes put`** - Use this API to update Cancellation Codes. <p><strong>OperationId:</strong>putCancellationCodes</p>

### cancelpolicies

Manage cancelpolicies

- **`opera-property-config-pp-cli cancelpolicies get-cancellation-policy`** - Use this API to get Cancellation policies in hotel level. <p><strong>OperationId:</strong>getCancellationPolicy</p>

### cancelpolicy

Manage cancelpolicy

- **`opera-property-config-pp-cli cancelpolicy change-cancellation-policy`** - Use this API to update Cancellation policies in hotel level. <p><strong>OperationId:</strong>changeCancellationPolicy</p>
- **`opera-property-config-pp-cli cancelpolicy delete-cancellation-policy`** - Use this API to delete Cancellation policies in hotel level. <p><strong>OperationId:</strong>deleteCancellationPolicy</p>
- **`opera-property-config-pp-cli cancelpolicy post-cancellation-policy`** - Use this API to create Cancellation policies in hotel level. <p><strong>OperationId:</strong>postCancellationPolicy</p>

### cancelpolicytemplate

Manage cancelpolicytemplate

- **`opera-property-config-pp-cli cancelpolicytemplate change-template-cancellation-policy`** - Use this API to update template Cancellation policies. <p><strong>OperationId:</strong>changeTemplateCancellationPolicy</p>
- **`opera-property-config-pp-cli cancelpolicytemplate delete-template-cancellation-policy`** - Use this API to delete template Cancellation policies. <p><strong>OperationId:</strong>deleteTemplateCancellationPolicy</p>
- **`opera-property-config-pp-cli cancelpolicytemplate post-template-cancellation-policy`** - Use this API to create template Cancellation policies. <p><strong>OperationId:</strong>postTemplateCancellationPolicy</p>

### cancelpolicytemplates

Manage cancelpolicytemplates

- **`opera-property-config-pp-cli cancelpolicytemplates get-template-cancellation-policy`** - Use this API to get template Cancellation policies. <p><strong>OperationId:</strong>getTemplateCancellationPolicy</p>

### card-reader-delimiters

Manage card reader delimiters

- **`opera-property-config-pp-cli card-reader-delimiters get`** - <p><strong>OperationId:</strong>getCardReaderDelimiters</p>

### cashier-details

Manage cashier details

- **`opera-property-config-pp-cli cashier-details get-cashiers`** - Use this API to return Chashier information based on search criteria such as cashierIDs, limit, name. <p><strong>OperationId:</strong>getCashiers</p> <p>The maximum allowable limit for this API is <strong>20</strong>.</p>

### cashier-shifts

Manage cashier shifts

- **`opera-property-config-pp-cli cashier-shifts change-template-drop-locations`** - Use this API to update Template Cashier Shift Drop Locations. <p><strong>OperationId:</strong>changeTemplateCashierShiftDropLocations</p>
- **`opera-property-config-pp-cli cashier-shifts get-template-drop-locations`** - Use this API to get Template Cashier Shift Drop Locations. <p><strong>OperationId:</strong>getTemplateCashierShiftDropLocations</p>
- **`opera-property-config-pp-cli cashier-shifts post-template-drop-locations`** - Use this API to create Template Cashier Shift Drop Locations. <p><strong>OperationId:</strong>postTemplateCashierShiftDropLocations</p>
- **`opera-property-config-pp-cli cashier-shifts remove-template-drop-locations`** - Use this API to delete Template Cashier Shift Drop Locations. <p><strong>OperationId:</strong>removeTemplateCashierShiftDropLocations</p>

### cashiers

Manage cashiers

- **`opera-property-config-pp-cli cashiers get-available-number`** - The operation returns a next available Cashier Number to be used while creating a new Cashier. <p><strong>OperationId:</strong>getAvailableCashierNumber</p>
- **`opera-property-config-pp-cli cashiers post`** - Operation to Create Cashier. <p><strong>OperationId:</strong>postCashiers</p>
- **`opera-property-config-pp-cli cashiers put`** - This Operation to Change a Cashier. <p><strong>OperationId:</strong>putCashiers</p>

### catering-containers

Manage catering containers

- **`opera-property-config-pp-cli catering-containers delete`** - This API allows you to delete an existing Menu Item Catering Container code. <p><strong>OperationId:</strong>deleteCateringContainers</p>
- **`opera-property-config-pp-cli catering-containers get`** - This API allows you to retrieve all existing Menu Item Catering Container codes. <p><strong>OperationId:</strong>getCateringContainers</p>
- **`opera-property-config-pp-cli catering-containers post`** - Menu Item Catering Containers describe how individual menu item are sold (for example, per piece, per dozen, or each) when they are not included in the price of the menu. The description prints on reports such as the Banquet Event Order (BEO) and Proforma Invoice.  This API allows you to create a new Menu Item Catering Container code and description. <p><strong>OperationId:</strong>postCateringContainers</p>
- **`opera-property-config-pp-cli catering-containers put`** - This API allows you to update an existing Menu Item Catering Container code. <p><strong>OperationId:</strong>putCateringContainers</p>

### catering-event-types

Manage catering event types

- **`opera-property-config-pp-cli catering-event-types change-function-space-event-types`** - Use this API to update Function Space Event Types. <p><strong>OperationId:</strong>changeFunctionSpaceEventTypes</p>
- **`opera-property-config-pp-cli catering-event-types get-function-space-event-types`** - Use this API to get Function Space Event Types. <p><strong>OperationId:</strong>getFunctionSpaceEventTypes</p>
- **`opera-property-config-pp-cli catering-event-types post-function-space-event-types`** - Use this API to create Function Space Event Types. <p><strong>OperationId:</strong>postFunctionSpaceEventTypes</p>
- **`opera-property-config-pp-cli catering-event-types remove-function-space-event-types`** - Use this API to delete Function Space Event Types. <p><strong>OperationId:</strong>removeFunctionSpaceEventTypes</p>

### catering-item-rates

Manage catering item rates

- **`opera-property-config-pp-cli catering-item-rates delete`** - Remove catering item rates code <p><strong>OperationId:</strong>deleteCateringItemRates</p>
- **`opera-property-config-pp-cli catering-item-rates get`** - Retrieve catering item rates <p><strong>OperationId:</strong>getCateringItemRates</p>
- **`opera-property-config-pp-cli catering-item-rates post`** - Create Catering Item rates <p><strong>OperationId:</strong>postCateringItemRates</p>
- **`opera-property-config-pp-cli catering-item-rates put`** - Change catering item rates code <p><strong>OperationId:</strong>putCateringItemRates</p>

### catering-menu-classes

Manage catering menu classes

- **`opera-property-config-pp-cli catering-menu-classes post`** - You can use this API to create menu classes. <p><strong>OperationId:</strong>postCateringMenuClasses</p>
- **`opera-property-config-pp-cli catering-menu-classes put`** - Update catering menu classes <p><strong>OperationId:</strong>putCateringMenuClasses</p>

### catering-menu-item-classes

Manage catering menu item classes

- **`opera-property-config-pp-cli catering-menu-item-classes delete`** - You can use this API to delete menu item classes. <p><strong>OperationId:</strong>deleteCateringMenuItemClasses</p>
- **`opera-property-config-pp-cli catering-menu-item-classes post`** - You can use this API to create menu item classes. <p><strong>OperationId:</strong>postCateringMenuItemClasses</p>
- **`opera-property-config-pp-cli catering-menu-item-classes put`** - You can use this API to update menu item classes. <p><strong>OperationId:</strong>putCateringMenuItemClasses</p>

### catering-menu-items

Manage catering menu items

- **`opera-property-config-pp-cli catering-menu-items delete-by-chain`** - <p><strong>OperationId:</strong>deleteCateringMenuItemsByChain</p>

### catering-package-resources

Manage catering package resources

- **`opera-property-config-pp-cli catering-package-resources delete`** - Use this API to delete catering package resources. <p><strong>OperationId:</strong>deleteCateringPackageResources</p>

### catering-packages

Manage catering packages

- **`opera-property-config-pp-cli catering-packages get-by-chain`** - Use this API to get catering package. <p><strong>OperationId:</strong>getCateringPackageByChain</p>
- **`opera-property-config-pp-cli catering-packages get-multi-properties`** - Fetch existing Catering Packages. <p><strong>OperationId:</strong>getCateringPackagesMultiProperties</p> <p>The maximum allowable limit for this API is <strong>25</strong>.</p> <p>This API allows a time span of <strong>90</strong> days.</p>

### catering-servings

Manage catering servings

- **`opera-property-config-pp-cli catering-servings get`** - Get catering servings <p><strong>OperationId:</strong>getCateringServings</p>
- **`opera-property-config-pp-cli catering-servings put`** - Update catering servings <p><strong>OperationId:</strong>putCateringServings</p>

### chain

Manage chain

- **`opera-property-config-pp-cli chain get`** - Use this API to get Chains. <p><strong>OperationId:</strong>getChain</p>
- **`opera-property-config-pp-cli chain put`** - Use this API to update Chain. <p><strong>OperationId:</strong>putChain</p>

### city-postal-codes

Manage city postal codes

- **`opera-property-config-pp-cli city-postal-codes change`** - Use this API to update City Postal Codes. <p><strong>OperationId:</strong>changeCityPostalCodes</p>
- **`opera-property-config-pp-cli city-postal-codes get`** - Use this API to get City Postal Codes. <p><strong>OperationId:</strong>getCityPostalCodes</p> <p>The maximum allowable limit for this API is <strong>1000</strong>.</p>
- **`opera-property-config-pp-cli city-postal-codes post`** - Use this API to create City Postal Codes. <p><strong>OperationId:</strong>postCityPostalCodes</p>
- **`opera-property-config-pp-cli city-postal-codes remove`** - Use this API to delete City Postal Codes. <p><strong>OperationId:</strong>removeCityPostalCodes</p>

### claim-adjustment-limits

Manage claim adjustment limits

- **`opera-property-config-pp-cli claim-adjustment-limits get`** - You can use this API to get Claim Adjustment Limits.<br><p><strong><mark>This API is deprecated.</mark></strong></p> <p><strong>OperationId:</strong>getClaimAdjustmentLimits</p>
- **`opera-property-config-pp-cli claim-adjustment-limits post`** - You can use this API to create Claim Adjustment Limits.<br><p><strong><mark>This API is deprecated.</mark></strong></p> <p><strong>OperationId:</strong>postClaimAdjustmentLimits</p>
- **`opera-property-config-pp-cli claim-adjustment-limits put`** - You can use this API to change Claim Adjustment Limits.<br><p><strong><mark>This API is deprecated.</mark></strong></p> <p><strong>OperationId:</strong>putClaimAdjustmentLimits</p>

### collecting-agent-taxes

Manage collecting agent taxes

- **`opera-property-config-pp-cli collecting-agent-taxes delete`** - Operation to remove Collecting Agent Taxes. <p><strong>OperationId:</strong>deleteCollectingAgentTaxes</p>
- **`opera-property-config-pp-cli collecting-agent-taxes get`** - Operation to fetch Collecting Agent Taxes. <p><strong>OperationId:</strong>getCollectingAgentTaxes</p>
- **`opera-property-config-pp-cli collecting-agent-taxes post`** - Operation to create Collecting Agent Taxes. <p><strong>OperationId:</strong>postCollectingAgentTaxes</p>
- **`opera-property-config-pp-cli collecting-agent-taxes put`** - Operation to change Collecting Agent Taxes. <p><strong>OperationId:</strong>putCollectingAgentTaxes</p>

### columns-and-functions

Manage columns and functions

- **`opera-property-config-pp-cli columns-and-functions get-export`** - Use this API to return export columns and functions based on search criteria such as fetchDbColumns, fetchOperaApis, fetchPrePostProcedures, dataSource, exportFileId, category. <p><strong>OperationId:</strong>getExportColumnsAndFunctions</p>

### commission-codes

Manage commission codes

- **`opera-property-config-pp-cli commission-codes delete`** - <p><strong>OperationId:</strong>deleteCommissionCodes</p>
- **`opera-property-config-pp-cli commission-codes get`** - <p><strong>OperationId:</strong>getCommissionCodes</p>
- **`opera-property-config-pp-cli commission-codes post`** - <p><strong>OperationId:</strong>postCommissionCodes</p>
- **`opera-property-config-pp-cli commission-codes put`** - <p><strong>OperationId:</strong>putCommissionCodes</p>

### communication-methods-ent-details

Manage communication methods ent details

- **`opera-property-config-pp-cli communication-methods-ent-details delete`** - Use this API to delete Communication Methods Ent Details. <p><strong>OperationId:</strong>deleteCommunicationMethodsEntDetails</p>
- **`opera-property-config-pp-cli communication-methods-ent-details get`** - Use this API to get Communication Methods Ent Details. <p><strong>OperationId:</strong>getCommunicationMethodsEntDetails</p>
- **`opera-property-config-pp-cli communication-methods-ent-details post`** - Use this API to create Communication Methods Ent Details. <p><strong>OperationId:</strong>postCommunicationMethodsEntDetails</p>
- **`opera-property-config-pp-cli communication-methods-ent-details put`** - Use this API to update Communication Methods Ent Details. <p><strong>OperationId:</strong>putCommunicationMethodsEntDetails</p>

### communication-types

Manage communication types

- **`opera-property-config-pp-cli communication-types change`** - Use this API to update a  communication type. <p><strong>OperationId:</strong>changeCommunicationType</p>
- **`opera-property-config-pp-cli communication-types get`** - Use this API to get communication types. <p><strong>OperationId:</strong>getCommunicationTypes</p>
- **`opera-property-config-pp-cli communication-types post`** - Use this API to create a  communication type. <p><strong>OperationId:</strong>postCommunicationType</p>
- **`opera-property-config-pp-cli communication-types remove`** - Use this API to delete a communication type. <p><strong>OperationId:</strong>removeCommunicationType</p>

### comp-authorizers

Manage comp authorizers

- **`opera-property-config-pp-cli comp-authorizers set`** - Operation to Set Comp Authorizer. <p><strong>OperationId:</strong>setCompAuthorizer</p>

### comp-types

Manage comp types

- **`opera-property-config-pp-cli comp-types change`** - Operation to Change Comp Types. <p><strong>OperationId:</strong>changeCompTypes</p>
- **`opera-property-config-pp-cli comp-types post`** - Operation to Create Comp Types <p><strong>OperationId:</strong>postCompTypes</p>
- **`opera-property-config-pp-cli comp-types remove`** - Operation to Remove Comp Types. <p><strong>OperationId:</strong>removeCompTypes</p>

### company-types

Manage company types

- **`opera-property-config-pp-cli company-types delete`** - Use this API to delete Company Types. <p><strong>OperationId:</strong>deleteCompanyTypes</p>
- **`opera-property-config-pp-cli company-types get`** - Use this API to get Company Types. <p><strong>OperationId:</strong>getCompanyTypes</p>
- **`opera-property-config-pp-cli company-types post`** - Use this API to create Company Types. <p><strong>OperationId:</strong>postCompanyTypes</p>
- **`opera-property-config-pp-cli company-types put`** - Use this API to update Company Types. <p><strong>OperationId:</strong>putCompanyTypes</p>

### competition-codes

Manage competition codes

- **`opera-property-config-pp-cli competition-codes delete`** - Use this API to remove Competition Codes. <p><strong>OperationId:</strong>deleteCompetitionCodes</p>
- **`opera-property-config-pp-cli competition-codes get`** - Use this API to get Competition Codes. <p><strong>OperationId:</strong>getCompetitionCodes</p>
- **`opera-property-config-pp-cli competition-codes post`** - Use this API to create Competition Codes. <p><strong>OperationId:</strong>postCompetitionCodes</p>
- **`opera-property-config-pp-cli competition-codes put`** - Use this API to update Competition Codes. <p><strong>OperationId:</strong>putCompetitionCodes</p>

### config

Manage config

- **`opera-property-config-pp-cli config ping-be-processor`** - <p><strong>OperationId:</strong>pingBeProcessor</p>

### config-bank-accounts

Manage config bank accounts

- **`opera-property-config-pp-cli config-bank-accounts delete`** - <p><strong>OperationId:</strong>deleteConfigBankAccounts</p>
- **`opera-property-config-pp-cli config-bank-accounts get`** - <p><strong>OperationId:</strong>getConfigBankAccounts</p>
- **`opera-property-config-pp-cli config-bank-accounts post`** - <p><strong>OperationId:</strong>postConfigBankAccounts</p>
- **`opera-property-config-pp-cli config-bank-accounts put`** - <p><strong>OperationId:</strong>putConfigBankAccounts</p>

### configurations

Manage configurations

- **`opera-property-config-pp-cli configurations get-config-activity-log`** - Use this API to Fetch Configuration Activity logs from Activity Group or Type. <p><strong>OperationId:</strong>getConfigActivityLog</p> <p>The maximum allowable limit for this API is <strong>20</strong>.</p> <p>This API allows a time span of <strong>4</strong> days.</p>
- **`opera-property-config-pp-cli configurations post-config-activity-log`** - Use this API to create a new Activity Log. <p><strong>OperationId:</strong>postConfigActivityLog</p>

### configured-external-devices

Manage configured external devices

- **`opera-property-config-pp-cli configured-external-devices get`** - <p><strong>OperationId:</strong>getConfiguredExternalDevices</p>

### contract-billing-instructions

Manage contract billing instructions

- **`opera-property-config-pp-cli contract-billing-instructions delete`** - Use this API to delete Contract Billing Instructions. <p><strong>OperationId:</strong>deleteContractBillingInstructions</p>
- **`opera-property-config-pp-cli contract-billing-instructions get`** - Use this API to get Contract Billing Instructions. <p><strong>OperationId:</strong>getContractBillingInstructions</p>
- **`opera-property-config-pp-cli contract-billing-instructions post`** - Use this API to create Contract Billing Instructions. <p><strong>OperationId:</strong>postContractBillingInstructions</p>
- **`opera-property-config-pp-cli contract-billing-instructions put`** - Use this API to update Contract Billing Instructions. <p><strong>OperationId:</strong>putContractBillingInstructions</p>

### copy-activity-types

Manage copy activity types

- **`opera-property-config-pp-cli copy-activity-types config`** - With this API you can select  existing Activity Type Codes from the source property and copy them to another (target) property. <p><strong>OperationId:</strong>copyActivityTypesConfig</p>

### copy-auto-trace-definitions

Manage copy auto trace definitions

- **`opera-property-config-pp-cli copy-auto-trace-definitions copy_auto_trace_definitions`** - Copy an existing auto trace definition code to another property. <p><strong>OperationId:</strong>copyAutoTraceDefinitions</p>

### corporate-business-units

Manage corporate business units

- **`opera-property-config-pp-cli corporate-business-units change`** - Use this API to update Corporate Business Units. <p><strong>OperationId:</strong>changeCorporateBusinessUnits</p>
- **`opera-property-config-pp-cli corporate-business-units get`** - Use this API to get Corporate Business Units. <p><strong>OperationId:</strong>getCorporateBusinessUnits</p>
- **`opera-property-config-pp-cli corporate-business-units post`** - Use this API to create Corporate Business Units. <p><strong>OperationId:</strong>postCorporateBusinessUnits</p>
- **`opera-property-config-pp-cli corporate-business-units remove`** - Use this API to delete Corporate Business Units. <p><strong>OperationId:</strong>removeCorporateBusinessUnits</p>

### corporate-department-codes

Manage corporate department codes

- **`opera-property-config-pp-cli corporate-department-codes change`** - Use this API to update Corporate Department Codes. <p><strong>OperationId:</strong>changeCorporateDepartmentCodes</p>
- **`opera-property-config-pp-cli corporate-department-codes get`** - Use this API to get Corporate Department Codes. <p><strong>OperationId:</strong>getCorporateDepartmentCodes</p>
- **`opera-property-config-pp-cli corporate-department-codes post`** - Use this API to create Corporate Department Codes. <p><strong>OperationId:</strong>postCorporateDepartmentCodes</p>
- **`opera-property-config-pp-cli corporate-department-codes remove`** - Use this API to delete Corporate Department Codes. <p><strong>OperationId:</strong>removeCorporateDepartmentCodes</p>

### corporate-divisions

Manage corporate divisions

- **`opera-property-config-pp-cli corporate-divisions change`** - Use this API to update Corporate Divisions. <p><strong>OperationId:</strong>changeCorporateDivisions</p>
- **`opera-property-config-pp-cli corporate-divisions get`** - Use this API to get Corporate Divisions. <p><strong>OperationId:</strong>getCorporateDivisions</p>
- **`opera-property-config-pp-cli corporate-divisions post`** - Use this API to create Corporate Divisions. <p><strong>OperationId:</strong>postCorporateDivisions</p>
- **`opera-property-config-pp-cli corporate-divisions remove`** - Use this API to delete Corporate Divisions. <p><strong>OperationId:</strong>removeCorporateDivisions</p>

### corporate-operating-units

Manage corporate operating units

- **`opera-property-config-pp-cli corporate-operating-units change`** - Use this API to update Corporate Operating Units. <p><strong>OperationId:</strong>changeCorporateOperatingUnits</p>
- **`opera-property-config-pp-cli corporate-operating-units get`** - Use this API to get Corporate Operating Units. <p><strong>OperationId:</strong>getCorporateOperatingUnits</p>
- **`opera-property-config-pp-cli corporate-operating-units post`** - Use this API to create Corporate Operating Units. <p><strong>OperationId:</strong>postCorporateOperatingUnits</p>
- **`opera-property-config-pp-cli corporate-operating-units remove`** - Use this API to delete Corporate Operating Units. <p><strong>OperationId:</strong>removeCorporateOperatingUnits</p>

### countries

Manage countries

- **`opera-property-config-pp-cli countries change-country-guest-types`** - Use this API to update Country Guest Types. <p><strong>OperationId:</strong>changeCountryGuestTypes</p>
- **`opera-property-config-pp-cli countries change-template`** - Use this API to update template Countries. <p><strong>OperationId:</strong>changeTemplateCountries</p>
- **`opera-property-config-pp-cli countries get-country-guest-types`** - Use this API to get Country Guest Types. <p><strong>OperationId:</strong>getCountryGuestTypes</p>
- **`opera-property-config-pp-cli countries get-template`** - Use this API to get template Countries. <p><strong>OperationId:</strong>getTemplateCountries</p>
- **`opera-property-config-pp-cli countries post-country-guest-types`** - Use this API to create Country Guest Types. <p><strong>OperationId:</strong>postCountryGuestTypes</p>
- **`opera-property-config-pp-cli countries post-template`** - Use this API to create template Countries. <p><strong>OperationId:</strong>postTemplateCountries</p>
- **`opera-property-config-pp-cli countries remove-country-guest-types`** - Use this API to delete Country Guest Types. <p><strong>OperationId:</strong>removeCountryGuestTypes</p>
- **`opera-property-config-pp-cli countries remove-template`** - Use this API to delete template Countries. <p><strong>OperationId:</strong>removeTemplateCountries</p>

### country-main-groups

Manage country main groups

- **`opera-property-config-pp-cli country-main-groups change`** - Use this API to update Country Main Groups. <p><strong>OperationId:</strong>changeCountryMainGroups</p>
- **`opera-property-config-pp-cli country-main-groups get`** - Use this API to get Country Main Groups. <p><strong>OperationId:</strong>getCountryMainGroups</p>
- **`opera-property-config-pp-cli country-main-groups post`** - Use this API to create Country Main Groups. <p><strong>OperationId:</strong>postCountryMainGroups</p>
- **`opera-property-config-pp-cli country-main-groups remove`** - Use this API to delete Country Main Groups. <p><strong>OperationId:</strong>removeCountryMainGroups</p>

### credit-card-info

Manage credit card info

- **`opera-property-config-pp-cli credit-card-info get`** - Use this API to return the token inclusive cardType and expirationDate for the credit card used in a specific reservation. Oracle does not provide any credit card numbers. Include the hotelId and the cardId in the parameters. The cardId can be returned with the getReservation operation. <p><strong>OperationId:</strong>getCreditCardInfo</p>

### credit-card-types

Manage credit card types

- **`opera-property-config-pp-cli credit-card-types validate`** - <p><strong>OperationId:</strong>validateCreditCardType</p>

### credit-cards

The Credit Card Internal Service contains operations used internally by OPERA Cloud.

- **`opera-property-config-pp-cli credit-cards decode-card`** - <p><strong>OperationId:</strong>decodeCard</p>
- **`opera-property-config-pp-cli credit-cards get-reader-devices`** - <p><strong>OperationId:</strong>getCreditCardReaderDevices</p>
- **`opera-property-config-pp-cli credit-cards get-unique-id`** - <p><strong>OperationId:</strong>getCreditCardUniqueId</p>

### credit-ratings

Manage credit ratings

- **`opera-property-config-pp-cli credit-ratings delete`** - You can use this API to delete credit ratings. <p><strong>OperationId:</strong>deleteCreditRatings</p>
- **`opera-property-config-pp-cli credit-ratings get`** - You can use this API to get credit ratings. <p><strong>OperationId:</strong>getCreditRatings</p>
- **`opera-property-config-pp-cli credit-ratings post`** - You can use this API to create credit ratings. <p><strong>OperationId:</strong>postCreditRatings</p>
- **`opera-property-config-pp-cli credit-ratings put`** - You can use this API to change credit ratings. <p><strong>OperationId:</strong>putCreditRatings</p>

### currency-exchange-rates

Manage currency exchange rates

- **`opera-property-config-pp-cli currency-exchange-rates get`** - Fetch the currency exchange rates when using this API. <p><strong>OperationId:</strong>getCurrencyExchangeRates</p>

### currency-exchange-service-taxes

Manage currency exchange service taxes

- **`opera-property-config-pp-cli currency-exchange-service-taxes delete`** - Operation to remove currency exchange service taxes. <p><strong>OperationId:</strong>deleteCurrencyExchangeServiceTaxes</p>
- **`opera-property-config-pp-cli currency-exchange-service-taxes get`** - Operation to fetch currency exchange service taxes. <p><strong>OperationId:</strong>getCurrencyExchangeServiceTaxes</p>
- **`opera-property-config-pp-cli currency-exchange-service-taxes post`** - Operation to create currency exchange service taxes. <p><strong>OperationId:</strong>postCurrencyExchangeServiceTaxes</p>
- **`opera-property-config-pp-cli currency-exchange-service-taxes put`** - Operation to change currency exchange service taxes. <p><strong>OperationId:</strong>putCurrencyExchangeServiceTaxes</p>

### custom-charges

Manage custom charges

- **`opera-property-config-pp-cli custom-charges get-exemptions`** - You can use this API to fetch Custom Charge Exemptions Config. <p><strong>OperationId:</strong>getCustomChargeExemptions</p>

### custom-tax-types

Manage custom tax types

- **`opera-property-config-pp-cli custom-tax-types change`** - Use this API to update Custom Tax Types. <p><strong>OperationId:</strong>changeCustomTaxTypes</p>
- **`opera-property-config-pp-cli custom-tax-types get`** - Use this API to get Custom Tax Types. <p><strong>OperationId:</strong>getCustomTaxTypes</p>
- **`opera-property-config-pp-cli custom-tax-types post`** - Use this API to create Custom Tax Types. <p><strong>OperationId:</strong>postCustomTaxTypes</p>
- **`opera-property-config-pp-cli custom-tax-types remove`** - Use this API to delete Custom Tax Types. <p><strong>OperationId:</strong>removeCustomTaxTypes</p>

### customized-letter

Manage customized letter

- **`opera-property-config-pp-cli customized-letter get`** - Use this API to return a customized letter based on search criteria such as letterId, letterIdContext, letterIdtype. <p><strong>OperationId:</strong>getCustomizedLetter</p>

### daily-plan-codes

Manage daily plan codes

- **`opera-property-config-pp-cli daily-plan-codes get`** - <p><strong>OperationId:</strong>getDailyPlanCodes</p>
- **`opera-property-config-pp-cli daily-plan-codes put`** - <p><strong>OperationId:</strong>putDailyPlanCodes</p>

### day-type-codes

Manage day type codes

- **`opera-property-config-pp-cli day-type-codes change-template`** - Use this API to update Template Day Type Codes. <p><strong>OperationId:</strong>changeTemplateDayTypeCodes</p>
- **`opera-property-config-pp-cli day-type-codes get-template`** - Use this API to get Template Day Type Codes. <p><strong>OperationId:</strong>getTemplateDayTypeCodes</p>
- **`opera-property-config-pp-cli day-type-codes post-template`** - Use this API to create Template Day Type Codes. <p><strong>OperationId:</strong>postTemplateDayTypeCodes</p>
- **`opera-property-config-pp-cli day-type-codes remove-template`** - Use this API to delete Template Day Type Codes. <p><strong>OperationId:</strong>removeTemplateDayTypeCodes</p>

### day-types

Manage day types

- **`opera-property-config-pp-cli day-types remove`** - Use this API to delete day type for a date range. <p><strong>OperationId:</strong>removeDayTypes</p>
- **`opera-property-config-pp-cli day-types set`** - You can use this API to set day type for a date range. <p><strong>OperationId:</strong>setDayTypes</p>

### default-note

Manage default note

- **`opera-property-config-pp-cli default-note get`** - Use this API to get Default Note text. <p><strong>OperationId:</strong>getDefaultNote</p>

### default-payment-method-rules

Manage default payment method rules

- **`opera-property-config-pp-cli default-payment-method-rules get`** - Operation to fetch payment method rule. <p><strong>OperationId:</strong>getDefaultPaymentMethodRule</p> <p>The maximum allowable limit for this API is <strong>50</strong>.</p>

### delivery-methods

Manage delivery methods

- **`opera-property-config-pp-cli delivery-methods delete`** - <p><strong>OperationId:</strong>deleteDeliveryMethods</p>
- **`opera-property-config-pp-cli delivery-methods get`** - <p><strong>OperationId:</strong>getDeliveryMethods</p>
- **`opera-property-config-pp-cli delivery-methods post`** - <p><strong>OperationId:</strong>postDeliveryMethods</p>
- **`opera-property-config-pp-cli delivery-methods put`** - <p><strong>OperationId:</strong>putDeliveryMethods</p>

### departments

Manage departments

- **`opera-property-config-pp-cli departments change`** - Use this API to update Departments. <p><strong>OperationId:</strong>changeDepartments</p>
- **`opera-property-config-pp-cli departments get`** - Use this API to get Departments. <p><strong>OperationId:</strong>getDepartments</p>
- **`opera-property-config-pp-cli departments post`** - Use this API to create Departments. <p><strong>OperationId:</strong>postDepartments</p>
- **`opera-property-config-pp-cli departments remove`** - Use this API to delete Departments. <p><strong>OperationId:</strong>removeDepartments</p>

### depositpolicies

Manage depositpolicies

- **`opera-property-config-pp-cli depositpolicies get-deposit-policy`** - Use this API to get deposit policies in hotel level. <p><strong>OperationId:</strong>getDepositPolicy</p>

### depositpolicy

Manage depositpolicy

- **`opera-property-config-pp-cli depositpolicy change-deposit-policy`** - Use this API to update deposit policy in hotel level. <p><strong>OperationId:</strong>changeDepositPolicy</p>
- **`opera-property-config-pp-cli depositpolicy delete-deposit-policy`** - Use this API to delete deposit policy in hotel level. <p><strong>OperationId:</strong>deleteDepositPolicy</p>
- **`opera-property-config-pp-cli depositpolicy post-deposit-policy`** - Use this API to create deposit policy in hotel level. <p><strong>OperationId:</strong>postDepositPolicy</p>

### depositpolicytemplate

Manage depositpolicytemplate

- **`opera-property-config-pp-cli depositpolicytemplate change-template-deposit-policy`** - Use this API to update template deposit policy. <p><strong>OperationId:</strong>changeTemplateDepositPolicy</p>
- **`opera-property-config-pp-cli depositpolicytemplate delete-template-deposit-policy`** - Use this API to delete template deposit policy. <p><strong>OperationId:</strong>deleteTemplateDepositPolicy</p>
- **`opera-property-config-pp-cli depositpolicytemplate post-template-deposit-policy`** - Use this API to create template deposit policy. <p><strong>OperationId:</strong>postTemplateDepositPolicy</p>

### depositpolicytemplates

Manage depositpolicytemplates

- **`opera-property-config-pp-cli depositpolicytemplates get-template-deposit-policy`** - Use this API to get template deposit policies. <p><strong>OperationId:</strong>getTemplateDepositPolicy</p>

### destination-codes

Manage destination codes

- **`opera-property-config-pp-cli destination-codes delete`** - Use this API to delete Destination Codes. <p><strong>OperationId:</strong>deleteDestinationCodes</p>
- **`opera-property-config-pp-cli destination-codes get`** - Use this API to get Destination Codes. <p><strong>OperationId:</strong>getDestinationCodes</p>
- **`opera-property-config-pp-cli destination-codes post`** - This API allows creation on Destination Codes. Destination Codes are used in OPERA Cloud during the block cancellation process, and they usually represent either a competitor hotel / chain, or a geographic destination that a specific block has been lost to. <p><strong>OperationId:</strong>postDestinationCodes</p>
- **`opera-property-config-pp-cli destination-codes put`** - Use this API to update Destination Codes. <p><strong>OperationId:</strong>putDestinationCodes</p>

### device-locations

Manage device locations

- **`opera-property-config-pp-cli device-locations change-template`** - Use this API to update the template device locations. <p><strong>OperationId:</strong>changeTemplateDeviceLocations</p>
- **`opera-property-config-pp-cli device-locations get-template`** - Use this API to get the template device locations. <p><strong>OperationId:</strong>getTemplateDeviceLocations</p>
- **`opera-property-config-pp-cli device-locations post-template`** - Use this API to create the template device locations. <p><strong>OperationId:</strong>postTemplateDeviceLocations</p>
- **`opera-property-config-pp-cli device-locations remove-template`** - Use this API to delete the template device locations. <p><strong>OperationId:</strong>removeTemplateDeviceLocations</p>

### discount-reasons

Manage discount reasons

- **`opera-property-config-pp-cli discount-reasons delete`** - Use this API to delete Discount Reasons. <p><strong>OperationId:</strong>deleteDiscountReasons</p>
- **`opera-property-config-pp-cli discount-reasons get`** - Use this API to get Discount Reasons. <p><strong>OperationId:</strong>getDiscountReasons</p>
- **`opera-property-config-pp-cli discount-reasons post`** - Use this API to create Discount Reasons. <p><strong>OperationId:</strong>postDiscountReasons</p>
- **`opera-property-config-pp-cli discount-reasons put`** - Use this API to update Discount Reasons. <p><strong>OperationId:</strong>putDiscountReasons</p>

### distance-types

Manage distance types

- **`opera-property-config-pp-cli distance-types delete`** - Use this API to delete Distance Types. <p><strong>OperationId:</strong>deleteDistanceTypes</p>
- **`opera-property-config-pp-cli distance-types get`** - Use this API to get Distance Types. <p><strong>OperationId:</strong>getDistanceTypes</p>
- **`opera-property-config-pp-cli distance-types post`** - Use this API to create Distance Types. <p><strong>OperationId:</strong>postDistanceTypes</p>
- **`opera-property-config-pp-cli distance-types put`** - Use this API to update Distance Types. <p><strong>OperationId:</strong>putDistanceTypes</p>

### districts

Manage districts

- **`opera-property-config-pp-cli districts delete`** - Use this API to delete Districts. <p><strong>OperationId:</strong>deleteDistricts</p>
- **`opera-property-config-pp-cli districts get`** - Use this API to get Districts. <p><strong>OperationId:</strong>getDistricts</p>
- **`opera-property-config-pp-cli districts post`** - Use this API to create Districts. <p><strong>OperationId:</strong>postDistricts</p>
- **`opera-property-config-pp-cli districts put`** - Use this API to update Districts. <p><strong>OperationId:</strong>putDistricts</p>

### ecoupons

Manage ecoupons

- **`opera-property-config-pp-cli ecoupons get-codes`** - Get existing property eCoupon Codes. <p><strong>OperationId:</strong>getECouponCodes</p>

### email-file

Manage email file

- **`opera-property-config-pp-cli email-file get`** - Use this API to return email blob file stored in file storage schema based on the search criteria emailId. It's used in profiles to return email and open in an end user's mail client. <p><strong>OperationId:</strong>getEmailFile</p>

### entry-points

Manage entry points

- **`opera-property-config-pp-cli entry-points delete`** - Use this API to delete Entry Points. <p><strong>OperationId:</strong>deleteEntryPoints</p>
- **`opera-property-config-pp-cli entry-points get`** - Use this API to get Entry Points. <p><strong>OperationId:</strong>getEntryPoints</p>
- **`opera-property-config-pp-cli entry-points post`** - Use this API to create Entry Points. <p><strong>OperationId:</strong>postEntryPoints</p>
- **`opera-property-config-pp-cli entry-points put`** - Use this API to update Entry Points. <p><strong>OperationId:</strong>putEntryPoints</p>

### event-codes

Manage event codes

- **`opera-property-config-pp-cli event-codes change-template`** - Use this API to update Template Event Codes. <p><strong>OperationId:</strong>changeTemplateEventCodes</p>
- **`opera-property-config-pp-cli event-codes get-template`** - Use this API to get Template Event Codes. <p><strong>OperationId:</strong>getTemplateEventCodes</p>
- **`opera-property-config-pp-cli event-codes post-template`** - Use this API to create Template Event Codes. <p><strong>OperationId:</strong>postTemplateEventCodes</p>
- **`opera-property-config-pp-cli event-codes remove-template`** - Use this API to delete Template Event Codes. <p><strong>OperationId:</strong>removeTemplateEventCodes</p>

### event-forecasts

Manage event forecasts

- **`opera-property-config-pp-cli event-forecasts copy`** - This API will allow you to copy an Event Forecast from a property to another. <p><strong>OperationId:</strong>copyEventForecasts</p>
- **`opera-property-config-pp-cli event-forecasts post`** - You can define Event Forecasts, with or without a market code or a block type, to manage different revenue forecasts for different types of bookings, such as corporate versus social. This API will allow you to create a new Event Forecast. <p><strong>OperationId:</strong>postEventForecasts</p>
- **`opera-property-config-pp-cli event-forecasts put`** - This API will allow you to update an Event Forecast for a property. <p><strong>OperationId:</strong>putEventForecasts</p>

### exchange-rates

Manage exchange rates

- **`opera-property-config-pp-cli exchange-rates delete`** - Operation to Delete Exchange Rates. <p><strong>OperationId:</strong>deleteExchangeRates</p>
- **`opera-property-config-pp-cli exchange-rates get-info`** - You can use this API to retrieve exchange rate information for a hotel. You can search by hotel, Currency Code and exchange types. Results can include past, current and future exchange rate information for a currency. <p><strong>OperationId:</strong>getExchangeRatesInfo</p>
- **`opera-property-config-pp-cli exchange-rates set`** - The operation sets exchange rates. <p><strong>OperationId:</strong>setExchangeRates</p>

### exclusive-preferences

Manage exclusive preferences

- **`opera-property-config-pp-cli exclusive-preferences copy`** - You can use this API to copy Exclusive Preferences. <p><strong>OperationId:</strong>copyExclusivePreferences</p>
- **`opera-property-config-pp-cli exclusive-preferences delete-template`** - You can use this API to delete template Exclusive Preferences. <p><strong>OperationId:</strong>deleteTemplateExclusivePreferences</p>
- **`opera-property-config-pp-cli exclusive-preferences get-template`** - You can use this API to get template Exclusive Preferences. <p><strong>OperationId:</strong>getTemplateExclusivePreferences</p>
- **`opera-property-config-pp-cli exclusive-preferences post-template`** - You can use this API to create template Exclusive Preferences. <p><strong>OperationId:</strong>postTemplateExclusivePreferences</p>
- **`opera-property-config-pp-cli exclusive-preferences put-template`** - You can use this API to change template Exclusive Preferences. <p><strong>OperationId:</strong>putTemplateExclusivePreferences</p>

### expense-arrangement-codes

Manage expense arrangement codes

- **`opera-property-config-pp-cli expense-arrangement-codes copy`** - <p><strong>OperationId:</strong>copyExpenseArrangementCodes</p>
- **`opera-property-config-pp-cli expense-arrangement-codes delete`** - <p><strong>OperationId:</strong>deleteExpenseArrangementCodes</p>
- **`opera-property-config-pp-cli expense-arrangement-codes get`** - <p><strong>OperationId:</strong>getExpenseArrangementCodes</p>
- **`opera-property-config-pp-cli expense-arrangement-codes post`** - <p><strong>OperationId:</strong>postExpenseArrangementCodes</p>
- **`opera-property-config-pp-cli expense-arrangement-codes put`** - <p><strong>OperationId:</strong>putExpenseArrangementCodes</p>

### export-mapping-codes

Manage export mapping codes

- **`opera-property-config-pp-cli export-mapping-codes post`** - <p><strong>OperationId:</strong>postExportMappingCodes</p>
- **`opera-property-config-pp-cli export-mapping-codes put`** - <p><strong>OperationId:</strong>putExportMappingCodes</p>

### export-mapping-linked-types

Manage export mapping linked types

- **`opera-property-config-pp-cli export-mapping-linked-types put`** - <p><strong>OperationId:</strong>putExportMappingLinkedTypes</p>

### export-mappings

Manage export mappings

- **`opera-property-config-pp-cli export-mappings get-by-chain`** - <p><strong>OperationId:</strong>getExportMappingsByChain</p>

### export-schedules

Manage export schedules

- **`opera-property-config-pp-cli export-schedules change-by-chain`** - <p><strong>OperationId:</strong>changeExportSchedulesByChain</p>
- **`opera-property-config-pp-cli export-schedules post`** - Use this API to create export schedules. <p><strong>OperationId:</strong>postExportSchedules</p>
- **`opera-property-config-pp-cli export-schedules remove`** - Use this API to delete export schedules based on the jobNames. <p><strong>OperationId:</strong>removeExportSchedules</p>

### external-devices

Manage external devices

- **`opera-property-config-pp-cli external-devices get-configurations`** - <p><strong>OperationId:</strong>getExternalDeviceConfigurations</p>
- **`opera-property-config-pp-cli external-devices put-configurations`** - <p><strong>OperationId:</strong>putExternalDeviceConfigurations</p>

### external-systems

Manage external systems

- **`opera-property-config-pp-cli external-systems ping`** - <p><strong>OperationId:</strong>ping</p>

### file-attachments

Manage file attachments

- **`opera-property-config-pp-cli file-attachments get`** - Use this API to return file attachments based on search criteria such as id, idContext, idType. <p><strong>OperationId:</strong>getFileAttachment</p>
- **`opera-property-config-pp-cli file-attachments upload`** - Use this API to upload a file attachment. <p><strong>OperationId:</strong>uploadFileAttachment</p>

### fiscal-agent-types

Manage fiscal agent types

- **`opera-property-config-pp-cli fiscal-agent-types change-travel-agent-types`** - Use this API to update Travel Agent Types. <p><strong>OperationId:</strong>changeTravelAgentTypes</p>
- **`opera-property-config-pp-cli fiscal-agent-types get-travel-agent-types`** - Use this API to get Travel Agent Types. <p><strong>OperationId:</strong>getTravelAgentTypes</p>
- **`opera-property-config-pp-cli fiscal-agent-types post-travel-agent-types`** - Use this API to create Travel Agent Types. <p><strong>OperationId:</strong>postTravelAgentTypes</p>
- **`opera-property-config-pp-cli fiscal-agent-types remove-travel-agent-types`** - Use this API to delete Travel Agent Types. <p><strong>OperationId:</strong>removeTravelAgentTypes</p>

### fiscal-folio-parameters

Manage fiscal folio parameters

- **`opera-property-config-pp-cli fiscal-folio-parameters delete`** - Operation to remove Fiscal Folio Parameters. <p><strong>OperationId:</strong>deleteFiscalFolioParameters</p>
- **`opera-property-config-pp-cli fiscal-folio-parameters get`** - Operation to fetch Fiscal Folio Parameters. <p><strong>OperationId:</strong>getFiscalFolioParameters</p>
- **`opera-property-config-pp-cli fiscal-folio-parameters put`** - Operation to change Fiscal Folio Parameters. <p><strong>OperationId:</strong>putFiscalFolioParameters</p>

### fiscal-guest-types

Manage fiscal guest types

- **`opera-property-config-pp-cli fiscal-guest-types change`** - Use this API to update Fiscal Guest Types. <p><strong>OperationId:</strong>changeFiscalGuestTypes</p>
- **`opera-property-config-pp-cli fiscal-guest-types get`** - Use this API to get Fiscal Guest Types. <p><strong>OperationId:</strong>getFiscalGuestTypes</p>
- **`opera-property-config-pp-cli fiscal-guest-types post`** - Use this API to create Fiscal Guest Types. <p><strong>OperationId:</strong>postFiscalGuestTypes</p>
- **`opera-property-config-pp-cli fiscal-guest-types remove`** - Use this API to delete Fiscal Guest Types. <p><strong>OperationId:</strong>removeFiscalGuestTypes</p>

### fiscal-periods

Manage fiscal periods

- **`opera-property-config-pp-cli fiscal-periods delete`** - Operation to remove Fiscal Periods. <p><strong>OperationId:</strong>deleteFiscalPeriods</p>
- **`opera-property-config-pp-cli fiscal-periods get`** - Operation to fetch Fiscal Periods. <p><strong>OperationId:</strong>getFiscalPeriods</p>
- **`opera-property-config-pp-cli fiscal-periods post`** - Operation to create Fiscal Periods. <p><strong>OperationId:</strong>postFiscalPeriods</p>
- **`opera-property-config-pp-cli fiscal-periods put`** - Operation to change Fiscal Periods. <p><strong>OperationId:</strong>putFiscalPeriods</p>

### fiscal-regions

Manage fiscal regions

- **`opera-property-config-pp-cli fiscal-regions change`** - Use this API to update Fiscal Regions. <p><strong>OperationId:</strong>changeFiscalRegions</p>
- **`opera-property-config-pp-cli fiscal-regions get`** - Use this API to get Fiscal Regions. <p><strong>OperationId:</strong>getFiscalRegions</p>
- **`opera-property-config-pp-cli fiscal-regions post`** - Use this API to create Fiscal Regions. <p><strong>OperationId:</strong>postFiscalRegions</p>
- **`opera-property-config-pp-cli fiscal-regions remove`** - Use this API to delete Fiscal Regions. <p><strong>OperationId:</strong>removeFiscalRegions</p>

### fiscal-years

Manage fiscal years

- **`opera-property-config-pp-cli fiscal-years delete`** - Operation to remove Fiscal Years. <p><strong>OperationId:</strong>deleteFiscalYears</p>
- **`opera-property-config-pp-cli fiscal-years get`** - Operation to fetch Fiscal Years. <p><strong>OperationId:</strong>getFiscalYears</p>
- **`opera-property-config-pp-cli fiscal-years post`** - Operation to create Fiscal Years. <p><strong>OperationId:</strong>postFiscalYears</p>
- **`opera-property-config-pp-cli fiscal-years put`** - Operation to change Fiscal Years. <p><strong>OperationId:</strong>putFiscalYears</p>

### flagged-reasons

Manage flagged reasons

- **`opera-property-config-pp-cli flagged-reasons delete-arflagged-reasons`** - <p><strong>OperationId:</strong>deleteARFlaggedReasons</p>
- **`opera-property-config-pp-cli flagged-reasons get-arflagged-reasons`** - <p><strong>OperationId:</strong>getARFlaggedReasons</p>
- **`opera-property-config-pp-cli flagged-reasons post-arflagged-reasons`** - <p><strong>OperationId:</strong>postARFlaggedReasons</p>
- **`opera-property-config-pp-cli flagged-reasons put-arflagged-reasons`** - <p><strong>OperationId:</strong>putARFlaggedReasons</p>

### flex-fields

Manage flex fields

- **`opera-property-config-pp-cli flex-fields get`** - API to fetch flex fields. <p><strong>OperationId:</strong>getFlexFields</p> <p>The maximum allowable limit for this API is <strong>50</strong>.</p>
- **`opera-property-config-pp-cli flex-fields post`** - Operation to create a flex field. <p><strong>OperationId:</strong>postFlexField</p>

### floor-types

Manage floor types

- **`opera-property-config-pp-cli floor-types delete`** - Use this API to delete floor types based on floorTypesId, floorTypesCodes. <p><strong>OperationId:</strong>deleteFloorTypes</p>
- **`opera-property-config-pp-cli floor-types get`** - Use this API to return floor types based on search criteria such as fetchInactive, codes, wildCard, description. <p><strong>OperationId:</strong>getFloorTypes</p>
- **`opera-property-config-pp-cli floor-types post`** - Use this API to create floor types. <p><strong>OperationId:</strong>postFloorTypes</p>
- **`opera-property-config-pp-cli floor-types put`** - Use this API to update Floor Types. <p><strong>OperationId:</strong>putFloorTypes</p>

### floors

Manage floors

- **`opera-property-config-pp-cli floors change`** - Use this API to update floors based on floorsId, floorsToBeChanged.Floor is referencing the story of a building that hotel rooms are located on. <p><strong>OperationId:</strong>changeFloors</p>
- **`opera-property-config-pp-cli floors get`** - Use this API to return floors based on search criteria such as hotelIds, floorCodes. Floor is referencing the story of a building that hotel rooms are located on. <p><strong>OperationId:</strong>getFloors</p>
- **`opera-property-config-pp-cli floors post`** - Use this API to create floors. Floor is referencing the story of a building that hotel rooms are located on. <p><strong>OperationId:</strong>postFloors</p>
- **`opera-property-config-pp-cli floors remove`** - Use this API to delete floors based on floorsId, hotelId. Floor is referencing the story of a building that hotel rooms are located on. <p><strong>OperationId:</strong>deleteFloors</p>

### folio-arrangement-codes

Manage folio arrangement codes

- **`opera-property-config-pp-cli folio-arrangement-codes copy`** - <p><strong>OperationId:</strong>copyFolioArrangementCodes</p>
- **`opera-property-config-pp-cli folio-arrangement-codes delete`** - <p><strong>OperationId:</strong>deleteFolioArrangementCodes</p>
- **`opera-property-config-pp-cli folio-arrangement-codes get`** - <p><strong>OperationId:</strong>getFolioArrangementCodes</p>
- **`opera-property-config-pp-cli folio-arrangement-codes post`** - <p><strong>OperationId:</strong>postFolioArrangementCodes</p>
- **`opera-property-config-pp-cli folio-arrangement-codes put`** - <p><strong>OperationId:</strong>putFolioArrangementCodes</p>

### folio-copy-legends

Manage folio copy legends

- **`opera-property-config-pp-cli folio-copy-legends get`** - Operation to fetch folio copy legends. <p><strong>OperationId:</strong>getFolioCopyLegends</p>
- **`opera-property-config-pp-cli folio-copy-legends put`** - Operation to change folio copy legends information <p><strong>OperationId:</strong>putFolioCopyLegends</p>

### folio-print-queues

Manage folio print queues

- **`opera-property-config-pp-cli folio-print-queues delete`** - Operation to remove folio print queues. <p><strong>OperationId:</strong>deleteFolioPrintQueues</p>
- **`opera-property-config-pp-cli folio-print-queues get`** - Operation to folio fetch print queues. <p><strong>OperationId:</strong>getFolioPrintQueues</p>
- **`opera-property-config-pp-cli folio-print-queues post`** - Operation to create folio print queues. <p><strong>OperationId:</strong>postFolioPrintQueues</p>
- **`opera-property-config-pp-cli folio-print-queues put`** - Operation to change folio print queues. <p><strong>OperationId:</strong>putFolioPrintQueues</p>

### folio-reports

Manage folio reports

- **`opera-property-config-pp-cli folio-reports email`** - Use this API to create an email folio report. <p><strong>OperationId:</strong>emailFolioReport</p>

### folio-type-legend-mappings

Manage folio type legend mappings

- **`opera-property-config-pp-cli folio-type-legend-mappings change-config`** - Operation to change folio type legend mappings config. <p><strong>OperationId:</strong>changeFolioTypeLegendMappingConfig</p>
- **`opera-property-config-pp-cli folio-type-legend-mappings get-config`** - Operation to fetch folio type legend mappings config. <p><strong>OperationId:</strong>getFolioTypeLegendMappingsConfig</p>
- **`opera-property-config-pp-cli folio-type-legend-mappings post-config`** - Operation to create folio type legend mappings config. <p><strong>OperationId:</strong>postFolioTypeLegendMappingConfig</p>

### folio-types-config

Manage folio types config

- **`opera-property-config-pp-cli folio-types-config delete`** - Operation to remove Folio Type Names. <p><strong>OperationId:</strong>deleteFolioTypesConfig</p>
- **`opera-property-config-pp-cli folio-types-config get`** - Operation to fetch Folio Type Names. <p><strong>OperationId:</strong>getFolioTypesConfig</p>
- **`opera-property-config-pp-cli folio-types-config post`** - Operation to Create Folio Type Names. <p><strong>OperationId:</strong>postFolioTypesConfig</p>
- **`opera-property-config-pp-cli folio-types-config put`** - Operation to change Folio Type Names. <p><strong>OperationId:</strong>putFolioTypesConfig</p>

### foreign-currencies

Manage foreign currencies

- **`opera-property-config-pp-cli foreign-currencies delete`** - Operation to remove Foreign Currencies. <p><strong>OperationId:</strong>deleteForeignCurrencies</p>
- **`opera-property-config-pp-cli foreign-currencies get`** - Operation to fetch Foreign Currencies. <p><strong>OperationId:</strong>getForeignCurrencies</p>
- **`opera-property-config-pp-cli foreign-currencies post`** - Operation to create Foreign Currencies. <p><strong>OperationId:</strong>postForeignCurrencies</p>
- **`opera-property-config-pp-cli foreign-currencies put`** - Operation to change Foreign Currencies. <p><strong>OperationId:</strong>putForeignCurrencies</p>

### function-space-rental-codes

Manage function space rental codes

- **`opera-property-config-pp-cli function-space-rental-codes change-catering-rental-codes`** - Use this API to update Catering s Rental Codes. <p><strong>OperationId:</strong>changeCateringRentalCodes</p>
- **`opera-property-config-pp-cli function-space-rental-codes get-catering-rental-codes`** - Use this API to get Catering s Rental Codes. <p><strong>OperationId:</strong>getCateringRentalCodes</p>
- **`opera-property-config-pp-cli function-space-rental-codes post-catering-rental-codes`** - Use this API to create Catering s Rental Codes. <p><strong>OperationId:</strong>postCateringRentalCodes</p>
- **`opera-property-config-pp-cli function-space-rental-codes remove-catering-rental-codes`** - Use this API to delete Catering s Rental Codes. <p><strong>OperationId:</strong>removeCateringRentalCodes</p>

### function-space-types

Manage function space types

- **`opera-property-config-pp-cli function-space-types delete`** - Use this API to delete Function Space Types. <p><strong>OperationId:</strong>deleteFunctionSpaceTypes</p>
- **`opera-property-config-pp-cli function-space-types get`** - Use this API to get Function Space Types. <p><strong>OperationId:</strong>getFunctionSpaceTypes</p>
- **`opera-property-config-pp-cli function-space-types post`** - Use this API to create Function Space Types. <p><strong>OperationId:</strong>postFunctionSpaceTypes</p>
- **`opera-property-config-pp-cli function-space-types put`** - Use this API to update Function Space Types. <p><strong>OperationId:</strong>putFunctionSpaceTypes</p>

### functionspace-locations

Manage functionspace locations

- **`opera-property-config-pp-cli functionspace-locations change-function-space-locations`** - Use this API to update function space locations. <p><strong>OperationId:</strong>changeFunctionSpaceLocations</p>
- **`opera-property-config-pp-cli functionspace-locations get-function-space-locations`** - Use this API to get detail information of function space locations. <p><strong>OperationId:</strong>getFunctionSpaceLocations</p>
- **`opera-property-config-pp-cli functionspace-locations post-function-space-locations`** - Use this API to create function space locations. <p><strong>OperationId:</strong>postFunctionSpaceLocations</p>
- **`opera-property-config-pp-cli functionspace-locations remove-function-space-locations`** - Use this API to delete function space locations. <p><strong>OperationId:</strong>removeFunctionSpaceLocations</p>

### functionspace-setup-styles

Manage functionspace setup styles

- **`opera-property-config-pp-cli functionspace-setup-styles change-function-space-setup-styles`** - Use this API to update function space setup styles. <p><strong>OperationId:</strong>changeFunctionSpaceSetupStyles</p>
- **`opera-property-config-pp-cli functionspace-setup-styles get-function-space-setup-styles`** - Use this API to get Function space setup styles. <p><strong>OperationId:</strong>getFunctionSpaceSetupStyles</p>
- **`opera-property-config-pp-cli functionspace-setup-styles post-function-space-setup-styles`** - Use this API to create function space setup styles. <p><strong>OperationId:</strong>postFunctionSpaceSetupStyles</p>
- **`opera-property-config-pp-cli functionspace-setup-styles remove-function-space-setup-styles`** - Use this API to delete function space setup styles. <p><strong>OperationId:</strong>removeFunctionSpaceSetupStyles</p>

### functionspaces

Manage functionspaces

- **`opera-property-config-pp-cli functionspaces get-function-space`** - Retrieve detailed information on function spaces, for example Meeting Room. <p><strong>OperationId:</strong>getFunctionSpace</p> <p>The maximum allowable limit for this API is <strong>25</strong>.</p>

### gender-types

Manage gender types

- **`opera-property-config-pp-cli gender-types delete`** - Use this API to delete Gender Types. <p><strong>OperationId:</strong>deleteGenderTypes</p>
- **`opera-property-config-pp-cli gender-types get`** - Use this API to get Gender Types. <p><strong>OperationId:</strong>getGenderTypes</p>
- **`opera-property-config-pp-cli gender-types post`** - Use this API to create Gender Types. <p><strong>OperationId:</strong>postGenderTypes</p>
- **`opera-property-config-pp-cli gender-types put`** - Use this API to update Gender Type. <p><strong>OperationId:</strong>putGenderTypes</p>

### generates

Manage generates

- **`opera-property-config-pp-cli generates post-transaction`** - Use this API to create transaction generates for a specific hotel. Generates are rules used to calculate and post additional charges, such as service charges and taxes, when a particular sales charge transaction code is posted to guest, package or AR ledgers. <p><strong>OperationId:</strong>postTransactionGenerates</p>
- **`opera-property-config-pp-cli generates put-transaction`** - Use this API to update transaction generates for a specific hotel. Generates are rules used to calculate and post additional charges, such as service charges and taxes, when a particular sales charge transaction code is posted to guest, package or AR ledgers. <p><strong>OperationId:</strong>putTransactionGenerates</p>

### generic-reports

Manage generic reports

- **`opera-property-config-pp-cli generic-reports change`** - Use this API to update generic reports. <p><strong>OperationId:</strong>changeGenericReports</p>
- **`opera-property-config-pp-cli generic-reports delete`** - Use this API to delete generic reports based on hotelId, Id, contextId. <p><strong>OperationId:</strong>deleteGenericReports</p>
- **`opera-property-config-pp-cli generic-reports post`** - Use this API to create generic reports. <p><strong>OperationId:</strong>postGenericReports</p>

### global-action-codes

Manage global action codes

- **`opera-property-config-pp-cli global-action-codes change`** - Use this API to update Global Action Codes. <p><strong>OperationId:</strong>changeGlobalActionCodes</p>
- **`opera-property-config-pp-cli global-action-codes get`** - Use this API to get Global Action Codes. <p><strong>OperationId:</strong>getGlobalActionCodes</p>
- **`opera-property-config-pp-cli global-action-codes post`** - Use this API to create Global Action Codes. <p><strong>OperationId:</strong>postGlobalActionCodes</p>
- **`opera-property-config-pp-cli global-action-codes remove`** - Use this API to delete Global Action Codes. <p><strong>OperationId:</strong>removeGlobalActionCodes</p>

### global-alerts

Manage global alerts

- **`opera-property-config-pp-cli global-alerts copy`** - Copy a Global Alert for a property. <p><strong>OperationId:</strong>copyGlobalAlerts</p>
- **`opera-property-config-pp-cli global-alerts delete`** - Delete a Global Alert for a property. <p><strong>OperationId:</strong>deleteGlobalAlerts</p>
- **`opera-property-config-pp-cli global-alerts get`** - Retrieve all configured Global Alerts for a property. <p><strong>OperationId:</strong>getGlobalAlerts</p>

### global-exchange-rates

Manage global exchange rates

- **`opera-property-config-pp-cli global-exchange-rates delete`** - Operation to Delete Global Exchange Rates. <p><strong>OperationId:</strong>deleteGlobalExchangeRates</p>
- **`opera-property-config-pp-cli global-exchange-rates get-info`** - You can use this API to retrieve global exchange rate information for a chain. You can search by Currency Code and exchange types. Results can include past, current and future exchange rate information for a currency. <p><strong>OperationId:</strong>getGlobalExchangeRatesInfo</p>
- **`opera-property-config-pp-cli global-exchange-rates set`** - The operation sets global exchange rates. <p><strong>OperationId:</strong>setGlobalExchangeRates</p>

### group-arrangement-codes

Manage group arrangement codes

- **`opera-property-config-pp-cli group-arrangement-codes copy`** - <p><strong>OperationId:</strong>copyGroupArrangementCodes</p>
- **`opera-property-config-pp-cli group-arrangement-codes delete`** - <p><strong>OperationId:</strong>deleteGroupArrangementCodes</p>
- **`opera-property-config-pp-cli group-arrangement-codes get`** - <p><strong>OperationId:</strong>getGroupArrangementCodes</p>
- **`opera-property-config-pp-cli group-arrangement-codes post`** - <p><strong>OperationId:</strong>postGroupArrangementCodes</p>
- **`opera-property-config-pp-cli group-arrangement-codes put`** - <p><strong>OperationId:</strong>putGroupArrangementCodes</p>

### guarantee-code-templates

Manage guarantee code templates

- **`opera-property-config-pp-cli guarantee-code-templates change-template-guarantee-code`** - Use this API to update template Guarantee Code. <p><strong>OperationId:</strong>changeTemplateGuaranteeCode</p>
- **`opera-property-config-pp-cli guarantee-code-templates delete-template-guarantee-code`** - Use this API to delete template Guarantee Code. <p><strong>OperationId:</strong>deleteTemplateGuaranteeCode</p>
- **`opera-property-config-pp-cli guarantee-code-templates get-template-guarantee-codes`** - Use this API to get template Guarantee Codes. <p><strong>OperationId:</strong>getTemplateGuaranteeCodes</p>
- **`opera-property-config-pp-cli guarantee-code-templates post-template-guarantee-code`** - Use this API to create template Guarantee Code. <p><strong>OperationId:</strong>postTemplateGuaranteeCode</p>

### guarantee-codes

Manage guarantee codes

- **`opera-property-config-pp-cli guarantee-codes change`** - Use this API to update Guarantee Code. <p><strong>OperationId:</strong>changeGuaranteeCode</p>
- **`opera-property-config-pp-cli guarantee-codes delete`** - Use this API to delete Guarantee Code. <p><strong>OperationId:</strong>deleteGuaranteeCode</p>
- **`opera-property-config-pp-cli guarantee-codes get`** - Use this API to get Guarantee Codes. <p><strong>OperationId:</strong>getGuaranteeCodes</p>
- **`opera-property-config-pp-cli guarantee-codes post`** - Use this API to create Guarantee Code. <p><strong>OperationId:</strong>postGuaranteeCode</p>

### guest-messages

Manage guest messages

- **`opera-property-config-pp-cli guest-messages delete-templates`** - Delete an existing Guest Message Template. <p><strong>OperationId:</strong>deleteGuestMessageTemplates</p>
- **`opera-property-config-pp-cli guest-messages get-templates`** - Retrieve the configured Guest Message Templates. <p><strong>OperationId:</strong>getGuestMessageTemplates</p>
- **`opera-property-config-pp-cli guest-messages post-templates`** - Message templates enable you to define standard message texts within OPERA Cloud to ensure consistency in the format of guest messages. You can use this API to create a new Guest Message Template. <p><strong>OperationId:</strong>postGuestMessageTemplates</p>
- **`opera-property-config-pp-cli guest-messages put-templates`** - Update an existing Guest Message Template. <p><strong>OperationId:</strong>putGuestMessageTemplates</p>

### guest-statuses

Manage guest statuses

- **`opera-property-config-pp-cli guest-statuses change`** - Use this API to update Guest Statuses. <p><strong>OperationId:</strong>changeGuestStatuses</p>
- **`opera-property-config-pp-cli guest-statuses get`** - Use this API to get Guest Statuses. <p><strong>OperationId:</strong>getGuestStatuses</p>
- **`opera-property-config-pp-cli guest-statuses post`** - Use this API to create Guest Statuses. <p><strong>OperationId:</strong>postGuestStatuses</p>
- **`opera-property-config-pp-cli guest-statuses remove`** - Use this API to delete Guest Statuses. <p><strong>OperationId:</strong>removeGuestStatuses</p>

### guest-titles

Manage guest titles

- **`opera-property-config-pp-cli guest-titles delete`** - Use this API to delete Guest Titles. <p><strong>OperationId:</strong>deleteGuestTitles</p>
- **`opera-property-config-pp-cli guest-titles get`** - Use this API to get Guest Titles. <p><strong>OperationId:</strong>getGuestTitles</p>
- **`opera-property-config-pp-cli guest-titles post`** - Use this API to create Guest Titles. <p><strong>OperationId:</strong>postGuestTitles</p>
- **`opera-property-config-pp-cli guest-titles put`** - Use this API to update Guest Titles. <p><strong>OperationId:</strong>putGuestTitles</p>

### guest-types

Manage guest types

- **`opera-property-config-pp-cli guest-types change`** - Use this API to update Guest Types. <p><strong>OperationId:</strong>changeGuestTypes</p>
- **`opera-property-config-pp-cli guest-types get`** - Use this API to get Guest Types. <p><strong>OperationId:</strong>getGuestTypes</p>
- **`opera-property-config-pp-cli guest-types post`** - Use this API to create Guest Types. <p><strong>OperationId:</strong>postGuestTypes</p>
- **`opera-property-config-pp-cli guest-types remove`** - Use this API to delete Guest Types. <p><strong>OperationId:</strong>removeGuestTypes</p>

### gui-number-rules

Manage gui number rules

- **`opera-property-config-pp-cli gui-number-rules get-guinumber-rules`** - Operation to fetch GUI Number rules <p><strong>OperationId:</strong>getGUINumberRules</p>
- **`opera-property-config-pp-cli gui-number-rules put-guinumber-rules`** - Operation to change GUI Number rules <p><strong>OperationId:</strong>putGUINumberRules</p>

### hotel-adjustment-codes

Manage hotel adjustment codes

- **`opera-property-config-pp-cli hotel-adjustment-codes copy-adjustment-codes`** - Operation to copy Adjustment Codes. <p><strong>OperationId:</strong>copyAdjustmentCodes</p>
- **`opera-property-config-pp-cli hotel-adjustment-codes delete-adjustment-codes`** - Operation to remove Adjustment Codes. <p><strong>OperationId:</strong>deleteAdjustmentCodes</p>
- **`opera-property-config-pp-cli hotel-adjustment-codes get-adjustment-codes`** - Operation to fetch Adjustment Codes. <p><strong>OperationId:</strong>getAdjustmentCodes</p>
- **`opera-property-config-pp-cli hotel-adjustment-codes post-adjustment-codes`** - Operation to create Adjustment Codes. <p><strong>OperationId:</strong>postAdjustmentCodes</p>
- **`opera-property-config-pp-cli hotel-adjustment-codes put-adjustment-codes`** - Operation to change Adjustment Codes. <p><strong>OperationId:</strong>putAdjustmentCodes</p>

### hotel-categories

Manage hotel categories

- **`opera-property-config-pp-cli hotel-categories change`** - . <p><strong>OperationId:</strong>changeHotelCategories</p>
- **`opera-property-config-pp-cli hotel-categories get`** - . <p><strong>OperationId:</strong>getHotelCategories</p>
- **`opera-property-config-pp-cli hotel-categories post`** - . <p><strong>OperationId:</strong>postHotelCategories</p>
- **`opera-property-config-pp-cli hotel-categories remove`** - . <p><strong>OperationId:</strong>removeHotelCategories</p>

### hotel-details

Manage hotel details

- **`opera-property-config-pp-cli hotel-details change-template`** - Use this API to update hotel details specified at the template level. <p><strong>OperationId:</strong>changeTemplateHotelDetails</p>
- **`opera-property-config-pp-cli hotel-details copy`** - Use this API to copy template hotel details to other properties. <p><strong>OperationId:</strong>copyHotelDetails</p>
- **`opera-property-config-pp-cli hotel-details get-template`** - Use this API to get hotel details specified at the template level. <p><strong>OperationId:</strong>getTemplateHotelDetails</p>
- **`opera-property-config-pp-cli hotel-details post-template`** - Use this API to create hotel details at the template level. <p><strong>OperationId:</strong>postTemplateHotelDetails</p>
- **`opera-property-config-pp-cli hotel-details remove-template`** - Use this API to delete hotel details specified at the template level. <p><strong>OperationId:</strong>removeTemplateHotelDetails</p>

### hotel-inerface

Manage hotel inerface

- **`opera-property-config-pp-cli hotel-inerface post-hotel-interface`** - <p><strong>OperationId:</strong>postHotelInterface</p>
- **`opera-property-config-pp-cli hotel-inerface put-hotel-interface`** - <p><strong>OperationId:</strong>putHotelInterface</p>

### hotel-interface-types

Manage hotel interface types

- **`opera-property-config-pp-cli hotel-interface-types get-hotel-interfaces`** - <p><strong>OperationId:</strong>getHotelInterfaces</p>

### hotel-payment-methods

Manage hotel payment methods

- **`opera-property-config-pp-cli hotel-payment-methods copy-payment-methods`** - Operation to copy payment methods. <p><strong>OperationId:</strong>copyPaymentMethods</p>
- **`opera-property-config-pp-cli hotel-payment-methods get-payment-methods`** - Operation to fetch payment methods. <p><strong>OperationId:</strong>getPaymentMethods</p>
- **`opera-property-config-pp-cli hotel-payment-methods post-payment-methods`** - Operation to create payment methods. <p><strong>OperationId:</strong>postPaymentMethods</p>
- **`opera-property-config-pp-cli hotel-payment-methods put-payment-methods`** - Operation to change payment methods. <p><strong>OperationId:</strong>putPaymentMethods</p>

### hotel-tax-types

Manage hotel tax types

- **`opera-property-config-pp-cli hotel-tax-types copy-tax-types`** - Operation to copy Tax Types. <p><strong>OperationId:</strong>copyTaxTypes</p>
- **`opera-property-config-pp-cli hotel-tax-types delete-tax-types`** - Operation to remove Tax Types. <p><strong>OperationId:</strong>deleteTaxTypes</p>
- **`opera-property-config-pp-cli hotel-tax-types get-tax-types`** - Operation to fetch Tax Types. <p><strong>OperationId:</strong>getTaxTypes</p>
- **`opera-property-config-pp-cli hotel-tax-types post-tax-types`** - Operation to create Tax Types. <p><strong>OperationId:</strong>postTaxTypes</p>
- **`opera-property-config-pp-cli hotel-tax-types put-tax-types`** - Operation to change Tax Types. <p><strong>OperationId:</strong>putTaxTypes</p>

### hotel-vouchers-config

Manage hotel vouchers config

- **`opera-property-config-pp-cli hotel-vouchers-config copy-vouchers-config`** - Operation to copy Vouchers Config. <p><strong>OperationId:</strong>copyVouchersConfig</p>

### hotels

Manage hotels


### identification-countries

Manage identification countries

- **`opera-property-config-pp-cli identification-countries delete`** - Use this API to delete Identification Countries. <p><strong>OperationId:</strong>deleteIdentificationCountries</p>
- **`opera-property-config-pp-cli identification-countries get`** - Use this API to get Identification Countries. <p><strong>OperationId:</strong>getIdentificationCountries</p>
- **`opera-property-config-pp-cli identification-countries post`** - Use this API to create Identification Countries. <p><strong>OperationId:</strong>postIdentificationCountries</p>
- **`opera-property-config-pp-cli identification-countries put`** - Use this API to update Identification Countries. <p><strong>OperationId:</strong>putIdentificationCountries</p>

### identification-types

Manage identification types

- **`opera-property-config-pp-cli identification-types delete`** - Use this API to delete Identification Types. <p><strong>OperationId:</strong>deleteIdentificationTypes</p>
- **`opera-property-config-pp-cli identification-types get`** - Use this API to get Identification Types. <p><strong>OperationId:</strong>getIdentificationTypes</p>
- **`opera-property-config-pp-cli identification-types post`** - Use this API to create Identification Types. <p><strong>OperationId:</strong>postIdentificationTypes</p>
- **`opera-property-config-pp-cli identification-types put`** - Use this API to update Identification Types. <p><strong>OperationId:</strong>putIdentificationTypes</p>

### iframes

Manage iframes

- **`opera-property-config-pp-cli iframes get-domain`** - Use this to retrieve iframe domain allowlist. <p><strong>OperationId:</strong>getIframeDomain</p>
- **`opera-property-config-pp-cli iframes get-domains`** - Use this to retrieve iframe domain allowlist. <p><strong>OperationId:</strong>getIframeDomains</p>
- **`opera-property-config-pp-cli iframes post-domains`** - Use this operation to add new Iframe domain. <p><strong>OperationId:</strong>postIframeDomains</p>
- **`opera-property-config-pp-cli iframes put-domain`** - Use this operation to add new Iframe domain. <p><strong>OperationId:</strong>putIframeDomain</p>
- **`opera-property-config-pp-cli iframes remove-domain`** - Delete selected Iframe domain details with this API. <p><strong>OperationId:</strong>removeIframeDomain</p>

### images

Manage images

- **`opera-property-config-pp-cli images get`** - Use this API to return an image based on search criteria such as linkId, linkIdContext, linkIdType, imageCode, imageParameterCode, imageParameterValue, languageCode, imageStyle, imageId, imageIdContext, imageIdType, base64.  <p><strong>OperationId:</strong>getImage</p>
- **`opera-property-config-pp-cli images remove`** - Use this API to delete an image based on parameters such as imageCode, imageSet, imageId, imageIdContext, imageIdType. <p><strong>OperationId:</strong>removeImage</p>
- **`opera-property-config-pp-cli images upload`** - You can use this API to upload an image for the suppored image code types <p><strong>OperationId:</strong>uploadImage</p>

### immigration-statuses

Manage immigration statuses

- **`opera-property-config-pp-cli immigration-statuses change`** - Use this API to update Immigration Statuses. <p><strong>OperationId:</strong>changeImmigrationStatuses</p>
- **`opera-property-config-pp-cli immigration-statuses get`** - Use this API to get Immigration Statuses. <p><strong>OperationId:</strong>getImmigrationStatuses</p>
- **`opera-property-config-pp-cli immigration-statuses post`** - Use this API to create Immigration Statuses. <p><strong>OperationId:</strong>postImmigrationStatuses</p>
- **`opera-property-config-pp-cli immigration-statuses remove`** - Use this API to delete Immigration Statuses. <p><strong>OperationId:</strong>removeImmigrationStatuses</p>

### industry-codes

Manage industry codes

- **`opera-property-config-pp-cli industry-codes delete`** - Use this API to delete Industry Codes. <p><strong>OperationId:</strong>deleteIndustryCodes</p>
- **`opera-property-config-pp-cli industry-codes get`** - Use this API to get Industry Codes. <p><strong>OperationId:</strong>getIndustryCodes</p>
- **`opera-property-config-pp-cli industry-codes post`** - Use this API to create Industry Codes. <p><strong>OperationId:</strong>postIndustryCodes</p>
- **`opera-property-config-pp-cli industry-codes put`** - Use this API to update Industry Codes. <p><strong>OperationId:</strong>putIndustryCodes</p>

### influence-codes

Manage influence codes

- **`opera-property-config-pp-cli influence-codes delete`** - Use this API to delete Influence Codes. <p><strong>OperationId:</strong>deleteInfluenceCodes</p>
- **`opera-property-config-pp-cli influence-codes get`** - Use this API to get Influence Codes. <p><strong>OperationId:</strong>getInfluenceCodes</p>
- **`opera-property-config-pp-cli influence-codes post`** - Use this API to create Influence Codes. <p><strong>OperationId:</strong>postInfluenceCodes</p>
- **`opera-property-config-pp-cli influence-codes put`** - Use this API to update Influence Codes. <p><strong>OperationId:</strong>putInfluenceCodes</p>

### interface-controller-registry

Manage interface controller registry

- **`opera-property-config-pp-cli interface-controller-registry get-hotel-interface-registry`** - <p><strong>OperationId:</strong>getHotelInterfaceControllerRegistry</p>

### interface-errors

Manage interface errors

- **`opera-property-config-pp-cli interface-errors get-hotel`** - <p><strong>OperationId:</strong>getHotelInterfaceErrors</p>

### interface-failed-messages

Manage interface failed messages

- **`opera-property-config-pp-cli interface-failed-messages get-hotel`** - <p><strong>OperationId:</strong>getHotelInterfaceFailedMessages</p>

### interface-rights

Manage interface rights

- **`opera-property-config-pp-cli interface-rights delete`** - <p><strong>OperationId:</strong>deleteInterfaceRight</p>
- **`opera-property-config-pp-cli interface-rights get`** - <p><strong>OperationId:</strong>getInterfaceRights</p>
- **`opera-property-config-pp-cli interface-rights put`** - <p><strong>OperationId:</strong>putInterfaceRight</p>

### interface-schemas

Manage interface schemas

- **`opera-property-config-pp-cli interface-schemas get-hotel`** - <p><strong>OperationId:</strong>getHotelInterfaceSchemas</p>

### interfaces

Manage interfaces


### inventory-items

Manage inventory items

- **`opera-property-config-pp-cli inventory-items delete-templates`** - Delete Item Inventory template. <p><strong>OperationId:</strong>deleteInventoryItemTemplates</p>
- **`opera-property-config-pp-cli inventory-items get-templates`** - Retrieve a list of Item Inventory templates that exist for a property. <p><strong>OperationId:</strong>getInventoryItemTemplates</p>
- **`opera-property-config-pp-cli inventory-items post-templates`** - Create an Item Inventory template. <p><strong>OperationId:</strong>postInventoryItemTemplates</p>
- **`opera-property-config-pp-cli inventory-items put-templates`** - Change Item Inventory template. <p><strong>OperationId:</strong>putInventoryItemTemplates</p>

### item-classes

Manage item classes

- **`opera-property-config-pp-cli item-classes copy`** - You can use this API to copy item classes. <p><strong>OperationId:</strong>copyItemClasses</p>
- **`opera-property-config-pp-cli item-classes delete`** - This API allows you to delete an existing Item Classes for a property. <p><strong>OperationId:</strong>deleteItemClasses</p>
- **`opera-property-config-pp-cli item-classes get`** - This API will allow you to fetch all existing Item Classes for a property. Items are categorized into logical entities called Item Classes. Item Classes assist you in filtering when selecting and grouping items on the Banquet Event Order (BEO). For example, you might have an item class for different kinds of audio visual equipment, for floral decorations, for recreational equipment, and so on.  <p><strong>OperationId:</strong>getItemClasses</p>
- **`opera-property-config-pp-cli item-classes post`** - You can use this API to create item classes. <p><strong>OperationId:</strong>postItemClasses</p>
- **`opera-property-config-pp-cli item-classes put`** - This API allows you to update existing Item Classes for a property. <p><strong>OperationId:</strong>putItemClasses</p>

### item-pools

Manage item pools

- **`opera-property-config-pp-cli item-pools post`** - You can create Item Pools, whereby you are grouping Item Inventories into a group.  For example you might have a Item Pool for a Promotional Package where the guest receives a number of Item Inventories; thus creating a group enables you to easily manage this. <p><strong>OperationId:</strong>postItemPools</p>
- **`opera-property-config-pp-cli item-pools put`** - Change/update an Item Pool that is already configured for a property. <p><strong>OperationId:</strong>putItemPools</p>

### job-titles

Manage job titles

- **`opera-property-config-pp-cli job-titles change-template`** - Use this API to update template job titles. <p><strong>OperationId:</strong>changeTemplateJobTitles</p>
- **`opera-property-config-pp-cli job-titles get-template`** - Use this API to get template job titles. <p><strong>OperationId:</strong>getTemplateJobTitles</p>
- **`opera-property-config-pp-cli job-titles post-template`** - Use this API to create new template job titles. <p><strong>OperationId:</strong>postTemplateJobTitles</p>
- **`opera-property-config-pp-cli job-titles remove-template`** - Use this API to delete template job titles. <p><strong>OperationId:</strong>removeTemplateJobTitles</p>

### keyword-types

Manage keyword types

- **`opera-property-config-pp-cli keyword-types delete`** - Use this API to delete Keyword Types. <p><strong>OperationId:</strong>deleteKeywordTypes</p>
- **`opera-property-config-pp-cli keyword-types get`** - Use this API to get Keyword Types. <p><strong>OperationId:</strong>getKeywordTypes</p>
- **`opera-property-config-pp-cli keyword-types post`** - Use this API to create Keyword Types. <p><strong>OperationId:</strong>postKeywordTypes</p>
- **`opera-property-config-pp-cli keyword-types put`** - Use this API to update Keyword Types. <p><strong>OperationId:</strong>putKeywordTypes</p>

### languages

Manage languages

- **`opera-property-config-pp-cli languages change`** - Update a Language. <p><strong>OperationId:</strong>changeLanguages</p>
- **`opera-property-config-pp-cli languages get`** - Use this API to get Languages. <p><strong>OperationId:</strong>getLanguages</p>
- **`opera-property-config-pp-cli languages post`** - Use this API to create Languages. <p><strong>OperationId:</strong>postLanguages</p>
- **`opera-property-config-pp-cli languages remove`** - Use this API to delete a Language. <p><strong>OperationId:</strong>removeLanguages</p>

### list-of-values

Manage list of values

- **`opera-property-config-pp-cli list-of-values get`** - Use this API to return the list of values for the given name of the LOV based on search criteria such as name, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getListOfValues</p>
- **`opera-property-config-pp-cli list-of-values get-action-types-lov`** - Use this API to return the list of values for action types based on search criteria such as module, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getActionTypesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-activities-lov`** - Use this API to return the list of values for activities for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getActivitiesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-activity-config-types-lov`** - Use this API to return the list of values for activities config types for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getActivityConfigTypesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-activity-locations-lov`** - Use this API to return the list of values for activity locations for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getActivityLocationsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-activity-status-lov`** - Use this API to return the list of values for activity status for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getActivityStatusLOV</p>
- **`opera-property-config-pp-cli list-of-values get-activity-types-lov`** - Use this API to return the list of values for activity types for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getActivityTypesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-address-format-elements-lov`** - Use this API to return the list of values for address format elements based on search criteria such as salesFormat, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getAddressFormatElementsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-adsecho-token-lov`** - Use this API to return the list of values for ADSEcho token based on search criteria such as errorType, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getADSEchoTokenLOV</p>
- **`opera-property-config-pp-cli list-of-values get-adsstatus-lov`** - Use this API to return the list of values for ADSStatus based on search criteria such as errorType, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getADSStatusLOV</p>
- **`opera-property-config-pp-cli list-of-values get-agent-accounts-lov`** - Use this API to return the list of values for agent accounts for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getAgentAccountsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-agent-source-cities-lov`** - Use this API to return the list of values for agent source cities for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getAgentSourceCitiesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-agent-source-resv-cities-lov`** - Use this API to return the list of values for agent source reservation cities for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getAgentSourceResvCitiesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-alert-codes-lov`** - Use this API to return the list of values for alert codes for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getAlertCodesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-all-revenue-types-lov`** - Use this API to return the list of values for all revenue types based on search criteria such as interfaceId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getAllRevenueTypesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-allowed-hotel-interface-rights-lov`** - Use this API to return the list of values for allowed hotel interface rights for a specific property based on search criteria such as interfaceRowId, interfaceType, hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getAllowedHotelInterfaceRightsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-alternate-hotel-codes-lov`** - Use this API to return the list of values for alternate hotel codes for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getAlternateHotelCodesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-amenities-lov`** - Use this API to return the list of values for amenities for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getAmenitiesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-application-modules-lov`** - Use this API to return the list of values for application modules for a specific property based on search criteria such as relModuleName, hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getApplicationModulesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-application-settings-lov`** - Use this API to return the list of values for application settings based on search criteria such as settingName, levelCode, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getApplicationSettingsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-araccount-types-lov`** - Use this API to return the list of values for ARAccount types for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getARAccountTypesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-arcredit-cards-lov`** - Use this API to return the list of values for ARCredit cards for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getARCreditCardsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-arrangement-code-lov`** - Use this API to return the list of values for arrangement codes for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getArrangementCodeLOV</p>
- **`opera-property-config-pp-cli list-of-values get-arrangement-codes-number-lov`** - Use this API to return the list of values for arrangement code numbers based on search criteria such as type, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getArrangementCodesNumberLOV</p>
- **`opera-property-config-pp-cli list-of-values get-article-codes-lov`** - Use this API to return the list of values for article codes for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getArticleCodesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-assign-rooms-lov`** - Use this API to return the list of values for assign rooms for a specific property based on search criteria such as room, hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getAssignRoomsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-attractions-lov`** - Use this API to return the list of values for attractions for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getAttractionsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-authorizer-lov`** - Use this API to return the list of values for authorizers for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getAuthorizerLOV</p>
- **`opera-property-config-pp-cli list-of-values get-auto-number-generator-lov`** - Use this API to return the list of values for auto number generator based on search criteria such as number, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getAutoNumberGeneratorLOV</p>
- **`opera-property-config-pp-cli list-of-values get-auto-trace-expression-fields-lov`** - Use this API to return the list of values for auto trace expression fields based on search criteria such as traceGroup, tableName, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getAutoTraceExpressionFieldsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-available-export-templates-lov`** - Use this API to return the list of values for available export templates for a specific property based on search criteria such as fileGroup, hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getAvailableExportTemplatesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-available-profile-owner-rooms-lov`** - Use this API to return the list of values for available profile owner rooms for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getAvailableProfileOwnerRoomsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-available-room-components-lov`** - Use this API to return the list of values for available room components for a specific property based on search criteria such as roomNumber, roomType, hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getAvailableRoomComponentsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-available-room-type-components-lov`** - Use this API to return the list of values for available room type components for a specific property based on search criteria such as roomType, hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getAvailableRoomTypeComponentsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-available-script-languages-lov`** - Use this API to return the list of values for available script languages for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getAvailableScriptLanguagesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-award-codes-lov`** - Use this API to return the list of values for award codes for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getAwardCodesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-award-codes-multi-hotel-lov`** - Use this API to return the list of values for award codes multi hotel for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getAwardCodesMultiHotelLOV</p>
- **`opera-property-config-pp-cli list-of-values get-award-mktg-codes-lov`** - Use this API to return the list of values for award marketing codes for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getAwardMktgCodesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-award-payment-lov`** - Use this API to return the list of values for award payments for a specific property based on search criteria such as membershipType, hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getAwardPaymentLOV</p>
- **`opera-property-config-pp-cli list-of-values get-bank-accounts-for-reports-lov`** - Use this API to return the list of values for bank accounts for reports for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getBankAccountsForReportsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-bank-accounts-lov`** - Use this API to return the list of values for bank accounts for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getBankAccountsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-banquet-printing-method-lov`** - Use this API to return the list of values for banquet printing methods for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getBanquetPrintingMethodLOV</p>
- **`opera-property-config-pp-cli list-of-values get-billing-instructions-lov`** - Use this API to return the list of values for billing instructions for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getBillingInstructionsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-block-booking-statuses-lov`** - Use this API to return the list of values for block booking statuses based on search criteria such as blockId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getBlockBookingStatusesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-block-cat-next-statuses-lov`** - Use this API to return the list of values for block cat next statuses based on search criteria such as catStatus, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getBlockCatNextStatusesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-block-codes-by-arrival-date-lov`** - Use this API to return the list of values for block codes by arrival date for a specific property based on search criteria such as arrivalDate, hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getBlockCodesByArrivalDateLOV</p>
- **`opera-property-config-pp-cli list-of-values get-block-codes-fin-operations-lov`** - Use this API to return the list of values for hotel block codes financial operations for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getBlockCodesFinOperationsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-block-codes-lov`** - Use this API to return the list of values for block codes for a specific property based on search criteria such as endDate, beginDate, hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getBlockCodesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-block-current-statuses-lov`** - Use this API to return the list of values for block current statuses based on search criteria such as blockId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getBlockBookingStatusesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-block-event-ids-lov`** - Use this API to return the list of values for block event Ids for a specific property based on search criteria such as blockId, hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getBlockEventIdsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-block-events-lov`** - Use this API to return the list of values for hotel block events for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getBlockEventsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-block-ids-lov`** - Use this API to return the list of values for block Ids for a specific property based on search criteria such as endDate, beginDate, hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getBlockIdsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-block-mode-lov-lov`** - Use this API to return the list of values for block modes for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getBlockModeLovLOV</p>
- **`opera-property-config-pp-cli list-of-values get-block-next-statuses-lov`** - Use this API to return the list of values for block next statuses based on search criteria such as bookingStatus, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getBlockNextStatusesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-block-payment-methods-lov`** - Use this API to return the list of values for block payment methods for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getBlockPaymentMethodsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-block-rate-codes-lov`** - Use this API to return the list of values for block rate codes for a specific property based on search criteria such as negotiatedOnly, endDate, beginDate, hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getBlockRateCodesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-block-rates-lov`** - Use this API to return the list of values for block rates for a specific property based on search criteria such as blockId, departure, arrival, hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getBlockRatesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-block-reservation-types-lov`** - Use this API to return the list of values for block reservation types for a specific property based on search criteria such as bookingStatus, hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getBlockReservationTypesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-booking-channel-rate-plans-lov`** - Use this API to return the list of values for booking channel rate plans for a specific property based on search criteria such as channel, hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getBookingChannelRatePlansLOV</p>
- **`opera-property-config-pp-cli list-of-values get-booking-channel-room-types-lov`** - Use this API to return the list of values for booking channel room types based on search criteria such as channel, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getBookingChannelRoomTypesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-booking-types-individuals-lov`** - Use this API to return the list of values for booking types individuals for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getBookingTypesIndividualsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-budget-forecast-codes-lov`** - Use this API to return the list of values for budget forecast codes for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getBudgetForecastCodesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-budget-rate-codes-lov`** - Use this API to return the list of values for budget rate codes for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getBudgetRateCodesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-business-event-action-type-ext-dblov`** - Use this API to return the list of values for business event action type external databases for a specific property based on search criteria such as databaseId, extSystem, module, hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getBusinessEventActionTypeExtDBLOV</p>
- **`opera-property-config-pp-cli list-of-values get-business-event-action-type-lov`** - Use this API to return the list of values for business event action types for a specific property based on search criteria such as module, extSystem, hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getBusinessEventActionTypeLOV</p>
- **`opera-property-config-pp-cli list-of-values get-campaign-activity-types-lov`** - Use this API to return the list of values for campaign activity types for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getCampaignActivityTypesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-cash-register-idlov`** - Use this API to return the list of values for cash register ids for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getCashRegisterIDLOV</p>
- **`opera-property-config-pp-cli list-of-values get-cashier-hotels-lov`** - Use this API to return the list of values for cashier hotels based on search criteria such as cashierId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getCashierHotelsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-cat-budget-type-event-codes-lov`** - Use this API to return the list of values for catering budget type event codes for a specific property based on search criteria such as catBudgetType, hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getCatBudgetTypeEventCodesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-cat-budget-type-market-codes-lov`** - Use this API to return the list of values for catering budget type market codes for a specific property based on search criteria such as catBudgetType, hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getCatBudgetTypeMarketCodesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-cat-budget-type-meal-codes-lov`** - Use this API to return the list of values for catering budget type meal codes for a specific property based on search criteria such as catBudgetType, hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getCatBudgetTypeMealCodesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-cat-budget-type-revenue-codes-lov`** - Use this API to return the list of values for catering budget type revenue codes for a specific property based on search criteria such as catBudgetType, hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getCatBudgetTypeRevenueCodesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-catering-budget-types-lov`** - Use this API to return the list of values for catering budget types based on search criteria such as active, catering, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getCateringBudgetTypesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-catering-codes-lov`** - Use this API to return the list of values for catering codes based on search criteria such as codeType, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getCateringCodesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-catering-event-status-lov`** - Use this API to return the list of values for catering event status based on search criteria such as waitList, newEvent, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getCateringEventStatusLOV</p>
- **`opera-property-config-pp-cli list-of-values get-catering-package-codes-lov`** - Use this API to return the list of values for catering package codes for a specific property based on search criteria such as hotelId, radioType, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getCateringPackageCodesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-catering-package-price-codes-lov`** - Use this API to return the list of values for catering package price codes for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getCateringPackagePriceCodesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-catering-package-revenue-config-event-type-lov`** - Use this API to return the list of values for catering package revenue config event types based on search criteria such as pkgLinkId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getCateringPackageRevenueConfigEventTypeLOV</p>
- **`opera-property-config-pp-cli list-of-values get-catering-package-revenue-event-type-lov`** - Use this API to return the list of values for catering package revenue event types based on search criteria such as pkgId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getCateringPackageRevenueEventTypeLOV</p>
- **`opera-property-config-pp-cli list-of-values get-catering-setup-styles-lov`** - Use this API to return the list of values for catering setup styles for a specific property based on search criteria such as space, hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getCateringSetupStylesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-catering-status-codes-lov`** - Use this API to return the list of values for catering status codes based on search criteria such as exclusionList, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getCateringStatusCodesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-chain-languages-lov`** - Use this API to return the list of values for chain languages based on search criteria such as chainCode, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getChainLanguagesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-channel-card-type-mapping-card-type-lov`** - Use this API to return the list of values for channel card type mappings for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getChannelCardTypeMappingCardTypeLOV</p>
- **`opera-property-config-pp-cli list-of-values get-channel-card-type-mapping-channel-card-type-lov`** - Use this API to return the list of values for channel card type mappings based on search criteria such as cardType, gdsHost, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getChannelCardTypeMappingChannelCardTypeLOV</p>
- **`opera-property-config-pp-cli list-of-values get-channel-card-type-mapping-gds-host-lov`** - Use this API to return the list of values for channel card type mappings gds host for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getChannelCardTypeMappingGdsHostLOV</p>
- **`opera-property-config-pp-cli list-of-values get-channel-config-rate-codes-lov`** - Use this API to return the list of values for channel configuration rate codes for a specific property based on search criteria such as roomType, bookingChannelCode, hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getChannelConfigRateCodesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-channel-parameters-lov`** - Use this API to return the list of values for channel parameters based on search criteria such as channelCode, settingName, levelType, levelCode, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getChannelParametersLOV</p>
- **`opera-property-config-pp-cli list-of-values get-claim-membership-details-lov`** - Use this API to return the list of values for claim membership details based on search criteria such as profileId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getClaimMembershipDetailsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-commission-code-lov`** - Use this API to return the list of values for commission codes for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getCommissionCodeLOV</p>
- **`opera-property-config-pp-cli list-of-values get-commission-txn-codes-lov`** - Use this API to return the list of values for commission transaction codes for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getCommissionTxnCodesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-comp-authorizers-lov`** - Use this API to return the list of values for comp authorizers for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getCompAuthorizersLOV</p>
- **`opera-property-config-pp-cli list-of-values get-comp-types-lov`** - Use this API to return the list of values for comp types for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getCompTypesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-companies-lov`** - Use this API to return the list of values for companies for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getCompaniesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-conf-letter-reports-lov`** - Use this API to return the list of values for confirmation letter reports for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getConfLetterReportsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-config-adv-dynamic-base-rate-plans-lov`** - Use this API to return the list of values for configuration advanced dynamic base rate plans for a specific property based on search criteria such as tiered, daily, currencyCode, currentRateCode, hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getConfigAdvDynamicBaseRatePlansLOV</p>
- **`opera-property-config-pp-cli list-of-values get-config-base-rate-plans-lov`** - Use this API to return the list of values for configuration base rate plans for a specific property based on search criteria such as tiered, daily, currencyCode, currentRateCode, hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getConfigBaseRatePlansLOV</p>
- **`opera-property-config-pp-cli list-of-values get-config-dynamic-base-rate-plans-lov`** - Use this API to return the list of values for configuration dynamic base rate plans for a specific property based on search criteria such as currentRateCode, tiered, hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getConfigDynamicBaseRatePlansLOV</p>
- **`opera-property-config-pp-cli list-of-values get-config-reports-lov`** - Use this API to return the list of values for configuration reports based on search criteria such as moduleName, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getConfigReportsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-connecting-suites-lov`** - Use this API to return the list of values for connecting suites for a specific property based on search criteria such as roomNumber, hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getConnectingSuitesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-credit-card-types-lov`** - Use this API to return the list of values for credit card types for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getCreditCardTypesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-cro-users-lov`** - Use this API to return the list of values for cro users based on search criteria such as userId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getCroUsersLOV</p>
- **`opera-property-config-pp-cli list-of-values get-currency-exchange-rates-lov`** - Use this API to return the list of values for currency exchange rates for a specific property based on search criteria such as exchangeType, hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getCurrencyExchangeRatesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-currency-formats-lov`** - Use this API to return the list of values for currency formats based on search criteria such as decimal, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getCurrencyFormatsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-custom-number-config-codes-lov`** - Use this API to return the list of values for custom number configuration codes for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getCustomNumberConfigCodesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-custom-room-translation-lov`** - Use this API to return the list of values for custom room translations for a specific property based on search criteria such as dbfLogo, hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getCustomRoomTranslationLOV</p>
- **`opera-property-config-pp-cli list-of-values get-deposit-cancel-rules-lov`** - Use this API to return the list of values for deposit cancel rules for a specific property based on search criteria such as policyType, hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getDepositCancelRulesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-deposit-cancel-rules-multi-hotel-lov`** - Use this API to return the list of values for deposit cancel rules multi hotel based on search criteria such as policyType, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getDepositCancelRulesMultiHotelLOV</p>
- **`opera-property-config-pp-cli list-of-values get-device-code-mapping-values-lov`** - Use this API to return the list of values for device code mapping values based on search criteria such as externalCode, codeType, deviceCode, deviceType, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getDeviceCodeMappingValuesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-device-locations-lov`** - Use this API to return the list of values for device locations for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getDeviceLocationsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-dietary-preferences-lov`** - Use this API to return the list of values for dietary preferences for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getDietaryPreferencesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-distribution-templates-lov`** - Use this API to return the list of values for distribution templates based on search criteria such as location, locationType, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getDistributionTemplatesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-ecertificate-group-entity-lov`** - Use this API to return the list of values for ecertificate group entities based on search criteria such as entityName, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getECertificateGroupEntityLOV</p>
- **`opera-property-config-pp-cli list-of-values get-ecoupon-lov`** - Use this API to return the list of values for ecoupon for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getECouponLOV</p>
- **`opera-property-config-pp-cli list-of-values get-ecoupon-rate-codes-lov`** - Use this API to return the list of values for ecoupon rate codes for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getECouponRateCodesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-ecoupon-resv-room-lov`** - Use this API to return the list of values for ecoupon reservation rooms for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getEcouponResvRoomLOV</p>
- **`opera-property-config-pp-cli list-of-values get-end-of-day-reports-lov`** - Use this API to return the list of values for end of day reports for a specific property based on search criteria such as beforeIncomeAudit, hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getEndOfDayReportsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-enrollment-match-communication-type-lov`** - Use this API to return the list of values for enrollment match communication types based on search criteria such as type, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getEnrollmentMatchCommunicationTypeLOV</p>
- **`opera-property-config-pp-cli list-of-values get-event-groups-lov`** - Use this API to return the list of values for event groups for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getEventGroupsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-event-locations-lov`** - Use this API to return the list of values for event locations for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getEventLocationsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-event-rate-code-lov`** - Use this API to return the list of values for event rate codes for a specific property based on search criteria such as space, hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getEventRateCodeLOV</p>
- **`opera-property-config-pp-cli list-of-values get-event-setup-styles-lov`** - Use this API to return the list of values for event setup styles for a specific property based on search criteria such as room, hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getEventSetupStylesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-event-status-codes-lov`** - Use this API to return the list of values for event status codes based on search criteria such as exclusionList, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getEventStatusCodesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-exchange-types-lov`** - Use this API to return the list of values for exchange types based on search criteria such as currencyCode, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getExchangeTypesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-export-mapping-codes-to-link-lov`** - Use this API to return the list of values for export mapping codes to link for a specific property based on search criteria such as configType, hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getExportMappingCodesToLinkLOV</p>
- **`opera-property-config-pp-cli list-of-values get-export-mapping-type-codes-lov`** - Use this API to return the list of values for export mapping type codes for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getExportMappingTypeCodesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-external-database-available-resorts-lov`** - Use this API to return the list of values for external database available resorts based on search criteria such as databaseId, interfaceType, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getExternalDatabaseAvailableResortsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-external-reference-types-lov`** - Use this API to return the list of values for external reference types for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getExternalReferenceTypesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-facility-codes-lov`** - Use this API to return the list of values for facility codes for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getFacilityCodesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-facility-codes-reservation-lov`** - Use this API to return the list of values for facility codes reservation for a specific property based on search criteria such as facilityTask, hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getFacilityCodesReservationLOV</p>
- **`opera-property-config-pp-cli list-of-values get-facility-tasks-lov`** - Use this API to return the list of values for facility tasks for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getFacilityTasksLOV</p>
- **`opera-property-config-pp-cli list-of-values get-facility-tasks-room-type-lov`** - Use this API to return the list of values for facility tasks room types for a specific property based on search criteria such as roomTypeLabel, hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getFacilityTasksRoomTypeLOV</p>
- **`opera-property-config-pp-cli list-of-values get-field-name-lov`** - Use this API to return the list of values for field names based on search criteria such as changeSource, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getFieldNameLOV</p>
- **`opera-property-config-pp-cli list-of-values get-fiscal-payment-methods-lov`** - Use this API to return the list of values for fiscal payment methods for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getFiscalPaymentMethodsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-fixed-charges-transaction-codes-lov`** - Use this API to return the list of values for fixed charges transaction codes for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getFixedChargesTransactionCodesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-floors-lov`** - Use this API to return the list of values for floors for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getFloorsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-folio-grouping-codes-lov`** - Use this API to return the list of values for folio grouping codes based on search criteria such as type, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getFolioGroupingCodesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-folio-grouping-transaction-codes-lov`** - Use this API to return the list of values for folio grouping transaction codes based on search criteria such as mode, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getFolioGroupingTransactionCodesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-folio-styles-lov`** - Use this API to return the list of values for folio styles for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getFolioStylesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-folio-types-lov`** - Use this API to return the list of values for folio types for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getFolioTypesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-forecast-groups-lov`** - Use this API to return the list of values for forecast groups for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getForecastGroupsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-foreign-currencies-lov`** - Use this API to return the list of values for foreign currencies for a specific property based on search criteria such as exchangeType, sell, hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getForeignCurrenciesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-format-lov`** - Use this API to return the list of values for formats for a specific property based on search criteria such as method, moduleName, hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getFormatLOV</p>
- **`opera-property-config-pp-cli list-of-values get-frequency-lov`** - Use this API to return the list of values for frequency based on search criteria such as defaultDepartureTask, guestRequested, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getFrequencyLOV</p>
- **`opera-property-config-pp-cli list-of-values get-frequency-type-lov`** - Use this API to return the list of values for frequency types based on search criteria such as defaultDepartureTask, guestRequested, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getFrequencyTypeLOV</p>
- **`opera-property-config-pp-cli list-of-values get-from-room-number-lov`** - Use this API to return the list of values for from room number for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getFromRoomNumberLOV</p>
- **`opera-property-config-pp-cli list-of-values get-gds-conv-amenity-codes-lov`** - Use this API to return the list of values for gds conversion amenity codes based on search criteria such as bookingChannelCodes, featureType, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getGdsConvAmenityCodesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-gds-guarantee-codes-lov`** - Use this API to return the list of values for gds guarantee codes based on search criteria such as bookingChannelCode, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getGdsGuaranteeCodesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-gds-hotels-lov`** - Use this API to return the list of values for gds hotel based on search criteria such as channelType, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getGdsHotelsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-gds-rate-categories-lov`** - Use this API to return the list of values for gds rate categories based on search criteria such as bookingChannelCode, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getGdsRateCategoriesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-gds-rate-levels-lov`** - Use this API to return the list of values for gds rate levels based on search criteria such as bookingChannelCode, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getGdsRateLevelsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-gds-room-category-templates-lov`** - Use this API to return the list of values for gds room category templates based on search criteria such as bookingChannelCodes, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getGdsRoomCategoryTemplatesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-gem-menu-items-lov`** - Use this API to return the list of values for gem menu items for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getGemMenuItemsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-generic-reports-lov`** - Use this API to return the list of values for generic reports for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getGenericReportsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-global-alert-field-query-lov`** - Use this API to return the list of values for global alert field queries based on search criteria such as sourceId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getGlobalAlertFieldQueryLOV</p>
- **`opera-property-config-pp-cli list-of-values get-global-alert-function-lov`** - Use this API to return the list of values for global alert functions based on search criteria such as fieldType, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getGlobalAlertFunctionLOV</p>
- **`opera-property-config-pp-cli list-of-values get-global-alert-operator-lov`** - Use this API to return the list of values for global alert operators based on search criteria such as tableName, fieldName, fieldType, sourceIdIn, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getGlobalAlertOperatorLOV</p>
- **`opera-property-config-pp-cli list-of-values get-grid-types-lov`** - Use this API to return the list of values for grid types based on search criteria such as bookingStatus, includeInactiveFlag, parameterName, parameterValue, excludeCodes. <p><strong>OperationId:</strong>getGridTypesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-group-arrivals-lov`** - Use this API to return the list of values for group arrivals for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getGroupArrivalsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-groups-lov`** - Use this API to return the list of values for groups for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getGroupsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-guest-messages-multi-hotel-lov`** - Use this API to return the list of values for guest messages multi hotel for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getGuestMessagesMultiHotelLOV</p>
- **`opera-property-config-pp-cli list-of-values get-guest-messages-quick-texts-lov`** - Use this API to return the list of values for guest messages quick texts for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getGuestMessagesQuickTextsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-hk-floors-lov`** - Use this API to return the list of values for housekeeping floors for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getHkFloorsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-hk-room-types-lov`** - Use this API to return the list of values for housekeeping room types for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getHkRoomTypesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-hk-rooms-lov`** - Use this API to return the list of values for housekeeping rooms for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getHkRoomsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-hkattendants-lov`** - Use this API to return the list of values for housekeeping attendants for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getHKAttendantsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-hkattendants-mobile-lov`** - Use this API to return the list of values for housekeeping attendants mobile for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getHKAttendantsMobileLOV</p>
- **`opera-property-config-pp-cli list-of-values get-hkscheduled-attendants-lov`** - Use this API to return the list of values for housekeeping scheduled attendants for a specific property based on search criteria such as businessDate, hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getHKScheduledAttendantsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-hktask-break-out-lov`** - Use this API to return the list of values for housekeeping task break out for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getHKTaskBreakOutLOV</p>
- **`opera-property-config-pp-cli list-of-values get-hktask-codes-lov`** - Use this API to return the list of values for housekeeping task codes for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getHKTaskCodesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-hktask-sheets-no-lov`** - Use this API to return the list of values for housekeeping task sheets no for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getHKTaskSheetsNoLOV</p>
- **`opera-property-config-pp-cli list-of-values get-hktask-templates-lov`** - Use this API to return the list of values for housekeeping task templates for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getHKTaskTemplatesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-hotel-contact-comm-method-lov`** - Use this API to return the list of values for hotel contact communication methods for a specific property based on search criteria such as contactType, hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getHotelContactCommMethodLOV</p>
- **`opera-property-config-pp-cli list-of-values get-hotel-event-types-lov`** - Use this API to return the list of values for event types for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getHotelEventTypesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-hotel-interface-data-line-types-lov`** - Use this API to return the list of values for interface data line types for a specific property based on search criteria such as logo, hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getHotelInterfaceDataLineTypesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-hotel-interface-import-rooms-lov`** - Use this API to return the list of values for interface import rooms for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getHotelInterfaceImportRoomsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-hotel-rate-tier-lov`** - Use this API to return the list of values for rate tiers for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getHotelRateTierLOV</p>
- **`opera-property-config-pp-cli list-of-values get-hotels-for-arprofile-lov`** - Use this API to return the list of values for hotels for account receivable profiles based on search criteria such as profileId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getHotelsForARProfileLOV</p>
- **`opera-property-config-pp-cli list-of-values get-hotels-for-sn-clov`** - Use this API to return the list of values for hotels for OPERA Sales and Catering based on search criteria such as cateringEvents, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getHotelsForSnCLOV</p>
- **`opera-property-config-pp-cli list-of-values get-house-keeping-rooms-lov`** - Use this API to return the list of values for housekeeping rooms for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getHouseKeepingRoomsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-house-keeping-sections-lov`** - Use this API to return the list of values for housekeeping sections for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getHouseKeepingSectionsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-housekeeping-credit-rules-lov`** - Use this API to return the list of values for housekeeping credit rules for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getHousekeepingCreditRulesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-ifc-rights-view-lov`** - Use this API to return the list of values for interface rights view for a specific property based on search criteria such as category, ifcId, hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getIfcRightsViewLOV</p>
- **`opera-property-config-pp-cli list-of-values get-imbalance-verification-types-lov`** - Use this API to return the list of values for imbalance verification types for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getImbalanceVerificationTypesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-interface-auto-balance-lov`** - Use this API to return the list of values for interface auto balance for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getInterfaceAutoBalanceLOV</p>
- **`opera-property-config-pp-cli list-of-values get-interface-data-request-market-code-lov`** - Use this API to return the list of values for interface data request market codes for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getInterfaceDataRequestMarketCodeLOV</p>
- **`opera-property-config-pp-cli list-of-values get-interface-data-request-market-group-lov`** - Use this API to return the list of values for interface data request market groups for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getInterfaceDataRequestMarketGroupLOV</p>
- **`opera-property-config-pp-cli list-of-values get-interface-data-request-room-class-lov`** - Use this API to return the list of values for interface data request room classes for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getInterfaceDataRequestRoomClassLOV</p>
- **`opera-property-config-pp-cli list-of-values get-interface-data-request-room-types-lov`** - Use this API to return the list of values for interface data request room types for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getInterfaceDataRequestRoomTypesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-interface-data-request-source-code-lov`** - Use this API to return the list of values for interface data request source codes for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getInterfaceDataRequestSourceCodeLOV</p>
- **`opera-property-config-pp-cli list-of-values get-interface-data-request-source-group-lov`** - Use this API to return the list of values for interface data request source groups for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getInterfaceDataRequestSourceGroupLOV</p>
- **`opera-property-config-pp-cli list-of-values get-interface-pseudo-room-lov`** - Use this API to return the list of values for interface pseudo rooms for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getInterfacePseudoRoomLOV</p>
- **`opera-property-config-pp-cli list-of-values get-interface-resync-function-space-lov`** - Use this API to return the list of values for interface resync function spaces for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getInterfaceResyncFunctionSpaceLOV</p>
- **`opera-property-config-pp-cli list-of-values get-interface-resync-owner-contract-lov`** - Use this API to return the list of values for interface resync owner contracts for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getInterfaceResyncOwnerContractLOV</p>
- **`opera-property-config-pp-cli list-of-values get-interface-resync-owner-contract-room-lov`** - Use this API to return the list of values for interface resync owner contract rooms for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getInterfaceResyncOwnerContractRoomLOV</p>
- **`opera-property-config-pp-cli list-of-values get-interface-resync-products-lov`** - Use this API to return the list of values for interface resync products for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getInterfaceResyncProductsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-interface-revenue-code-lov`** - Use this API to return the list of values for interface revenue codes for a specific property based on search criteria such as logo, hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getInterfaceRevenueCodeLOV</p>
- **`opera-property-config-pp-cli list-of-values get-interface-tab-columns-lov`** - Use this API to return the list of values for interface tab columns based on search criteria such as tableName, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getInterfaceTabColumnsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-interface-trx-codes-all-charges-lov`** - Use this API to return the list of values for interface transaction codes all charges for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getInterfaceTrxCodesAllChargesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-interface-trx-codes-minibar-lov`** - Use this API to return the list of values for interface transaction codes minibar for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getInterfaceTrxCodesMinibarLOV</p>
- **`opera-property-config-pp-cli list-of-values get-inv-items-classes-lov`** - Use this API to return the list of values for inventory item classes for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getInvItemsClassesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-inv-items-pools-lov`** - Use this API to return the list of values for inventory item pools for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getInvItemsPoolsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-inventory-item-attributes-lov`** - Use this API to return the list of values for inventory item attributes for a specific property based on search criteria such as itemId, hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getInventoryItemAttributesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-inventory-item-rates-lov`** - Use this API to return the list of values for inventory item rates for a specific property based on search criteria such as itemId, hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getInventoryItemRatesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-inventory-item-template-items-lov`** - Use this API to return the list of values for inventory item template items for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getInventoryItemTemplateItemsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-inventory-items-lov`** - Use this API to return the list of values for inventory items for a specific property based on search criteria such as sellInEvent, sellInReservation, hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getInventoryItemsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-item-classes-lov`** - Use this API to return the list of values for inventory item classes for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getItemClassesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-item-codes-lov`** - Use this API to return the list of values for inventory item codes for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getItemCodesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-item-price-code-lov`** - Use this API to return the list of values for inventory item price codes for a specific property based on search criteria such as itemId, hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getItemPriceCodeLOV</p>
- **`opera-property-config-pp-cli list-of-values get-item-vendor-lov`** - Use this API to return the list of values for inventory item vendors for a specific property based on search criteria such as itemId, hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getItemVendorLOV</p>
- **`opera-property-config-pp-cli list-of-values get-job-titles-lov`** - Use this API to return the list of values for job titles for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getJobTitlesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-key-options-lov`** - Use this API to return the list of values for key options for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getKeyOptionsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-licenses-lov`** - Use this API to return the list of values for licenses for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getLicensesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-locator-quick-texts-lov`** - Use this API to return the list of values for locator quick texts for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getLocatorQuickTextsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-lovnames`** - Use this API to return list of value names. <p><strong>OperationId:</strong>getLOVNames</p>
- **`opera-property-config-pp-cli list-of-values get-mail-generic-lov`** - Use this API to return the list of values for generic mail based on search criteria such as sourceIdIn, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getMailGenericLOV</p>
- **`opera-property-config-pp-cli list-of-values get-manager-report-details-lov`** - Use this API to return the list of values for manager report details for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getManagerReportDetailsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-managers-reports-lov`** - Use this API to return the list of values for manager reports for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getManagersReportsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-market-groups-lov`** - Use this API to return the list of values for market groups for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getMarketGroupsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-market-segment-lov`** - Use this API to return the list of values for market segments for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getMarketSegmentLOV</p>
- **`opera-property-config-pp-cli list-of-values get-master-block-lov`** - Use this API to return the list of values for master blocks for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getMasterBlockLOV</p>
- **`opera-property-config-pp-cli list-of-values get-membership-award-fin-trx-lov`** - Use this API to return the list of values for membership award financial transactions for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getMembershipAwardFinTrxLOV</p>
- **`opera-property-config-pp-cli list-of-values get-membership-award-products-lov`** - Use this API to return the list of values for membership award products for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getMembershipAwardProductsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-membership-award-rate-codes-lov`** - Use this API to return the list of values for membership award rate codes for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getMembershipAwardRateCodesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-membership-award-upgrade-room-group-lov`** - Use this API to return the list of values for membership award upgrade room groups for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getMembershipAwardUpgradeRoomGroupLOV</p>
- **`opera-property-config-pp-cli list-of-values get-membership-award-upgrade-room-lov`** - Use this API to return the list of values for membership award upgrade rooms for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getMembershipAwardUpgradeRoomLOV</p>
- **`opera-property-config-pp-cli list-of-values get-membership-benefit-program-lov`** - Use this API to return the list of values for membership benefit programs based on search criteria such as membershipType, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getMembershipBenefitProgramLOV</p>
- **`opera-property-config-pp-cli list-of-values get-membership-benefits-lov`** - Use this API to return the list of values for membership benefits based on search criteria such as membershipType, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getMembershipBenefitsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-membership-card-fee-amount-lov`** - Use this API to return the list of values for membership card fee amounts based on search criteria such as membershipLevel, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getMembershipCardFeeAmountLOV</p>
- **`opera-property-config-pp-cli list-of-values get-membership-class-types-lov`** - Use this API to return the list of values for membership class types based on search criteria such as loyalty, airlines, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getMembershipClassTypesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-membership-max-downgrade-level-lov`** - Use this API to return the list of values for membership max downgrade level based on search criteria such as membershipType, membershipLevelRank, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getMembershipMaxDowngradeLevelLOV</p>
- **`opera-property-config-pp-cli list-of-values get-membership-points-rule-codes-lov`** - Use this API to return the list of values for membership points rule codes based on search criteria such as membershipType, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getMembershipPointsRuleCodesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-membership-promotions-lov`** - Use this API to return the list of values for membership promotions for a specific property based on search criteria such as membershipId, endDate, beginDate, hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getMembershipPromotionsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-membership-statement-batch-list-lov`** - Use this API to return the list of values for membership statement batch list based on search criteria such as membershipId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getMembershipStatementBatchListLOV</p>
- **`opera-property-config-pp-cli list-of-values get-membership-total-points-available-lov`** - Use this API to return the list of values for membership total points available based on search criteria such as membershipId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getMembershipTotalPointsAvailableLOV</p>
- **`opera-property-config-pp-cli list-of-values get-membership-transfer-points-lov`** - Use this API to return the list of values for hotels for membership transfer points based on search criteria such as profileId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getMembershipTransferPointsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-menu-classes-lov`** - Use this API to return the list of values for menu classes for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getMenuClassesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-menu-items-lov`** - Use this API to return the list of values for menu items for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getMenuItemsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-menu-lov`** - Use this API to return the list of values for menus based on search criteria such as menuClassId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getMenuLOV</p>
- **`opera-property-config-pp-cli list-of-values get-negotiated-rate-hotels-lov`** - Use this API to return the list of values for negotiated rate hotels based on search criteria such as profileId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getNegotiatedRateHotelsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-negotiated-rates-hotels-lov`** - Use this API to return the list of values for negotiated rate hotels based on search criteria such as profileId, rateCode, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getNegotiatedRatesHotelsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-note-types-lov`** - Use this API to return the list of values for note types based on search criteria such as departmentType, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getNoteTypesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-organizations-lov`** - Use this API to return the list of values for organizations based on search criteria such as actionTask, chainCode, roles, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getOrganizationsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-osaactivity-types-lov`** - Use this API to return the list of values for OSAActivity types for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getOSAActivityTypesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-oxiinterface-references-lov`** - Use this API to return the list of values for OXIInterface references for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getOXIInterfaceReferencesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-oxiinterface-resorts-lov`** - Use this API to return the list of values for OXIInterface resorts for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getOXIInterfaceResortsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-oxiinterfaces-lov`** - Use this API to return the list of values for OXIInterfaces for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getOXIInterfacesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-oxiresorts-lov`** - Use this API to return the list of values for OXIResorts based on search criteria such as interfaceId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getOXIResortsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-pack-forecast-group-code-lov`** - Use this API to return the list of values for pack forecast group codes for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getPackForecastGroupCodeLOV</p>
- **`opera-property-config-pp-cli list-of-values get-package-arrangement-association-lov`** - Use this API to return the list of values for package arrangement associations for a specific property based on search criteria such as arrangementCode, hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getPackageArrangementAssociationLOV</p>
- **`opera-property-config-pp-cli list-of-values get-parameter-active-under-chain-lov`** - Use this API to return the list of values for parameter active under chain based on search criteria such as chainCode, parameter, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getParameterActiveUnderChainLOV</p>
- **`opera-property-config-pp-cli list-of-values get-payment-methods-lov`** - Use this API to return the list of values for payment methods for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getPaymentMethodsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-payment-types-lov`** - Use this API to return the list of values for payment types for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getPaymentTypesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-period-setup-lov`** - Use this API to return the list of values for period setups for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getPeriodSetupLOV</p>
- **`opera-property-config-pp-cli list-of-values get-periods-setup-lov`** - Use this API to return the list of values for periods setups for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getPeriodsSetupLOV</p>
- **`opera-property-config-pp-cli list-of-values get-postal-codes-lov`** - Use this API to return the list of values for postal codes based on search criteria such as country, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getPostalCodesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-posting-room-lov`** - Use this API to return the list of values for posting rooms for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getPostingRoomLOV</p>
- **`opera-property-config-pp-cli list-of-values get-posting-transaction-codes-lov`** - Use this API to return the list of values for posting transaction codes for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getPostingTransactionCodesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-preference-subgroups-lov`** - Use this API to return the list of values for preference subgroups based on search criteria such as preferenceGroup, chainCode, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getPreferenceSubgroupsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-preferences-multi-hotels-lov`** - Use this API to return the list of values for preferences multi hotels based on search criteria such as preferenceGroup, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getPreferencesMultiHotelsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-prepaid-card-interfaces-lov`** - Use this API to return the list of values for prepaid card interfaces for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getPrepaidCardInterfacesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-printers-lov`** - Use this API to return the list of values for printers based on search criteria such as alertPrinters, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getPrintersLOV</p>
- **`opera-property-config-pp-cli list-of-values get-priorities-lov`** - Use this API to return the list of values for priorities for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getPrioritiesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-profile-communications-lov`** - Use this API to return the list of values for profile communications based on search criteria such as profileId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getProfileCommunicationsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-profile-enrollment-match-criteria-lov`** - Use this API to return the list of values for profile enrollment match criteria based on search criteria such as nameType, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getProfileEnrollmentMatchCriteriaLOV</p>
- **`opera-property-config-pp-cli list-of-values get-profile-enrollment-rule-do-not-merge-criteria-lov`** - Use this API to return the list of values for profile enrollment rule do not merge criteria based on search criteria such as nameType, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getProfileEnrollmentRuleDoNotMergeCriteriaLOV</p>
- **`opera-property-config-pp-cli list-of-values get-profile-enrollment-rule-filter-criteria-lov`** - Use this API to return the list of values for profile enrollment rule filter criteria based on search criteria such as nameType, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getProfileEnrollmentRuleFilterCriteriaLOV</p>
- **`opera-property-config-pp-cli list-of-values get-profile-hotels-lov`** - Use this API to return the list of values for profile hotels based on search criteria such as taxTypeCheck, profileId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getProfileHotelsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-profile-identifications-lov`** - Use this API to return the list of values for profile identifications for a specific property based on search criteria such as profileId, hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getProfileIdentificationsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-profile-name-validations-type-lov`** - Use this API to return the list of values for profile name validation types based on search criteria such as number, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getProfileNameValidationsTypeLOV</p>
- **`opera-property-config-pp-cli list-of-values get-promo-groups-lov`** - Use this API to return the list of values for promotion groups for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getPromoGroupsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-promo-rates-lov`** - Use this API to return the list of values for promotion rates for a specific property based on search criteria such as promoCode, hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getPromoRatesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-property-amenities-lov`** - Use this API to return the list of values for property amenities for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getPropertyAmenitiesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-publisher-properties-lov`** - Use this API to return the list of values for publisher properties based on search criteria such as subscriber, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getPublisherPropertiesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-queue-name-lov`** - Use this API to return the list of values for queue names based on search criteria such as hotelCodeList, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getQueueNameLOV</p>
- **`opera-property-config-pp-cli list-of-values get-quick-texts-lov`** - Use this API to return the list of values for quick texts for a specific property based on search criteria such as departmentId, hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getQuickTextsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-rate-categories-lov`** - Use this API to return the list of values for rate categories for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getRateCategoriesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-rate-code-global-desc-edit-lov`** - Use this API to return the list of values for rate code global description edit for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getRateCodeGlobalDescEditLOV</p>
- **`opera-property-config-pp-cli list-of-values get-rate-codes-by-type-lov`** - Use this API to return the list of values for rate codes by type for a specific property based on search criteria such as rateCodeType, hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getRateCodesByTypeLOV</p>
- **`opera-property-config-pp-cli list-of-values get-rate-codes-valid-lov`** - Use this API to return the list of values for valid rate codes for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getRateCodesValidLOV</p>
- **`opera-property-config-pp-cli list-of-values get-rate-commission-codes-lov`** - Use this API to return the list of values for rate commission codes for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getRateCommissionCodesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-rate-config-currencies-lov`** - Use this API to return the list of values for rate configuration currencies for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getRateConfigCurrenciesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-rate-groups-lov`** - Use this API to return the list of values for rate groups for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getRateGroupsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-rate-plan-for-mass-rate-lov`** - Use this API to return the list of values for rate plans for mass rate for a specific property based on search criteria such as rateCodeType, hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getRatePlanForMassRateLOV</p>
- **`opera-property-config-pp-cli list-of-values get-rate-plans-for-yield-as-config-lov`** - Use this API to return the list of values for rate plans for yield as configuration for a specific property based on search criteria such as rateCode, hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getRatePlansForYieldAsConfigLOV</p>
- **`opera-property-config-pp-cli list-of-values get-rate-plans-lov`** - Use this API to return the list of values for rate plans for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getRatePlansLOV</p>
- **`opera-property-config-pp-cli list-of-values get-rep-block-codes-param-off-lov`** - Use this API to return the list of values for rep block codes parameter off for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue.<p><strong>OperationId:</strong>getRepBlockCodesParamOffLOV</p>
- **`opera-property-config-pp-cli list-of-values get-rep-block-codes-param-on-lov`** - Use this API to return the list of values for rep block codes parameter on for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getRepBlockCodesParamOnLOV</p>
- **`opera-property-config-pp-cli list-of-values get-rep-calendar-months-lov`** - Use this API to return the list of values for rep calendar months based on search criteria such as year, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getRepCalendarMonthsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-rep-calendar-weeks-lov`** - Use this API to return the list of values for rep calendar weeks based on search criteria such as year, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getRepCalendarWeeksLOV</p>
- **`opera-property-config-pp-cli list-of-values get-rep-calendar-years-lov`** - Use this API to return the list of values for rep calendar years based on search criteria such as period, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getRepCalendarYearsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-rep-cashiers-lov`** - Use this API to return the list of values for rep cashiers for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getRepCashiersLOV</p>
- **`opera-property-config-pp-cli list-of-values get-rep-contact-list-lov`** - Use this API to return the list of values for rep contact lists for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getRepContactListLOV</p>
- **`opera-property-config-pp-cli list-of-values get-rep-currencies-lov`** - Use this API to return the list of values for rep currencies for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getRepCurrenciesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-rep-departments-lov`** - Use this API to return the list of values for rep departments for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getRepDepartmentsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-rep-fiscal-months-lov`** - Use this API to return the list of values for rep fiscal months for a specific property based on search criteria such as fiscalYearId, hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getRepFiscalMonthsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-rep-fiscal-weeks-lov`** - Use this API to return the list of values for rep fiscal weeks for a specific property based on search criteria such as fiscalYearId, hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getRepFiscalWeeksLOV</p>
- **`opera-property-config-pp-cli list-of-values get-rep-fiscal-years-lov`** - Use this API to return the list of values for rep fiscal years for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getRepFiscalYearsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-rep-foreign-currencies-lov`** - Use this API to return the list of values for rep foreign currencies for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getRepForeignCurrenciesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-rep-group-reports-lov`** - Use this API to return the list of values for rep group reports based on search criteria such as groupName, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getRepGroupReportsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-rep-groups-lov`** - Use this API to return the list of values for rep groups for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getRepGroupsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-rep-inventory-item-pools-lov`** - Use this API to return the list of values for rep inventory item pools for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getRepInventoryItemPoolsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-rep-market-codes-lov`** - Use this API to return the list of values for rep market codes for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getRepMarketCodesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-rep-owner-codes-lov`** - Use this API to return the list of values for rep owner codes based on search criteria such as hotelCodeList, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getRepOwnerCodesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-rep-rate-plans-lov`** - Use this API to return the list of values for rep rate plans based on search criteria such as propertyList, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getRepRatePlansLOV</p>
- **`opera-property-config-pp-cli list-of-values get-rep-room-statuses-lov`** - Use this API to return the list of values for rep room statuses for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getRepRoomStatusesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-rep-room-type-multi-hotel-lov`** - Use this API to return the list of values for rep room type multi hotel based on search criteria such as hotelCodeList, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getRepRoomTypeMultiHotelLOV</p>
- **`opera-property-config-pp-cli list-of-values get-rep-room-types-lov`** - Use this API to return the list of values forrep room types for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getRepRoomTypesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-rep-rooms-lov`** - Use this API to return the list of values for rep rooms for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getRepRoomsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-rep-rooms-stat-lov`** - Use this API to return the list of values for rep rooms statistics for a specific property based on search criteria such as toDate, fromDate, hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getRepRoomsStatLOV</p>
- **`opera-property-config-pp-cli list-of-values get-rep-service-request-codes-lov`** - Use this API to return the list of values for rep service request codes for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getRepServiceRequestCodesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-rep-transaction-codes-lov`** - Use this API to return the list of values for rep transaction codes for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getRepTransactionCodesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-rep-trave-agt-calendar-year-lov`** - Use this API to return the list of values for rep travel agent calendar years for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getRepTraveAgtCalendarYearLOV</p>
- **`opera-property-config-pp-cli list-of-values get-reports-generic-lov`** - Use this API to return the list of values for generic reports based on search criteria such as parameter, moduleId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getReportsGenericLOV</p>
- **`opera-property-config-pp-cli list-of-values get-res-stat-report-rate-code-lov`** - Use this API to return the list of values for report rate codes for a specific property based on search criteria such as endDate, beginDate, hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getResStatReportRateCodeLOV</p>
- **`opera-property-config-pp-cli list-of-values get-reservation-based-blocks-lov`** - Use this API to return the list of values for reservation based blocks for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getReservationBasedBlocksLOV</p>
- **`opera-property-config-pp-cli list-of-values get-reservation-based-profiles-lov`** - Use this API to return the list of values for reservation based profiles for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getReservationBasedProfilesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-reservation-packages-group-items-lov`** - Use this API to return the list of values for reservation package group items for a specific property based on search criteria such as group, arrival, children, adults, hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getReservationPackagesGroupItemsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-reservation-packages-lov`** - Use this API to return the list of values for reservation packages for a specific property based on search criteria such as departure, arrival, children, adults, hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getReservationPackagesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-reservation-preferences-lov`** - Use this API to return the list of values for reservation preferences for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getReservationPreferencesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-reservation-statuses-hotel-lov`** - Use this API to return the list of values for reservation statuses for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getReservationStatusesHotelLOV</p>
- **`opera-property-config-pp-cli list-of-values get-reservation-tickets-codes-lov`** - Use this API to return the list of values for reservation tickets codes for a specific property based on search criteria such as departure, arrival, hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getReservationTicketsCodesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-reservation-tickets-lov`** - Use this API to return the list of values for reservation tickets for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getReservationTicketsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-resort-airports-lov`** - Use this API to return the list of values for resort airports for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getResortAirportsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-resort-cros-lov`** - Use this API to return the list of values for resort CROs for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getResortCROsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-resort-guarantee-codes-lov`** - Use this API to return the list of values for resort guarantee codes for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getResortGuaranteeCodesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-resort-inventory-items-lov`** - Use this API to return the list of values for resort inventory items for a specific property based on search criteria such as sellInEvent, sellInReservation, hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getResortInventoryItemsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-resort-market-codes-lov`** - Use this API to return the list of values for resort market codes for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getResortMarketCodesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-resort-rate-classes-lov`** - Use this API to return the list of values for resort rate classes for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getResortRateClassesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-resort-restriction-statuses-lov`** - Use this API to return the list of values for resort restriction statuses for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getResortRestrictionStatusesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-resort-room-numbers-lov`** - Use this API to return the list of values for resort room numbers for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getResortRoomNumbersLOV</p>
- **`opera-property-config-pp-cli list-of-values get-resort-room-types-lov`** - Use this API to return the list of values for resort room types for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getResortRoomTypesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-resort-transportation-labels-lov`** - Use this API to return the list of values for resort transportation labels for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getResortTransportationLabelsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-resource-item-classes-lov`** - Use this API to return the list of values for resource item classes for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getResourceItemClassesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-resv-auto-attach-rules-codes-lov`** - Use this API to return the list of values for reservation auto attach rule codes for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getResvAutoAttachRulesCodesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-resv-auto-attach-rules-rule-type-lov`** - Use this API to return the list of values for reservation auto attach rule types for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getResvAutoAttachRulesRuleTypeLOV</p>
- **`opera-property-config-pp-cli list-of-values get-resv-based-profiles-lov`** - Use this API to return the list of values for reservation based profiles for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getResvBasedProfilesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-resv-transaction-diversion-codes-lov`** - Use this API to return the list of values for reservation transaction diversion codes for a specific property based on search criteria such as resvNameId, hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getResvTransactionDiversionCodesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-revenue-bucket-trx-codes-lov`** - Use this API to return the list of values for revenue bucket transaction codes for a specific property based on search criteria such as bucketType, hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getRevenueBucketTrxCodesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-revenue-buckets-lov`** - Use this API to return the list of values for revenue buckets based on search criteria such as type, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getRevenueBucketsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-revenue-type-mapping-space-lov`** - Use this API to return the list of values for revenue type mapping space for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getRevenueTypeMappingSpaceLOV</p>
- **`opera-property-config-pp-cli list-of-values get-revenue-type-mapping-trx-codes-lov`** - Use this API to return the list of values for revenue type mapping transaction codes for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getRevenueTypeMappingTrxCodesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-roles-for-level-lov`** - Use this API to return the list of values for roles for level based on search criteria such as levelCode, roleLevel, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getRolesForLevelLOV</p>
- **`opera-property-config-pp-cli list-of-values get-room-class-categories-lov`** - Use this API to return the list of values for room class categories for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getRoomClassCategoriesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-room-class-multi-property-lov`** - Use this API to return the list of values for room class multi property based on search criteria such as hotelCodeList, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getRoomClassMultiPropertyLOV</p>
- **`opera-property-config-pp-cli list-of-values get-room-classes-lov`** - Use this API to return the list of values for room classes for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getRoomClassesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-room-features-lov`** - Use this API to return the list of values for room features for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getRoomFeaturesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-room-hierarchy-classes-copy-lov`** - Use this API to return the list of values for room hierarchy classes copy for a specific property based on search criteria such as property, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getRoomHierarchyClassesCopyLOV</p>
- **`opera-property-config-pp-cli list-of-values get-room-hierarchy-room-classes-lov`** - Use this API to return the list of values for room hierarchy room classes for a specific property based on search criteria such as property, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getRoomHierarchyRoomClassesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-room-hierarchy-room-types-lov`** - Use this API to return the list of values for room hierarchy room types for a specific property based on search criteria such as property, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getRoomHierarchyRoomTypesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-room-hierarchy-types-copy-lov`** - Use this API to return the list of values for room hierarchy types copy for a specific property based on search criteria such as property, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getRoomHierarchyTypesCopyLOV</p>
- **`opera-property-config-pp-cli list-of-values get-room-hold-conditions-lov`** - Use this API to return the list of values for room hold conditions for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getRoomHoldConditionsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-room-maintenance-lov`** - Use this API to return the list of values for room maintenance for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getRoomMaintenanceLOV</p>
- **`opera-property-config-pp-cli list-of-values get-room-pool-room-types-lov`** - Use this API to return the list of values for room pool room types for a specific property based on search criteria such as roomPool, hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getRoomPoolRoomTypesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-room-pools-lov`** - Use this API to return the list of values for room pools for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getRoomPoolsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-room-rates-lov`** - Use this API to return the list of values for room rates for a specific property based on search criteria such as room, hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getRoomRatesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-room-reservation-status-lov`** - Use this API to return the list of values for room reservation status based on search criteria such as includeDayUse, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getRoomReservationStatusLOV</p>
- **`opera-property-config-pp-cli list-of-values get-room-revenue-trx-codes-lov`** - Use this API to return the list of values for room revenue transaction codes for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getRoomRevenueTrxCodesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-room-rotation-groups-lov`** - Use this API to return the list of values for room rotation groups for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getRoomRotationGroupsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-room-rotation-unit-grades-lov`** - Use this API to return the list of values for room rotation unit grades for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getRoomRotationUnitGradesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-room-specials-lov`** - Use this API to return the list of values for room specials for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getRoomSpecialsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-room-type-pool-lov`** - Use this API to return the list of values for room type pools for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getRoomTypePoolLOV</p>
- **`opera-property-config-pp-cli list-of-values get-room-types-for-mass-rate-lov`** - Use this API to return the list of values for room types for mass rate for a specific property based on search criteria such as ratePlanCodes, hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getRoomTypesForMassRateLOV</p>
- **`opera-property-config-pp-cli list-of-values get-room-types-lov`** - Use this API to return the list of values for room types for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getRoomTypesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-rooming-list-hkrooms-lov`** - Use this API to return the list of values for rooming list housekeeping rooms for a specific property based on search criteria such as departure, arrival, roomType, hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getRoomingListHKRoomsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-rooms-key-creation-lov`** - <p><strong>OperationId:</strong>getRoomsKeyCreationLOV</p>
- **`opera-property-config-pp-cli list-of-values get-rooms-key-generation-lov`** - Use this API to return the list of values for rooms key generation for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getRoomsKeyGenerationLOV</p>
- **`opera-property-config-pp-cli list-of-values get-rooms-lov`** - Use this API to return the list of values for rooms for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getRoomsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-routing-instructions-lov`** - Use this API to return the list of values for routing instructions for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getRoutingInstructionsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-sales-manager-goal-period-lov`** - Use this API to return the list of values for sales manager goal periods for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getSalesManagerGoalPeriodLOV</p>
- **`opera-property-config-pp-cli list-of-values get-scheduled-reports-export-lov`** - Use this API to return the list of values for scheduled report exports for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getScheduledReportsExportLOV</p>
- **`opera-property-config-pp-cli list-of-values get-screen-codes-lov`** - Use this API to return the list of values for screen codes based on search criteria such as screenArea, screenType, chainCode, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getScreenCodesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-screen-style-codes-lov`** - Use this API to return the list of values for screen style codes based on search criteria such as screenCode, chainCode, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getScreenStyleCodesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-service-name-lov`** - Use this API to return the list of values for service names based on search criteria such as protocol, outboundType, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getServiceNameLOV</p>
- **`opera-property-config-pp-cli list-of-values get-service-request-codes-lov`** - Use this API to return the list of values for service request codes for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getServiceRequestCodesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-setup-styles-lov`** - Use this API to return the list of values for setup styles for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getSetupStylesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-shift-reports-lov`** - Use this API to return the list of values for shift reports for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getShiftReportsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-shift-reports-no-param-lov`** - Use this API to return the list of values for shift reports no parameter based on search criteria such as shiftGroupId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getShiftReportsNoParamLOV</p>
- **`opera-property-config-pp-cli list-of-values get-site-plan-section-type-links-lov`** - Use this API to return the list of values for site plan section type links for a specific property based on search criteria such as sectionType, hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getSitePlanSectionTypeLinksLOV</p>
- **`opera-property-config-pp-cli list-of-values get-site-plan-section-types-lov`** - Use this API to return the list of values for site plan section types based on search criteria such as siteType, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getSitePlanSectionTypesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-site-plans-lov`** - Use this API to return the list of values for site plans for a specific property based on search criteria such as siteType, hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getSitePlansLOV</p>
- **`opera-property-config-pp-cli list-of-values get-snapshot-types-lov`** - <p><strong>OperationId:</strong>getSnapshotTypesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-source-groups-lov`** - Use this API to return the list of values for source groups for a specific property based on search criteria such as includeInactive, hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getSourceGroupsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-spaces-lov`** - Use this API to return the list of values for spaces for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getSpacesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-special-requests-lov`** - Use this API to return the list of values for special requests for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getSpecialRequestsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-specials-lov`** - Use this API to return the list of values for specials for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getSpecialsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-stage-profiles-lov`** - Use this API to return the list of values for stage profiles for a specific property based on search criteria such as criteria, hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getStageProfilesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-staged-profile-preferences-lov`** - Use this API to return the list of values for staged profile preferences for a specific property based on search criteria such as resortNameId, hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getStagedProfilePreferencesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-statistics-years-lov`** - Use this API to return the list of values for statistics years based on search criteria such as year, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getStatisticsYearsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-stored-value-redeem-trx-lov`** - Use this API to return the list of values for stored value redeem transactions for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getStoredValueRedeemTrxLOV</p>
- **`opera-property-config-pp-cli list-of-values get-sub-block-lov`** - Use this API to return the list of values for sub blocks for a specific property based on search criteria such as superBlock, hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getSubBlockLOV</p>
- **`opera-property-config-pp-cli list-of-values get-summary-refresh-log-lov`** - Use this API to return the list of values for summary refresh logs for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getSummaryRefreshLogLOV</p>
- **`opera-property-config-pp-cli list-of-values get-synchronize-rate-codes-lov`** - Use this API to return the list of values for synchronize rate codes for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getSynchronizeRateCodesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-task-break-out-lov`** - Use this API to return the list of values for task break out for a specific property based on search criteria such as fromDate, hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getTaskBreakOutLOV</p>
- **`opera-property-config-pp-cli list-of-values get-task-sheet-dept-lov`** - Use this API to return the list of values for task sheet departments based on search criteria such as levelCode, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getTaskSheetDeptLOV</p>
- **`opera-property-config-pp-cli list-of-values get-task-sheet-lov`** - Use this API to return the list of values for task sheets based on search criteria such as breakOutId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getTaskSheetLOV</p>
- **`opera-property-config-pp-cli list-of-values get-task-sheet-rooms-lov`** - Use this API to return the list of values for task sheet rooms for a specific property based on search criteria such as taskSheetNo, taskCode, hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getTaskSheetRoomsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-tax-transaction-code-lov`** - Use this API to return the list of values for tax transaction code for a specific property based on search criteria such as taxCode, hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getTaxTransactionCodeLOV</p>
- **`opera-property-config-pp-cli list-of-values get-tax-types-lov`** - Use this API to return the list of values for tax types for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getTaxTypesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-telephone-category-lov`** - Use this API to return the list of values for telephone categories for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getTelephoneCategoryLOV</p>
- **`opera-property-config-pp-cli list-of-values get-template-booking-channel-room-types-lov`** - Use this API to return the list of values for booking channel room type templates based on search criteria such as bookingChannelCodes, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getTemplateBookingChannelRoomTypesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-template-fiscal-folio-parameters-lov`** - Use this API to return the list of values for fiscal folio parameter templates based on search criteria such as templateCode, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getTemplateFiscalFolioParametersLOV</p>
- **`opera-property-config-pp-cli list-of-values get-template-market-codes-lov`** - Use this API to return the list of values for market code templates based on search criteria such as includeInactive, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getTemplateMarketCodesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-template-market-groups-lov`** - Use this API to return the list of values for market group templates based on search criteria such as includeInactive, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getTemplateMarketGroupsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-template-policy-codes-lov`** - Use this API to return the list of values for policy code templates based on search criteria such as policyType, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getTemplatePolicyCodesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-template-preferences-lov`** - Use this API to return the list of values for preference templates based on search criteria such as includeGlobals, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getTemplatePreferencesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-template-room-classes-lov`** - Use this API to return the list of values for room class templates based on search criteria such as includeInactive, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getTemplateRoomClassesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-template-source-codes-lov`** - Use this API to return the list of values for source code templates based on search criteria such as includeInactive, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getTemplateSourceCodesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-template-source-groups-lov`** - Use this API to return the list of values for source group templates based on search criteria such as includeInactive, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getTemplateSourceGroupsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-template-transaction-subgroups-lov`** - Use this API to return the list of values for transaction subgroup templates based on search criteria such as fetchOnlyUniqueValues, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getTemplateTransactionSubgroupsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-test-upsell-rules-rate-code-lov`** - Use this API to return the list of values for test upsell rule rate codes for a specific property based on search criteria such as roomCategory, arrivalDate, nights, hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getTestUpsellRulesRateCodeLOV</p>
- **`opera-property-config-pp-cli list-of-values get-to-postal-codes-lov`** - Use this API to return the list of values for to postal codes based on search criteria such as country, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getToPostalCodesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-trace-date-calc-lov`** - Use this API to return the list of values for trace date calculations based on search criteria such as view, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getTraceDateCalcLOV</p>
- **`opera-property-config-pp-cli list-of-values get-trace-field-lov`** - Use this API to return the list of values for trace fields based on search criteria such as view, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getTraceFieldLOV</p>
- **`opera-property-config-pp-cli list-of-values get-transaction-adjustment-reason-codes-lov`** - Use this API to return the list of values for transaction adjustment reason codes for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getTransactionAdjustmentReasonCodesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-transaction-codes-consumption-lov`** - Use this API to return the list of values for transaction codes consumption for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getTransactionCodesConsumptionLOV</p>
- **`opera-property-config-pp-cli list-of-values get-transaction-codes-lov`** - Use this API to return the list of values for transaction codes for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getTransactionCodesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-transaction-codes-payment-lov`** - Use this API to return the list of values for transaction codes payment for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getTransactionCodesPaymentLOV</p>
- **`opera-property-config-pp-cli list-of-values get-transaction-delete-reason-codes-lov`** - Use this API to return the list of values for transaction delete reason codes for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getTransactionDeleteReasonCodesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-transaction-diversion-rule-rooms-lov`** - Use this API to return the list of values for transaction diversion rule rooms for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getTransactionDiversionRuleRoomsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-transaction-groups-lov`** - Use this API to return the list of values for transaction groups for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getTransactionGroupsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-transaction-subgroups-lov`** - Use this API to return the list of values for transaction subgroups for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getTransactionSubgroupsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-transport-types-hotel-lov`** - Use this API to return the list of values for transport types for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getTransportTypesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-transport-types-lov`** - Use this API to return the list of values for transport types for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getTransportTypesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-travel-agent-source-lov`** - Use this API to return the list of values for travel agent sources for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getTravelAgentSourceLOV</p>
- **`opera-property-config-pp-cli list-of-values get-travel-agent-source-resv-lov`** - Use this API to return the list of values for travel agent source reservations for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getTravelAgentSourceResvLOV</p>
- **`opera-property-config-pp-cli list-of-values get-trx-code-arrangement-lov`** - Use this API to return the list of values for transaction code arrangements based on search criteria such as type, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getTrxCodeArrangementLOV</p>
- **`opera-property-config-pp-cli list-of-values get-turnaway-codes-lov`** - Use this API to return the list of values for turnaway codes for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getTurnawayCodesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-udf-attributes-lov`** - Use this API to return the list of values for user defined field attributes based on search criteria such as udfCategory, udfType, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getUdfAttributesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-udfmappings-lov`** - Use this API to return the list of values for user defined field mappings based on search criteria such as moduleName, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getUDFMappingsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-upsell-default-trx-code-lov`** - Use this API to return the list of values for upsell default transaction code for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getUpsellDefaultTrxCodeLOV</p>
- **`opera-property-config-pp-cli list-of-values get-upsell-from-room-class-edit-lov`** - Use this API to return the list of values for upsell from room class edit for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getUpsellFromRoomClassEditLOV</p>
- **`opera-property-config-pp-cli list-of-values get-upsell-from-room-type-edit-lov`** - Use this API to return the list of values for upsell from room type edit for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getUpsellFromRoomTypeEditLOV</p>
- **`opera-property-config-pp-cli list-of-values get-upsell-hierarchy-levels-lov`** - Use this API to return the list of values for upsell hierarchy levels for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getUpsellHierarchyLevelsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-upsell-membership-levels-only-lov`** - Use this API to return the list of values for upsell membership levels only based on search criteria such as membershipType, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getUpsellMembershipLevelsOnlyLOV</p>
- **`opera-property-config-pp-cli list-of-values get-upsell-occupancy-levels-lov`** - Use this API to return the list of values for upsell occupancy levels for a specific property based on search criteria such as includeBlank, hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getUpsellOccupancyLevelsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-upsell-rate-categories-edit-lov`** - Use this API to return the list of values for upsell rate categories edit for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getUpsellRateCategoriesEditLOV</p>
- **`opera-property-config-pp-cli list-of-values get-upsell-rate-codes-lov`** - Use this API to return the list of values for upsell rate codes for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getUpsellRateCodesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-upsell-room-class-view-lov`** - Use this API to return the list of values for upsell room class view for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getUpsellRoomClassViewLOV</p>
- **`opera-property-config-pp-cli list-of-values get-upsell-room-type-view-lov`** - Use this API to return the list of values for upsell room type view for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getUpsellRoomTypeViewLOV</p>
- **`opera-property-config-pp-cli list-of-values get-upsell-rule-lov`** - Use this API to return the list of values for upsell rules for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getUpsellRuleLOV</p>
- **`opera-property-config-pp-cli list-of-values get-upsell-to-room-class-edit-lov`** - Use this API to return the list of values for upsell to room class edit for a specific property based on search criteria such as fromRoomClass, hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getUpsellToRoomClassEditLOV</p>
- **`opera-property-config-pp-cli list-of-values get-upsell-to-room-type-edit-lov`** - Use this API to return the list of values for upsell to room type edit for a specific property based on search criteria such as fromRoomTypeLabel, hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getUpsellToRoomTypeEditLOV</p>
- **`opera-property-config-pp-cli list-of-values get-upsell-trx-codes-lov`** - Use this API to return the list of values for upsell transaction codes for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getUpsellTrxCodesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-user-db-function-args-lov`** - Use this API to return the list of values for user database function arguments based on search criteria such as category, functionName, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getUserDbFunctionArgsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-user-db-functions-lov`** - Use this API to return the list of values for user database functions based on search criteria such as category, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getUserDbFunctionsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-user-log-activity-groups-lov`** - Use this API to return the list of values for user log activity groups for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getUserLogActivityGroupsLOV</p>
- **`opera-property-config-pp-cli list-of-values get-user-log-activity-types-lov`** - Use this API to return the list of values for user log activity types for a specific property based on search criteria such as activityGroup, hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getUserLogActivityTypesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-user-roles-lov`** - Use this API to return the list of values for user roles for a specific property based on search criteria such as roleWithDepartment, hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getUserRolesLOV</p>
- **`opera-property-config-pp-cli list-of-values get-year-setup-lov`** - Use this API to return the list of values for user hotel year setup for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getYearSetupLOV</p>
- **`opera-property-config-pp-cli list-of-values get-yield-markets-lov`** - Use this API to return the list of values for yield markets for a specific property based on search criteria such as hotelId, includeInactiveFlag, parameterName, parameterValue. <p><strong>OperationId:</strong>getYieldMarketsLOV</p>
- **`opera-property-config-pp-cli list-of-values validate`** - Use this API to validate the  the list of values based on search criteria such as validateListOfValues. <p><strong>OperationId:</strong>validateListOfValues</p> <br><p><strong><mark>This API is deprecated.</mark></strong></p>

### machines

Manage machines

- **`opera-property-config-pp-cli machines delete-interface`** - <p><strong>OperationId:</strong>deleteInterfaceMachine</p>
- **`opera-property-config-pp-cli machines get-interface`** - <p><strong>OperationId:</strong>getInterfaceMachines</p>
- **`opera-property-config-pp-cli machines put-interface`** - <p><strong>OperationId:</strong>putInterfaceMachine</p>

### mailing-action-codes

Manage mailing action codes

- **`opera-property-config-pp-cli mailing-action-codes change`** - Use this API to update Mailing Action Codes. <p><strong>OperationId:</strong>changeMailingActionCodes</p>
- **`opera-property-config-pp-cli mailing-action-codes get`** - Use this API to get Mailing Action Codes. <p><strong>OperationId:</strong>getMailingActionCodes</p>
- **`opera-property-config-pp-cli mailing-action-codes post`** - Use this API to create Mailing Action Codes. <p><strong>OperationId:</strong>postMailingActionCodes</p>
- **`opera-property-config-pp-cli mailing-action-codes remove`** - Use this API to delete Mailing Action Codes. <p><strong>OperationId:</strong>removeMailingActionCodes</p>

### market-code-templates

Manage market code templates

- **`opera-property-config-pp-cli market-code-templates change-template-market-code`** - This API is used to modify a template Market Code. Only one template Market Code can be modified at a time. <p><strong>OperationId:</strong>changeTemplateMarketCode</p>
- **`opera-property-config-pp-cli market-code-templates get-template-market-codes`** - This API is used to search for a Template Market Code. . <p><strong>OperationId:</strong>getTemplateMarketCodes</p>
- **`opera-property-config-pp-cli market-code-templates post-template-market-code`** - This API is used to create a new Template Market Code. Only one template Market Code can be Use this API to created at a time. <p><strong>OperationId:</strong>postTemplateMarketCode</p>
- **`opera-property-config-pp-cli market-code-templates remove-template-market-code`** - This API is used to  delete a Template Market Code. . <p><strong>OperationId:</strong>removeTemplateMarketCode</p>

### market-codes

Manage market codes

- **`opera-property-config-pp-cli market-codes get`** - Use this API to get Market codes. <p><strong>OperationId:</strong>getMarketCodes</p>

### market-group-template

Manage market group template

- **`opera-property-config-pp-cli market-group-template change-template-market-group`** - This API is used to modify a Template Market Group. Only one Template Market Group can be modified at a time. <p><strong>OperationId:</strong>changeTemplateMarketGroup</p>
- **`opera-property-config-pp-cli market-group-template post-template-market-group`** - This API is used to create a new Template Market Group. Only one template Market Group can be Use this API to created at a time. <p><strong>OperationId:</strong>postTemplateMarketGroup</p>
- **`opera-property-config-pp-cli market-group-template remove-template-market-group`** - You can use this API to delete a template Market Group. <p><strong>OperationId:</strong>removeTemplateMarketGroup</p>

### market-group-templates

Manage market group templates

- **`opera-property-config-pp-cli market-group-templates get-template-market-groups`** - Use this API to get  Market Group Templates. <p><strong>OperationId:</strong>getTemplateMarketGroups</p> <p>The maximum allowable limit for this API is <strong>_</strong>.</p>

### market-groups

Manage market groups

- **`opera-property-config-pp-cli market-groups get`** - This API is used to search for a Market Group. . <p><strong>OperationId:</strong>getMarketGroups</p>

### marketing-cities

Manage marketing cities

- **`opera-property-config-pp-cli marketing-cities change-template`** - Use this API to update template marketing cities. <p><strong>OperationId:</strong>changeTemplateMarketingCities</p>
- **`opera-property-config-pp-cli marketing-cities copy`** - Copy marketing cities to resorts. <p><strong>OperationId:</strong>copyMarketingCities</p>
- **`opera-property-config-pp-cli marketing-cities get-template`** - Use this API to get template marketing cities. <p><strong>OperationId:</strong>getTemplateMarketingCities</p>
- **`opera-property-config-pp-cli marketing-cities post-template`** - Use this API to create new template marketing cities. <p><strong>OperationId:</strong>postTemplateMarketingCities</p>
- **`opera-property-config-pp-cli marketing-cities remove-template`** - Use this API to delete template marketing cities. <p><strong>OperationId:</strong>removeTemplateMarketingCities</p>

### marketing-cities-by-region

Manage marketing cities by region

- **`opera-property-config-pp-cli marketing-cities-by-region get`** - Use this API to get marketing cities by region. <p><strong>OperationId:</strong>getMarketingCitiesByRegion</p>

### marketing-regions

Manage marketing regions

- **`opera-property-config-pp-cli marketing-regions delete`** - Use this API to delete Marketing Regions. <p><strong>OperationId:</strong>deleteMarketingRegions</p>
- **`opera-property-config-pp-cli marketing-regions get`** - Use this API to get Marketing Regions. <p><strong>OperationId:</strong>getMarketingRegions</p>
- **`opera-property-config-pp-cli marketing-regions post`** - Use this API to create Marketing Regions. <p><strong>OperationId:</strong>postMarketingRegions</p>
- **`opera-property-config-pp-cli marketing-regions put`** - Use this API to update Marketing Regions. <p><strong>OperationId:</strong>putMarketingRegions</p>

### meal-types

Manage meal types

- **`opera-property-config-pp-cli meal-types delete`** - Use this API to delete Meal Types. <p><strong>OperationId:</strong>deleteMealTypes</p>
- **`opera-property-config-pp-cli meal-types get`** - Use this API to get Meal Types. <p><strong>OperationId:</strong>getMealTypes</p>
- **`opera-property-config-pp-cli meal-types post`** - Use this API to create Meal Types. <p><strong>OperationId:</strong>postMealTypes</p>
- **`opera-property-config-pp-cli meal-types put`** - Use this API to update Meal Types. <p><strong>OperationId:</strong>putMealTypes</p>

### membership-awards

Manage membership awards

- **`opera-property-config-pp-cli membership-awards delete`** - You can use this API to delete Membership Awards. <p><strong>OperationId:</strong>deleteMembershipAwards</p>
- **`opera-property-config-pp-cli membership-awards get`** - You can use this API to get Membership Awards. <p><strong>OperationId:</strong>getMembershipAwards</p> <p>The maximum allowable limit for this API is <strong>200</strong>.</p>
- **`opera-property-config-pp-cli membership-awards post`** - You can use this API to create Membership Awards. <p><strong>OperationId:</strong>postMembershipAwards</p>
- **`opera-property-config-pp-cli membership-awards put`** - You can use this API to change Membership Awards. <p><strong>OperationId:</strong>putMembershipAwards</p>

### membership-benefit-programs

Manage membership benefit programs

- **`opera-property-config-pp-cli membership-benefit-programs delete`** - This API will allow you to delete s Membership Benefit Programs of a Membership Type.  <p><strong>OperationId:</strong>deleteMembershipBenefitPrograms</p>
- **`opera-property-config-pp-cli membership-benefit-programs get`** - This API allows you to fetch Membership Benefit Programs of Membership Type. A Benefit Program is configurable for a Membership Type when OCIS or ORS license is active and Membership Type meets following criteria - primary central setup, not externally controlled and point calculation method is Manual Batch. <p><strong>OperationId:</strong>getMembershipBenefitPrograms</p> <p>This API allows a time span of <strong>90</strong> days.</p>
- **`opera-property-config-pp-cli membership-benefit-programs post`** - This API is used to create Membership Benefit Programs of a Membership Type. A Benefit Program is configurable for a Membership Type when OCIS or ORS license is active and Membership Type meets following criteria  - primary  central setup,  not externally controlled and point calculation method is Manual Batch. <p><strong>OperationId:</strong>postMembershipBenefitPrograms</p>
- **`opera-property-config-pp-cli membership-benefit-programs put`** - This API allows you to modify Membership Benefit Programs of Membership Type. A Benefit Program is configurable for a Membership Type when OCIS or ORS license is active and Membership Type meets following criteria  - primary central setup, not externally controlled and point calculation method is Manual Batch. <p><strong>OperationId:</strong>putMembershipBenefitPrograms</p>

### membership-claim-origins

Manage membership claim origins

- **`opera-property-config-pp-cli membership-claim-origins change`** - Use this API to update Membership Claim Origins. <p><strong>OperationId:</strong>changeMembershipClaimOrigins</p>
- **`opera-property-config-pp-cli membership-claim-origins get`** - Use this API to get Membership Claim Origins. <p><strong>OperationId:</strong>getMembershipClaimOrigins</p>
- **`opera-property-config-pp-cli membership-claim-origins post`** - Use this API to create Membership Claim Origins. <p><strong>OperationId:</strong>postMembershipClaimOrigins</p>
- **`opera-property-config-pp-cli membership-claim-origins remove`** - Use this API to delete Membership Claim Origins. <p><strong>OperationId:</strong>removeMembershipClaimOrigins</p>

### membership-claim-types

Manage membership claim types

- **`opera-property-config-pp-cli membership-claim-types change`** - Use this API to update Membership Claim Types. <p><strong>OperationId:</strong>changeMembershipClaimTypes</p>
- **`opera-property-config-pp-cli membership-claim-types get`** - Use this API to get Membership Claim Types. <p><strong>OperationId:</strong>getMembershipClaimTypes</p>
- **`opera-property-config-pp-cli membership-claim-types post`** - Use this API to create Membership Claim Types. <p><strong>OperationId:</strong>postMembershipClaimTypes</p>
- **`opera-property-config-pp-cli membership-claim-types remove`** - Use this API to delete Membership Claim Types. <p><strong>OperationId:</strong>removeMembershipClaimTypes</p>

### membership-classes

Manage membership classes

- **`opera-property-config-pp-cli membership-classes delete`** - Delete an existing membership class. <p><strong>OperationId:</strong>deleteMembershipClasses</p>
- **`opera-property-config-pp-cli membership-classes get`** - Retrieve a list of membership classes that are configured. <p><strong>OperationId:</strong>getMembershipClasses</p>
- **`opera-property-config-pp-cli membership-classes post`** - Create a new membership class. <p><strong>OperationId:</strong>postMembershipClasses</p>
- **`opera-property-config-pp-cli membership-classes put`** - Update an existing membership class <p><strong>OperationId:</strong>putMembershipClasses</p>

### membership-enrollment-codes

Manage membership enrollment codes

- **`opera-property-config-pp-cli membership-enrollment-codes change`** - Use this API to update Membership Enrollment Codes. <p><strong>OperationId:</strong>changeMembershipEnrollmentCodes</p>
- **`opera-property-config-pp-cli membership-enrollment-codes get`** - Use this API to get Membership Enrollment Codes. <p><strong>OperationId:</strong>getMembershipEnrollmentCodes</p>
- **`opera-property-config-pp-cli membership-enrollment-codes post`** - Use this API to create Membership Enrollment Codes. <p><strong>OperationId:</strong>postMembershipEnrollmentCodes</p>
- **`opera-property-config-pp-cli membership-enrollment-codes remove`** - Use this API to delete Membership Enrollment Codes. <p><strong>OperationId:</strong>removeMembershipEnrollmentCodes</p>

### membership-enrollment-groups

Manage membership enrollment groups

- **`opera-property-config-pp-cli membership-enrollment-groups delete`** - delete an existing membership group. <p><strong>OperationId:</strong>deleteMembershipEnrollmentGroups</p>
- **`opera-property-config-pp-cli membership-enrollment-groups get`** - Retrieve a list of membership Enrollment Groups that are configured. <p><strong>OperationId:</strong>getMembershipEnrollmentGroups</p> <p>The maximum allowable limit for this API is <strong>200</strong>.</p>
- **`opera-property-config-pp-cli membership-enrollment-groups post`** - Create a new membership enrollment group. <p><strong>OperationId:</strong>postMembershipEnrollmentGroups</p>
- **`opera-property-config-pp-cli membership-enrollment-groups put`** - Update an existing membership group. <p><strong>OperationId:</strong>putMembershipEnrollmentGroups</p>

### membership-folio-texts

Manage membership folio texts

- **`opera-property-config-pp-cli membership-folio-texts post`** - You can use this API to Set Membership folio texts. <p><strong>OperationId:</strong>postMembershipFolioTexts</p>

### membership-level-rules

Manage membership level rules

- **`opera-property-config-pp-cli membership-level-rules get`** - You can use this API to get Membership Level Rules.<br><p><strong>OperationId:</strong>getMembershipLevelRules</p>
- **`opera-property-config-pp-cli membership-level-rules post`** - You can use this API to create Membership Level Rules.<br><p><strong>OperationId:</strong>postMembershipLevelRules</p>
- **`opera-property-config-pp-cli membership-level-rules put`** - You can use this API to change Membership Level Rules.<br><p><strong>OperationId:</strong>putMembershipLevelRules</p>

### membership-levels

Manage membership levels

- **`opera-property-config-pp-cli membership-levels delete`** - You can use this API to delete Membership levels. <p><strong>OperationId:</strong>deleteMembershipLevels</p>
- **`opera-property-config-pp-cli membership-levels get`** - You can use this API to get Membership levels. <p><strong>OperationId:</strong>getMembershipLevels</p>
- **`opera-property-config-pp-cli membership-levels post`** - You can use this API to create Membership levels. <p><strong>OperationId:</strong>postMembershipLevels</p>
- **`opera-property-config-pp-cli membership-levels put`** - You can use this API to change Membership levels. <p><strong>OperationId:</strong>putMembershipLevels</p>

### membership-market-groups

Manage membership market groups

- **`opera-property-config-pp-cli membership-market-groups delete`** - You can use this API to delete Membership market groups. <p><strong>OperationId:</strong>deleteMembershipMarketGroups</p>
- **`opera-property-config-pp-cli membership-market-groups get`** - You can use this API to get Membership market groups. <p><strong>OperationId:</strong>getMembershipMarketGroups</p>
- **`opera-property-config-pp-cli membership-market-groups post`** - You can use this API to create Membership market groups. <p><strong>OperationId:</strong>postMembershipMarketGroups</p>
- **`opera-property-config-pp-cli membership-market-groups put`** - You can use this API to change Membership market groups. <p><strong>OperationId:</strong>putMembershipMarketGroups</p>

### membership-origin-groups

Manage membership origin groups

- **`opera-property-config-pp-cli membership-origin-groups delete`** - You can use this API to delete Membership origin group.<p><strong>OperationId:</strong>deleteMembershipOriginGroup</p>
- **`opera-property-config-pp-cli membership-origin-groups get`** - You can use this API to get Membership origin groups. <p><strong>OperationId:</strong>getMembershipOriginGroups</p>
- **`opera-property-config-pp-cli membership-origin-groups post`** - You can use this API to create Membership origin group.<p><strong>OperationId:</strong>postMembershipOriginGroup</p>
- **`opera-property-config-pp-cli membership-origin-groups put`** - You can use this API to change Membership origin group.<p><strong>OperationId:</strong>putMembershipOriginGroup</p>

### membership-property-groups

Manage membership property groups

- **`opera-property-config-pp-cli membership-property-groups delete`** - You can use this API to delete Membership property groups. <p><strong>OperationId:</strong>deleteMembershipPropertyGroups</p>
- **`opera-property-config-pp-cli membership-property-groups get`** - You can use this API to get Membership property groups. <p><strong>OperationId:</strong>getMembershipPropertyGroups</p>
- **`opera-property-config-pp-cli membership-property-groups post`** - You can use this API to create Membership property groups. <p><strong>OperationId:</strong>postMembershipPropertyGroups</p>
- **`opera-property-config-pp-cli membership-property-groups put`** - You can use this API to change Membership property groups. <p><strong>OperationId:</strong>putMembershipPropertyGroups</p>

### membership-rate-groups

Manage membership rate groups

- **`opera-property-config-pp-cli membership-rate-groups delete`** - You can use this API to delete Membership rate groups. <p><strong>OperationId:</strong>deleteMembershipRateGroups</p>
- **`opera-property-config-pp-cli membership-rate-groups get`** - You can use this API to get Membership rate groups. <p><strong>OperationId:</strong>getMembershipRateGroups</p>
- **`opera-property-config-pp-cli membership-rate-groups post`** - You can use this API to create Membership rate groups. <p><strong>OperationId:</strong>postMembershipRateGroups</p>
- **`opera-property-config-pp-cli membership-rate-groups put`** - You can use this API to change Membership rate groups. <p><strong>OperationId:</strong>putMembershipRateGroups</p>

### membership-rates

Manage membership rates

- **`opera-property-config-pp-cli membership-rates delete`** - You can use this API to delete Membership rates. <p><strong>OperationId:</strong>deleteMembershipRates</p>
- **`opera-property-config-pp-cli membership-rates get`** - You can use this API to get Membership rates. <p><strong>OperationId:</strong>getMembershipRates</p>
- **`opera-property-config-pp-cli membership-rates post`** - You can use this API to create Membership rates. <p><strong>OperationId:</strong>postMembershipRates</p>
- **`opera-property-config-pp-cli membership-rates put`** - You can use this API to change Membership rates. <p><strong>OperationId:</strong>putMembershipRates</p>

### membership-revenue-types

Manage membership revenue types

- **`opera-property-config-pp-cli membership-revenue-types delete`** - You can use this API to delete Membership revenue types.<br><p><strong><mark>This API is deprecated.</mark></strong></p> <p><strong>OperationId:</strong>deleteMembershipRevenueTypes</p>
- **`opera-property-config-pp-cli membership-revenue-types get`** - You can use this API to get Membership revenue types.<br><p><strong><mark>This API is deprecated.</mark></strong></p> <p><strong>OperationId:</strong>getMembershipRevenueTypes</p>
- **`opera-property-config-pp-cli membership-revenue-types post`** - You can use this API to create Membership revenue types.<br><p><strong><mark>This API is deprecated.</mark></strong></p> <p><strong>OperationId:</strong>postMembershipRevenueTypes</p>
- **`opera-property-config-pp-cli membership-revenue-types put`** - You can use this API to change Membership revenue types.<br><p><strong><mark>This API is deprecated.</mark></strong></p> <p><strong>OperationId:</strong>putMembershipRevenueTypes</p>

### membership-room-groups

Manage membership room groups

- **`opera-property-config-pp-cli membership-room-groups delete`** - You can use this API to delete Membership room groups.<br><p><strong><mark>This API is deprecated.</mark></strong></p> <p><strong>OperationId:</strong>deleteMembershipRoomGroups</p>
- **`opera-property-config-pp-cli membership-room-groups get`** - You can use this API to get Membership room groups.<br><p><strong><mark>This API is deprecated.</mark></strong></p> <p><strong>OperationId:</strong>getMembershipRoomGroups</p>
- **`opera-property-config-pp-cli membership-room-groups post`** - You can use this API to create Membership room groups.<br><p><strong><mark>This API is deprecated.</mark></strong></p> <p><strong>OperationId:</strong>postMembershipRoomGroups</p>
- **`opera-property-config-pp-cli membership-room-groups put`** - You can use this API to change Membership room groups.<br><p><strong><mark>This API is deprecated.</mark></strong></p> <p><strong>OperationId:</strong>putMembershipRoomGroups</p>

### membership-source-groups

Manage membership source groups

- **`opera-property-config-pp-cli membership-source-groups delete`** - You can use this API to delete Membership Source group.<p><strong>OperationId:</strong>deleteMembershipSourceGroup</p>
- **`opera-property-config-pp-cli membership-source-groups get`** - You can use this API to get Membership source groups. <p><strong>OperationId:</strong>getMembershipSourceGroups</p>
- **`opera-property-config-pp-cli membership-source-groups post`** - You can use this API to create Membership source group.<p><strong>OperationId:</strong>postMembershipSourceGroup</p>
- **`opera-property-config-pp-cli membership-source-groups put`** - You can use this API to change Membership source group.<p><strong>OperationId:</strong>putMembershipSourceGroup</p>

### membership-status-codes

Manage membership status codes

- **`opera-property-config-pp-cli membership-status-codes change`** - Use this API to update Membership Status Codes. <p><strong>OperationId:</strong>changeMembershipStatusCodes</p>
- **`opera-property-config-pp-cli membership-status-codes get`** - Use this API to get Membership Status Codes. <p><strong>OperationId:</strong>getMembershipStatusCodes</p>
- **`opera-property-config-pp-cli membership-status-codes post`** - Use this API to create Membership Status Codes. <p><strong>OperationId:</strong>postMembershipStatusCodes</p>
- **`opera-property-config-pp-cli membership-status-codes remove`** - Use this API to delete Membership Status Codes. <p><strong>OperationId:</strong>removeMembershipStatusCodes</p>

### membership-type-rules

Manage membership type rules

- **`opera-property-config-pp-cli membership-type-rules delete`** - You can use this API to delete Membership type rules. <p><strong>OperationId:</strong>deleteMembershipTypeRules</p>
- **`opera-property-config-pp-cli membership-type-rules get`** - get Membership type rules based on criteria <p><strong>OperationId:</strong>getMembershipTypeRules</p>
- **`opera-property-config-pp-cli membership-type-rules get-membershiptyperules`** - You can use this API to get Membership type rule details. <p><strong>OperationId:</strong>getMembershipTypeRule</p>
- **`opera-property-config-pp-cli membership-type-rules post`** - You can use this API to create Membership type rules. <p><strong>OperationId:</strong>postMembershipTypeRules</p>
- **`opera-property-config-pp-cli membership-type-rules put`** - You can use this API to change Membership type rules. <p><strong>OperationId:</strong>putMembershipTypeRules</p>

### membership-types

Manage membership types

- **`opera-property-config-pp-cli membership-types delete`** - Use this API to delete an existing Membership Type <p><strong>OperationId:</strong>deleteMembershipTypes</p>
- **`opera-property-config-pp-cli membership-types get`** - Membership types enable you to identify, organize, and manage the membership programs on a profile. For example, your property might have a guest loyalty program that awards guests based on the amount of revenue generated or the number of stays per year. You would create a specific membership type for this program. This API will retrieve all configured Membership Types configured. <p><strong>OperationId:</strong>getMembershipTypes</p>
- **`opera-property-config-pp-cli membership-types get-membershiptypes`** - Use this API to get a specific Membership Type and its details. <p><strong>OperationId:</strong>getMembershipType</p>
- **`opera-property-config-pp-cli membership-types post`** - Membership types enable you to identify, organize, and manage the membership programs on a profile. For example, your property might have a guest loyalty program that awards guests based on the amount of revenue generated or the number of stays per year. You would create a specific membership type for this program. <p><strong>OperationId:</strong>postMembershipTypes</p>
- **`opera-property-config-pp-cli membership-types put`** - Use this API to update an existing Membership Type <p><strong>OperationId:</strong>putMembershipType</p>

### menu-classes

Manage menu classes


### move-reason-codes

Manage move reason codes

- **`opera-property-config-pp-cli move-reason-codes delete`** - Use this API to delete Move Reason Codes. <p><strong>OperationId:</strong>deleteMoveReasonCodes</p>
- **`opera-property-config-pp-cli move-reason-codes get`** - Use this API to get Move Reason Codes. <p><strong>OperationId:</strong>getMoveReasonCodes</p>
- **`opera-property-config-pp-cli move-reason-codes post`** - Use this API to create Move Reason Codes. <p><strong>OperationId:</strong>postMoveReasonCodes</p>
- **`opera-property-config-pp-cli move-reason-codes put`** - Use this API to update Move Reason Codes. <p><strong>OperationId:</strong>putMoveReasonCodes</p>

### nationalities

Manage nationalities

- **`opera-property-config-pp-cli nationalities delete`** - Use this API to delete Nationalities. <p><strong>OperationId:</strong>deleteNationalities</p>
- **`opera-property-config-pp-cli nationalities get`** - Use this API to get Nationalities. <p><strong>OperationId:</strong>getNationalities</p>
- **`opera-property-config-pp-cli nationalities post`** - Use this API to create Nationalities. <p><strong>OperationId:</strong>postNationalities</p>
- **`opera-property-config-pp-cli nationalities put`** - Use this API to update Nationalities. <p><strong>OperationId:</strong>putNationalities</p>

### no-show-posting-rules

Manage no show posting rules

- **`opera-property-config-pp-cli no-show-posting-rules delete`** - Operation to remove No Show Posting Rules. <p><strong>OperationId:</strong>deleteNoShowPostingRules</p>
- **`opera-property-config-pp-cli no-show-posting-rules get`** - Operation to fetch No Show Posting Rules. <p><strong>OperationId:</strong>getNoShowPostingRules</p>
- **`opera-property-config-pp-cli no-show-posting-rules post`** - Operation to create No Show Posting Rules. <p><strong>OperationId:</strong>postNoShowPostingRules</p>
- **`opera-property-config-pp-cli no-show-posting-rules put`** - Operation to change No Show Posting Rules. <p><strong>OperationId:</strong>putNoShowPostingRules</p>

### note-types

Manage note types

- **`opera-property-config-pp-cli note-types change`** - Use this API to update Note Types. <p><strong>OperationId:</strong>changeNoteTypes</p>
- **`opera-property-config-pp-cli note-types get`** - Use this API to get Note Types. <p><strong>OperationId:</strong>getNoteTypes</p>
- **`opera-property-config-pp-cli note-types post`** - Use this API to create Note Types. <p><strong>OperationId:</strong>postNoteTypes</p>
- **`opera-property-config-pp-cli note-types remove`** - Use this API to delete Note Types. <p><strong>OperationId:</strong>removeNoteTypes</p>

### notes

Manage notes

- **`opera-property-config-pp-cli notes remove-hotel`** - Use this API to delete Note information. <p><strong>OperationId:</strong>removeHotelNotes</p>

### number-descriptions

Manage number descriptions

- **`opera-property-config-pp-cli number-descriptions get`** - The operation accepts code and/or descriptions for numbers as search criteria in fetch request and returns numbers, descriptions that match the criteria. <p><strong>OperationId:</strong>getNumberDescriptions</p>
- **`opera-property-config-pp-cli number-descriptions put`** - The operation is to change the description corresponding to a number. <p><strong>OperationId:</strong>putNumberDescriptions</p>

### oeds-api

Manage oeds api

- **`opera-property-config-pp-cli oeds-api change-oedsconfig-data`** - This API update the OEDS API by specifying the Module Name, Operation Name in the request. <p><strong>OperationId:</strong>changeOEDSConfigData</p>
- **`opera-property-config-pp-cli oeds-api get-oedsconfig-data`** - This API fetches OEDS APIs, based on search criteria such as Module Name, Operation Name and Legacy.<p><strong>OperationId:</strong>getOEDSConfigData</p>

### opera-app-url

Manage opera app url

- **`opera-property-config-pp-cli opera-app-url get`** - This API will fetch all the OPERA application url <p><strong>OperationId:</strong>getOperaAppUrl</p>

### opera-cloud-block-hotels

Manage hotels


### opera-cloud-block-services

Manage services

- **`opera-property-config-pp-cli opera-cloud-block-services ping-block-config`** - Ping Block Configuration Service <p><strong>OperationId:</strong>pingBlockConfigService</p>
- **`opera-property-config-pp-cli opera-cloud-block-services ping-chain-config`** - NA <p><strong>OperationId:</strong>pingChainConfigServices</p>

### opera-cloud-content-hotels

Manage hotels


### opera-cloud-crm-hotels

Manage hotels


### opera-cloud-crm-services

Manage services

- **`opera-property-config-pp-cli opera-cloud-crm-services ping-chain-config`** - Ping Chain Configuration Service <p><strong>OperationId:</strong>pingChainConfigServices</p>
- **`opera-property-config-pp-cli opera-cloud-crm-services ping-hotel-config`** - Ping Hotel Configuration Service <p><strong>OperationId:</strong>pingHotelConfigServices</p>
- **`opera-property-config-pp-cli opera-cloud-crm-services ping-membership-config`** - Ping Membership Configuration Service <p><strong>OperationId:</strong>pingMembershipConfigService</p>
- **`opera-property-config-pp-cli opera-cloud-crm-services ping-profile-config`** - Ping Profile Configuration Service <p><strong>OperationId:</strong>pingProfileConfigService</p>

### opera-cloud-enterprise-hotels

Manage hotels

- **`opera-property-config-pp-cli opera-cloud-enterprise-hotels get`** - Use this API to return hotel configuration information based on search criteria such as hotelId, name. <p><strong>OperationId:</strong>getHotels</p>
- **`opera-property-config-pp-cli opera-cloud-enterprise-hotels get-hotelid`** - Use this API to return hotel configuration information details for a specific property. Specific areas of configuration can be returned based on the fetchInstructions query parameter such as General, Attraction, Airports, Alternatehotels, Raterange, etc.. <p><strong>OperationId:</strong>getHotel</p>
- **`opera-property-config-pp-cli opera-cloud-enterprise-hotels put`** - Use this API to update hotel configuration information. <p><strong>OperationId:</strong>putHotel</p>
- **`opera-property-config-pp-cli opera-cloud-enterprise-hotels remove-attractions-by-code`** - Use this API to remove an existing attraction. <p><strong>OperationId:</strong>removeAttractionsByCode</p>

### opera-cloud-enterprise-services

Manage services

- **`opera-property-config-pp-cli opera-cloud-enterprise-services ping-chain-config`** - NA <p><strong>OperationId:</strong>pingChainConfigServices</p>
- **`opera-property-config-pp-cli opera-cloud-enterprise-services ping-external-config`** - NA <p><strong>OperationId:</strong>pingExternalConfigServices</p>
- **`opera-property-config-pp-cli opera-cloud-enterprise-services ping-hotel-config`** - NA <p><strong>OperationId:</strong>pingHotelConfigServices</p>

### opera-cloud-enterprise-upsert

Manage upsert

- **`opera-property-config-pp-cli opera-cloud-enterprise-upsert change-brand-codes`** - Use this API to create/update Brand Code. <p><strong>OperationId:</strong>changeUpsertBrandCodes</p>
- **`opera-property-config-pp-cli opera-cloud-enterprise-upsert update-flex-field`** - Operation to create/update flex field. <p><strong>OperationId:</strong>updateUpsertFlexField</p>

### opera-cloud-event-hotels

Manage hotels


### opera-cloud-event-upsert

Manage upsert

- **`opera-property-config-pp-cli opera-cloud-event-upsert change-event-codes`** - Use this API to create/update Hotel Event Codes. <p><strong>OperationId:</strong>changeUpsertEventCodes</p>
- **`opera-property-config-pp-cli opera-cloud-event-upsert change-function-space-event-types`** - Use this API to Create/update Function Space Event Types. <p><strong>OperationId:</strong>changeUpsertFunctionSpaceEventTypes</p>

### opera-cloud-export-hotels

Manage hotels


### opera-cloud-export-services

Manage services

- **`opera-property-config-pp-cli opera-cloud-export-services ping-export`** - <p><strong>OperationId:</strong>pingExportServices</p>

### opera-cloud-front-account-types

Manage account types

- **`opera-property-config-pp-cli opera-cloud-front-account-types delete-araccount-types`** - Operation to remove account types. <p><strong>OperationId:</strong>deleteARAccountTypes</p>
- **`opera-property-config-pp-cli opera-cloud-front-account-types post-araccount-types`** - Operation to create account types. <p><strong>OperationId:</strong>postARAccountTypes</p>
- **`opera-property-config-pp-cli opera-cloud-front-account-types put-araccount-types`** - Operation to change account types. <p><strong>OperationId:</strong>putARAccountTypes</p>

### opera-cloud-front-hotels

Manage hotels


### opera-cloud-front-services

Manage services

- **`opera-property-config-pp-cli opera-cloud-front-services ping-accounts-receivables`** - <p><strong>OperationId:</strong>pingAccountsReceivables</p>
- **`opera-property-config-pp-cli opera-cloud-front-services ping-cashiering-config`** - <p><strong>OperationId:</strong>pingCashieringConfigService</p>
- **`opera-property-config-pp-cli opera-cloud-front-services ping-commision-config`** - <p><strong>OperationId:</strong>pingCommisionConfigServices</p>
- **`opera-property-config-pp-cli opera-cloud-front-services ping-credit-card`** - <p><strong>OperationId:</strong>pingCreditCardService</p>
- **`opera-property-config-pp-cli opera-cloud-front-services ping-end-of-day-config`** - <p><strong>OperationId:</strong>pingEndOfDayConfigServices</p>

### opera-cloud-front-upsert

Manage upsert

- **`opera-property-config-pp-cli opera-cloud-front-upsert change-folio-type-legend-mapping-config`** - Operation to create/change folio type legend mappings config. <p><strong>OperationId:</strong>changeUpsertFolioTypeLegendMappingConfig</p>
- **`opera-property-config-pp-cli opera-cloud-front-upsert put-cashiers`** - This Operation to create/Change a Cashier. <p><strong>OperationId:</strong>putUpsertCashiers</p>
- **`opera-property-config-pp-cli opera-cloud-front-upsert put-currency-exchange-service-taxes`** - Operation to create/change currency exchange service taxes. <p><strong>OperationId:</strong>putUpsertCurrencyExchangeServiceTaxes</p>
- **`opera-property-config-pp-cli opera-cloud-front-upsert put-custom-number-config`** - <p><strong>OperationId:</strong>putUpsertCustomNumberConfig</p>
- **`opera-property-config-pp-cli opera-cloud-front-upsert put-fiscal-folio-parameters`** - Operation to create/change Fiscal Folio Parameters. <p><strong>OperationId:</strong>putUpsertFiscalFolioParameters</p>
- **`opera-property-config-pp-cli opera-cloud-front-upsert put-fiscal-years`** - Operation to create/change Fiscal Years. <p><strong>OperationId:</strong>putUpsertFiscalYears</p>
- **`opera-property-config-pp-cli opera-cloud-front-upsert put-folio-copy-legends`** - Operation to create/change folio copy legends information <p><strong>OperationId:</strong>putUpsertFolioCopyLegends</p>
- **`opera-property-config-pp-cli opera-cloud-front-upsert put-folio-print-queues`** - Operation to create/change folio print queues. <p><strong>OperationId:</strong>putUpsertFolioPrintQueues</p>
- **`opera-property-config-pp-cli opera-cloud-front-upsert put-folio-types-config`** - Operation to create/change Folio Type Names. <p><strong>OperationId:</strong>putUpsertFolioTypesConfig</p>
- **`opera-property-config-pp-cli opera-cloud-front-upsert put-guinumber-rules`** - Operation to create/change GUI Number rules <p><strong>OperationId:</strong>putGputUpsertGUINumberRulesUINumberRules</p>
- **`opera-property-config-pp-cli opera-cloud-front-upsert put-revenue-type-mapping`** - <p><strong>OperationId:</strong>putUpsertRevenueTypeMapping</p>
- **`opera-property-config-pp-cli opera-cloud-front-upsert put-vouchers`** - <p><strong>OperationId:</strong>putUpsertVouchers</p>

### opera-cloud-integration-hotels

Manage hotels


### opera-cloud-list-services

Manage services

- **`opera-property-config-pp-cli opera-cloud-list-services delete-lovservice-cache`** - Use this API to delete the the list of values service cache. <p><strong>OperationId:</strong>deleteLOVServiceCache</p>
- **`opera-property-config-pp-cli opera-cloud-list-services ping-lovservice`** - Use this API to return the the list of values service version. <p><strong>OperationId:</strong>pingLOVService</p>

### opera-cloud-report-services

Manage services

- **`opera-property-config-pp-cli opera-cloud-report-services ping-reports-config-status`** - <p><strong>OperationId:</strong>pingReportsConfigServiceStatus</p>

### opera-cloud-reservation-hotels

Manage hotels


### opera-cloud-reservation-services

Manage services

- **`opera-property-config-pp-cli opera-cloud-reservation-services ping-reservation-config`** - Ping Reservation Configuration Service <p><strong>OperationId:</strong>pingReservationConfigService</p>

### opera-cloud-reservation-upsert

Manage upsert

- **`opera-property-config-pp-cli opera-cloud-reservation-upsert put-auto-attach-elements`** - Create/update the configuration of an Auto Attach Element Rule that exists on a property. <p><strong>OperationId:</strong>putUpsertAutoAttachElements</p>

### opera-cloud-room-hotels

Manage hotels


### opera-cloud-room-profiles

Manage profiles


### opera-cloud-room-services

Manage services

- **`opera-property-config-pp-cli opera-cloud-room-services ping-room-rotation-config`** - This API facilitates status check of room rotation service <p><strong>OperationId:</strong>pingRoomRotationConfigService</p>

### opera-cloud-room-upsert

Manage upsert

- **`opera-property-config-pp-cli opera-cloud-room-upsert change-room-hierarchies`** - Use this API to Create/update Room Hierarchies. <p><strong>OperationId:</strong>changeUpsertRoomHierarchies</p>
- **`opera-property-config-pp-cli opera-cloud-room-upsert set-building-floor-mappings`** - You can use this API to set Hotel level floor mappings to buildings. <p><strong>OperationId:</strong>setUpsertBuildingFloorMappings</p>

### opera-control-sequences

Manage opera control sequences

- **`opera-property-config-pp-cli opera-control-sequences get`** - Operation to fetch Opera Document Sequences. <p><strong>OperationId:</strong>getOperaControlSequences</p>
- **`opera-property-config-pp-cli opera-control-sequences put`** - Operation to change Opera Document Sequences. <p><strong>OperationId:</strong>putOperaControlSequences</p>

### operation

Manage operation

- **`opera-property-config-pp-cli operation get`** - This API will fetch all the operations wrt a code. <p><strong>OperationId:</strong>getOperation</p>

### origin-codes

Manage origin codes

- **`opera-property-config-pp-cli origin-codes delete`** - Use this API to delete Origin Codes. <p><strong>OperationId:</strong>deleteOriginCodes</p>
- **`opera-property-config-pp-cli origin-codes get`** - Use this API to get Origin Codes. <p><strong>OperationId:</strong>getOriginCodes</p>
- **`opera-property-config-pp-cli origin-codes post`** - Use this API to create Origin Codes. <p><strong>OperationId:</strong>postOriginCodes</p>
- **`opera-property-config-pp-cli origin-codes put`** - Use this API to update Origin Codes. <p><strong>OperationId:</strong>putOriginCodes</p>

### out-of-order-service-reasons

Manage out of order service reasons

- **`opera-property-config-pp-cli out-of-order-service-reasons change-template`** - Use this API to update a template Out Of Order Service Reason Code. <p><strong>OperationId:</strong>changeTemplateOutOfOrderServiceReasons</p>
- **`opera-property-config-pp-cli out-of-order-service-reasons get-template`** - Use this API to get template Out Of Order Service Reasons. <p><strong>OperationId:</strong>getTemplateOutOfOrderServiceReasons</p>
- **`opera-property-config-pp-cli out-of-order-service-reasons post-template`** - Use this API to create a template Out Of Order Service Reason Code. <p><strong>OperationId:</strong>postTemplateOutOfOrderServiceReasons</p>
- **`opera-property-config-pp-cli out-of-order-service-reasons remove-template`** - Use this API to delete a template Out Of Order Service Reason Code. <p><strong>OperationId:</strong>removeTemplateOutOfOrderServiceReasons</p>

### override-reasons

Manage override reasons

- **`opera-property-config-pp-cli override-reasons delete`** - Use this API to delete an existing Room Rotation Override Reason. <p><strong>OperationId:</strong>deleteOverrideReasons</p>
- **`opera-property-config-pp-cli override-reasons get`** - Use this API to get configured Room Rotation Override Reasons <p><strong>OperationId:</strong>getOverrideReasons</p>
- **`opera-property-config-pp-cli override-reasons post`** - Use this API to create a new Room Rotation Override Reason. <p><strong>OperationId:</strong>postOverrideReasons</p>
- **`opera-property-config-pp-cli override-reasons put`** - Use this API to update an existing Room Rotation Override Reason. <p><strong>OperationId:</strong>putOverrideReasons</p>

### owner-teams

Manage owner teams

- **`opera-property-config-pp-cli owner-teams change`** - Use this API to update Owner Teams. <p><strong>OperationId:</strong>changeOwnerTeams</p>
- **`opera-property-config-pp-cli owner-teams get`** - Use this API to get Owner Teams. <p><strong>OperationId:</strong>getOwnerTeams</p>
- **`opera-property-config-pp-cli owner-teams post`** - Use this API to create Owner Teams. <p><strong>OperationId:</strong>postOwnerTeams</p>
- **`opera-property-config-pp-cli owner-teams remove`** - Use this API to delete Owner Teams. <p><strong>OperationId:</strong>removeOwnerTeams</p>

### package-arrangement-codes

Manage package arrangement codes

- **`opera-property-config-pp-cli package-arrangement-codes copy`** - <p><strong>OperationId:</strong>copyPackageArrangementCodes</p>
- **`opera-property-config-pp-cli package-arrangement-codes delete`** - <p><strong>OperationId:</strong>deletePackageArrangementCodes</p>
- **`opera-property-config-pp-cli package-arrangement-codes get`** - <p><strong>OperationId:</strong>getPackageArrangementCodes</p>
- **`opera-property-config-pp-cli package-arrangement-codes post`** - <p><strong>OperationId:</strong>postPackageArrangementCodes</p>
- **`opera-property-config-pp-cli package-arrangement-codes put`** - <p><strong>OperationId:</strong>putPackageArrangementCodes</p>

### parameters

Manage parameters

- **`opera-property-config-pp-cli parameters get-opera`** - Use this API to get OPERA Parameters. <p><strong>OperationId:</strong>getOperaParameters</p>

### pay-days

Manage pay days

- **`opera-property-config-pp-cli pay-days delete`** - Use this API to delete Pay Days. <p><strong>OperationId:</strong>deletePayDays</p>
- **`opera-property-config-pp-cli pay-days get`** - Use this API to get Pay Days. <p><strong>OperationId:</strong>getPayDays</p>
- **`opera-property-config-pp-cli pay-days post`** - Use this API to create Pay Days. <p><strong>OperationId:</strong>postPayDays</p>
- **`opera-property-config-pp-cli pay-days put`** - Use this API to update Pay Days. <p><strong>OperationId:</strong>putPayDays</p>

### payment-methods

Manage payment methods

- **`opera-property-config-pp-cli payment-methods remove`** - Operation to remove payment methods. <p><strong>OperationId:</strong>removePaymentMethods</p>

### preference

Manage preference

- **`opera-property-config-pp-cli preference delete-hotel-and-global`** - Use this API to delete preferences, this API allows us to delete both the Global and Hotel level preferences. <p><strong>OperationId:</strong>deleteHotelAndGlobalPreferences</p>

### preference-groups

Manage preference groups

- **`opera-property-config-pp-cli preference-groups delete`** - This will allow you to delete an existing Preference Group. <p><strong>OperationId:</strong>deletePreferenceGroups</p>
- **`opera-property-config-pp-cli preference-groups get`** - The API can be used to retrieve preference groups that match the given criteria in the request. <p><strong>OperationId:</strong>getPreferenceGroups</p>
- **`opera-property-config-pp-cli preference-groups post`** - Use this API to create a new Preference group. <p><strong>OperationId:</strong>postPreferenceGroups</p>
- **`opera-property-config-pp-cli preference-groups put`** - This API can be used to modify the preference groups. Changes can be made concurrently to multiple groups. <p><strong>OperationId:</strong>putPreferenceGroups</p>

### preferences

Manage preferences

- **`opera-property-config-pp-cli preferences copy`** - Use this API to copy preferences. <p><strong>OperationId:</strong>copyPreferences</p>
- **`opera-property-config-pp-cli preferences delete-template`** - You can use this API to delete template preferences. <p><strong>OperationId:</strong>deleteTemplatePreferences</p>
- **`opera-property-config-pp-cli preferences get-template`** - You can use this API to get template Preferences. <p><strong>OperationId:</strong>getTemplatePreferences</p>
- **`opera-property-config-pp-cli preferences post-template`** - You can use this API to create template preferences. <p><strong>OperationId:</strong>postTemplatePreferences</p>
- **`opera-property-config-pp-cli preferences put-template`** - You can use this API to change template preferences. <p><strong>OperationId:</strong>putTemplatePreferences</p>

### prepaid-card

Manage prepaid card

- **`opera-property-config-pp-cli prepaid-card get`** - <p><strong>OperationId:</strong>getPrepaidCard</p>

### prepaid-card-balance

Manage prepaid card balance

- **`opera-property-config-pp-cli prepaid-card-balance get`** - <p><strong>OperationId:</strong>getPrepaidCardBalance</p>

### prepaid-cards

Manage prepaid cards

- **`opera-property-config-pp-cli prepaid-cards get`** - <p><strong>OperationId:</strong>getPrepaidCards</p>

### process-tier-management

Manage process tier management

- **`opera-property-config-pp-cli process-tier-management process_tier_management`** - Use this API to process Tier Management.<br><p><strong>OperationId:</strong>processTierManagement</p>

### profile-inactive-reasons

Manage profile inactive reasons

- **`opera-property-config-pp-cli profile-inactive-reasons delete`** - Use this API to delete Profile Inactive Reasons. <p><strong>OperationId:</strong>deleteProfileInactiveReasons</p>
- **`opera-property-config-pp-cli profile-inactive-reasons get`** - Use this API to get Profile Inactive Reasons. <p><strong>OperationId:</strong>getProfileInactiveReasons</p>
- **`opera-property-config-pp-cli profile-inactive-reasons post`** - Use this API to create Profile Inactive Reasons. <p><strong>OperationId:</strong>postProfileInactiveReasons</p>
- **`opera-property-config-pp-cli profile-inactive-reasons put`** - Use this API to update Profile Inactive Reasons. <p><strong>OperationId:</strong>putProfileInactiveReasons</p>

### profile-name-validations

Manage profile name validations

- **`opera-property-config-pp-cli profile-name-validations delete`** - You can use this API to delete Profile Name Validations. <p><strong>OperationId:</strong>deleteProfileNameValidations</p>
- **`opera-property-config-pp-cli profile-name-validations get`** - You can use this API to get Profile Name Validations. <p><strong>OperationId:</strong>getProfileNameValidations</p>
- **`opera-property-config-pp-cli profile-name-validations post`** - You can use this API to create Profile Name Validations. <p><strong>OperationId:</strong>postProfileNameValidations</p>
- **`opera-property-config-pp-cli profile-name-validations put`** - You can use this API to change Profile Name Validations. <p><strong>OperationId:</strong>putProfileNameValidations</p>

### profile-restriction-reasons

Manage profile restriction reasons

- **`opera-property-config-pp-cli profile-restriction-reasons delete`** - Use this API to delete Profile Restriction Reasons. <p><strong>OperationId:</strong>deleteProfileRestrictionReasons</p>
- **`opera-property-config-pp-cli profile-restriction-reasons get`** - Use this API to get Profile Restriction Reasons. <p><strong>OperationId:</strong>getProfileRestrictionReasons</p>
- **`opera-property-config-pp-cli profile-restriction-reasons post`** - Use this API to create Profile Restriction Reasons. <p><strong>OperationId:</strong>postProfileRestrictionReasons</p>
- **`opera-property-config-pp-cli profile-restriction-reasons put`** - Use this API to update Profile Restriction Reasons. <p><strong>OperationId:</strong>putProfileRestrictionReasons</p>

### profiles

Manage profiles

- **`opera-property-config-pp-cli profiles copy-suspended-match-rule`** - You can use this API to copy suspended profile match rule.<p><strong>OperationId:</strong>copySuspendedMatchRule</p>
- **`opera-property-config-pp-cli profiles delete-links`** - You can use this API to delete profile links.<br><p><strong><mark>This API is deprecated. Please use deleteProfileRelationships instead</mark></strong></p> <p><strong>OperationId:</strong>deleteProfileLinks</p>
- **`opera-property-config-pp-cli profiles delete-region`** - You can use this API to delete profile region.<br><p><strong>OperationId:</strong>deleteProfileRegion</p>.
- **`opera-property-config-pp-cli profiles delete-suspended-match-rules`** - You can use this API to delete suspended profile match rule.<br><p><strong>OperationId:</strong>deleteSuspendedMatchRules</p>
- **`opera-property-config-pp-cli profiles get-links`** - You can use this API to get profile links.<br><p><strong><mark>This API is deprecated. Please use getProfileRelationships instead</mark></strong></p> <p><strong>OperationId:</strong>getProfileLinks</p>
- **`opera-property-config-pp-cli profiles get-regions`** - You can use this API to get the profile regions.<br><p><strong>OperationId:</strong>getProfileRegions</p>
- **`opera-property-config-pp-cli profiles get-suspended-match-rules`** - You can use this API to get suspended profile match rules.<br><p><strong>OperationId:</strong>getSuspendedMatchRules</p>
- **`opera-property-config-pp-cli profiles post-links`** - You can use this API to create profile links.<br><p><strong><mark>This API is deprecated. Please use postProfileRelationships instead</mark></strong></p> <p><strong>OperationId:</strong>postProfileLinks</p>
- **`opera-property-config-pp-cli profiles post-region`** - You can use this API to create profile region.<p><strong>OperationId:</strong>postProfileRegion</p>
- **`opera-property-config-pp-cli profiles post-suspended-match-rules`** - You can use this API to create suspended profile match rules.<p><strong>OperationId:</strong>postSuspendedMatchRules</p>
- **`opera-property-config-pp-cli profiles put-links`** - You can use this API to change profile links.<br><p><strong><mark>This API is deprecated. Please use putProfileRelationships instead</mark></strong></p> <p><strong>OperationId:</strong>putProfileLinks</p>
- **`opera-property-config-pp-cli profiles put-region`** - You can use this API to update profile region.<br><p><strong>OperationId:</strong>putProfileRegion</p>
- **`opera-property-config-pp-cli profiles put-suspended-match-rules`** - You can use this API to update suspended match rules.<br><p><strong>OperationId:</strong>putSuspendedMatchRules</p>

### property-details-categories

Manage property details categories

- **`opera-property-config-pp-cli property-details-categories change-property-detail-categories`** - Use this API to update Property Detail Categories. <p><strong>OperationId:</strong>changePropertyDetailCategories</p>
- **`opera-property-config-pp-cli property-details-categories get-property-detail-categories`** - Use this API to get Property Detail Categories. <p><strong>OperationId:</strong>getPropertyDetailCategories</p>
- **`opera-property-config-pp-cli property-details-categories post-property-detail-categories`** - Use this API to create Property Detail Categories. <p><strong>OperationId:</strong>postPropertyDetailCategories</p>
- **`opera-property-config-pp-cli property-details-categories remove-property-detail-categories`** - Use this API to delete Property Detail Categories. <p><strong>OperationId:</strong>removePropertyDetailCategories</p>

### property-types

Manage property types

- **`opera-property-config-pp-cli property-types delete`** - Use this API to delete Property Types. <p><strong>OperationId:</strong>deletePropertyTypes</p>
- **`opera-property-config-pp-cli property-types get`** - Use this API to get Property Types. <p><strong>OperationId:</strong>getPropertyTypes</p>
- **`opera-property-config-pp-cli property-types post`** - Use this API to create Property Types. <p><strong>OperationId:</strong>postPropertyTypes</p>
- **`opera-property-config-pp-cli property-types put`** - Use this API to update Property Types. <p><strong>OperationId:</strong>putPropertyTypes</p>

### purpose-of-stays

Manage purpose of stays

- **`opera-property-config-pp-cli purpose-of-stays delete`** - Use this API to delete Purpose Of Stays. <p><strong>OperationId:</strong>deletePurposeOfStays</p>
- **`opera-property-config-pp-cli purpose-of-stays get`** - Use this API to get Purpose Of Stays. <p><strong>OperationId:</strong>getPurposeOfStays</p>
- **`opera-property-config-pp-cli purpose-of-stays post`** - Use this API to create Purpose Of Stays. <p><strong>OperationId:</strong>postPurposeOfStays</p>
- **`opera-property-config-pp-cli purpose-of-stays put`** - Use this API to update Purpose Of Stays. <p><strong>OperationId:</strong>putPurposeOfStays</p>

### region-code

Manage region code

- **`opera-property-config-pp-cli region-code change-regions-code`** - Use this API to update Regions Code. <p><strong>OperationId:</strong>changeRegionsCode</p>
- **`opera-property-config-pp-cli region-code get-regions-code`** - Use this API to get Regions Code. <p><strong>OperationId:</strong>getRegionsCode</p>
- **`opera-property-config-pp-cli region-code post-regions-code`** - Use this API to create Regions Code. <p><strong>OperationId:</strong>postRegionsCode</p>
- **`opera-property-config-pp-cli region-code remove-regions-code`** - Use this API to delete Regions Code. <p><strong>OperationId:</strong>removeRegionsCode</p>

### relationships

Manage relationships

- **`opera-property-config-pp-cli relationships delete-profile`** - You can use this API to delete profile relationships. <p><strong>OperationId:</strong>deleteProfileRelationships</p>
- **`opera-property-config-pp-cli relationships get-profile`** - You can use this API to get profile relationships. <p><strong>OperationId:</strong>getProfileRelationships</p>
- **`opera-property-config-pp-cli relationships post-profile`** - You can use this API to create profile relationships. <p><strong>OperationId:</strong>postProfileRelationships</p>
- **`opera-property-config-pp-cli relationships put-profile`** - You can use this API to change profile relationships. <p><strong>OperationId:</strong>putProfileRelationships</p>

### report-parameters

Manage report parameters

- **`opera-property-config-pp-cli report-parameters get`** - Use this API to return report parameters based on search criteria such as id, idContext, type. <p><strong>OperationId:</strong>getReportParameters</p>

### report-text-configuration

Manage report text configuration

- **`opera-property-config-pp-cli report-text-configuration copy`** - <p><strong>OperationId:</strong>copyReportTextConfiguration</p>

### reports

The Report Service provides information about available report modules which may be generated, along with their parameters.

- **`opera-property-config-pp-cli reports get`** - Use this API to return reports based on search criteria such as excludeGroup, includeInternalReports, includeRnAReports, includeUnpublished, includeWatermarkDetails, limit, multiPropertyOnly, protectedReportParam, scheduled, name, group, hotel, id, idContext, type. <p><strong>OperationId:</strong>getReports</p>

### reservation-methods

Manage reservation methods

- **`opera-property-config-pp-cli reservation-methods delete`** - Use this API to delete Reservation Methods. <p><strong>OperationId:</strong>deleteReservationMethods</p>
- **`opera-property-config-pp-cli reservation-methods get`** - Use this API to get Reservation Methods. <p><strong>OperationId:</strong>getReservationMethods</p>
- **`opera-property-config-pp-cli reservation-methods post`** - Use this API to create Reservation Methods. <p><strong>OperationId:</strong>postReservationMethods</p>
- **`opera-property-config-pp-cli reservation-methods put`** - Use this API to update Reservation Methods. <p><strong>OperationId:</strong>putReservationMethods</p>

### revenue-bucket-codes

Manage revenue bucket codes

- **`opera-property-config-pp-cli revenue-bucket-codes copy`** - Operation to copy Revenue Bucket Codes. <p><strong>OperationId:</strong>copyRevenueBucketCodes</p>
- **`opera-property-config-pp-cli revenue-bucket-codes delete`** - Operation to remove Revenue Bucket Codes. <p><strong>OperationId:</strong>deleteRevenueBucketCodes</p>
- **`opera-property-config-pp-cli revenue-bucket-codes get`** - Operation to fetch Revenue Bucket Codes. <p><strong>OperationId:</strong>getRevenueBucketCodes</p>
- **`opera-property-config-pp-cli revenue-bucket-codes post`** - Operation to create Revenue Bucket Codes. <p><strong>OperationId:</strong>postRevenueBucketCodes</p>
- **`opera-property-config-pp-cli revenue-bucket-codes put`** - Operation to change Revenue Bucket Codes. <p><strong>OperationId:</strong>putRevenueBucketCodes</p>

### revenue-bucket-types

Manage revenue bucket types

- **`opera-property-config-pp-cli revenue-bucket-types copy`** - Operation to copy Revenue Bucket Types. <p><strong>OperationId:</strong>copyRevenueBucketTypes</p>
- **`opera-property-config-pp-cli revenue-bucket-types delete`** - Operation to remove Revenue Bucket Types. <p><strong>OperationId:</strong>deleteRevenueBucketTypes</p>
- **`opera-property-config-pp-cli revenue-bucket-types get`** - Operation to fetch Revenue Bucket Types. <p><strong>OperationId:</strong>getRevenueBucketTypes</p>
- **`opera-property-config-pp-cli revenue-bucket-types post`** - Operation to create Revenue Bucket Types. <p><strong>OperationId:</strong>postRevenueBucketTypes</p>
- **`opera-property-config-pp-cli revenue-bucket-types put`** - Operation to change Revenue Bucket Types. <p><strong>OperationId:</strong>putRevenueBucketTypes</p>

### revenue-groups

Manage revenue groups

- **`opera-property-config-pp-cli revenue-groups delete`** - You can use this API to delete a catering revenue group code. <p><strong>OperationId:</strong>deleteRevenueGroups</p>
- **`opera-property-config-pp-cli revenue-groups get`** - You can use this API to retrieve all catering revenue group codes. <p><strong>OperationId:</strong>getRevenueGroups</p>
- **`opera-property-config-pp-cli revenue-groups post`** - You can use this API to create a new catering revenue group code. <p><strong>OperationId:</strong>postRevenueGroups</p>
- **`opera-property-config-pp-cli revenue-groups put`** - You can use this API to update a catering revenue group Code. <p><strong>OperationId:</strong>putRevenueGroups</p>

### revenue-type-mapping

Manage revenue type mapping

- **`opera-property-config-pp-cli revenue-type-mapping copy`** - <p><strong>OperationId:</strong>copyRevenueTypeMapping</p>
- **`opera-property-config-pp-cli revenue-type-mapping delete`** - <p><strong>OperationId:</strong>deleteRevenueTypeMapping</p>
- **`opera-property-config-pp-cli revenue-type-mapping get`** - <p><strong>OperationId:</strong>getRevenueTypeMapping</p>
- **`opera-property-config-pp-cli revenue-type-mapping post`** - Use this API to create revenue type mapping for a specific hotel. Revenue Type Mapping configuration is used when generating the proforma invoice and in Event Posting and enables the calculation of postings configured in the mapping and on the actual transaction code. <p><strong>OperationId:</strong>postRevenueTypeMapping</p>
- **`opera-property-config-pp-cli revenue-type-mapping put`** - <p><strong>OperationId:</strong>putRevenueTypeMapping</p>

### revenue-types

Manage revenue types

- **`opera-property-config-pp-cli revenue-types get`** - You can use this API to retrieve all Catering Revenue Type codes configured. <p><strong>OperationId:</strong>getRevenueTypes</p>
- **`opera-property-config-pp-cli revenue-types post`** - You can use this API to create a new Catering Revenue Type code. <p><strong>OperationId:</strong>postRevenueTypes</p>
- **`opera-property-config-pp-cli revenue-types put`** - You can use this API to update a Catering Revenue Type code. <p><strong>OperationId:</strong>putRevenueTypes</p>

### room-amenities

Manage room amenities

- **`opera-property-config-pp-cli room-amenities delete`** - Use this API to delete Room Amenities. <p><strong>OperationId:</strong>deleteRoomAmenities</p>
- **`opera-property-config-pp-cli room-amenities get`** - Use this API to get Room Amenities. <p><strong>OperationId:</strong>getRoomAmenities</p>
- **`opera-property-config-pp-cli room-amenities post`** - Use this API to create Room Amenities. <p><strong>OperationId:</strong>postRoomAmenities</p>
- **`opera-property-config-pp-cli room-amenities put`** - Use this API to update Room Amenities. <p><strong>OperationId:</strong>putRoomAmenities</p>

### room-class

Manage room class

- **`opera-property-config-pp-cli room-class post-templates`** - This API is used to create a new room class template. <p><strong>OperationId:</strong>postRoomClassTemplates</p>

### room-classes

Manage room classes

- **`opera-property-config-pp-cli room-classes delete-room-class-template`** - Use this API to delete an existing room class template. <p><strong>OperationId:</strong>deleteRoomClassTemplate</p>
- **`opera-property-config-pp-cli room-classes get-room-class-templates`** - This API gets the room class templates that match the criteria in the request message. <p><strong>OperationId:</strong>getRoomClassTemplates</p>
- **`opera-property-config-pp-cli room-classes put-room-class-template`** - This API is used to update an existing room class template. <p><strong>OperationId:</strong>putRoomClassTemplate</p>

### room-conditions

Manage room conditions

- **`opera-property-config-pp-cli room-conditions change-template`** - Use this API to update a room condition template. <p><strong>OperationId:</strong>changeRoomConditionTemplate</p>
- **`opera-property-config-pp-cli room-conditions get-templates`** - Use this API to get room condition templates. <p><strong>OperationId:</strong>getRoomConditionTemplates</p>
- **`opera-property-config-pp-cli room-conditions post-template`** - Use this API to create new room condition template. <p><strong>OperationId:</strong>postRoomConditionTemplate</p>
- **`opera-property-config-pp-cli room-conditions remove-template`** - Use this API to delete room condition template. <p><strong>OperationId:</strong>removeRoomConditionTemplate</p>

### room-features

Manage room features

- **`opera-property-config-pp-cli room-features change-template`** - Use this API to update template Room Features. <p><strong>OperationId:</strong>changeTemplateRoomFeatures</p>
- **`opera-property-config-pp-cli room-features get-template`** - Use this API to get template Room Features. <p><strong>OperationId:</strong>getTemplateRoomFeatures</p>
- **`opera-property-config-pp-cli room-features post-template`** - Use this API to create template Room Features. <p><strong>OperationId:</strong>postTemplateRoomFeatures</p>
- **`opera-property-config-pp-cli room-features remove-template`** - Use this API to delete template Room Features. <p><strong>OperationId:</strong>removeTemplateRoomFeatures</p>

### room-hierarchies

Manage room hierarchies

- **`opera-property-config-pp-cli room-hierarchies change`** - Use this API to update Room Hierarchies. <p><strong>OperationId:</strong>changeRoomHierarchies</p>
- **`opera-property-config-pp-cli room-hierarchies copy`** - You can use this API to copy Room Hierarchies. <p><strong>OperationId:</strong>copyRoomHierarchies</p>
- **`opera-property-config-pp-cli room-hierarchies generate-room-hierarchy`** - Generate the room hierarchies. <p><strong>OperationId:</strong>generateRoomHierarchy</p>
- **`opera-property-config-pp-cli room-hierarchies get`** - Use this API to get Room Hierarchies. <p><strong>OperationId:</strong>getRoomHierarchies</p>
- **`opera-property-config-pp-cli room-hierarchies post`** - Use this API to create Room Hierarchies. <p><strong>OperationId:</strong>postRoomHierarchies</p>
- **`opera-property-config-pp-cli room-hierarchies remove`** - Use this API to delete Room Hierarchies. <p><strong>OperationId:</strong>removeRoomHierarchies</p>

### room-maintenance-reasons

Manage room maintenance reasons

- **`opera-property-config-pp-cli room-maintenance-reasons change-template`** - Use this API to update Template Room Maintenance Reasons. <p><strong>OperationId:</strong>changeTemplateRoomMaintenanceReasons</p>
- **`opera-property-config-pp-cli room-maintenance-reasons get-template`** - Use this API to get Template Room Maintenance Reasons. <p><strong>OperationId:</strong>getTemplateRoomMaintenanceReasons</p>
- **`opera-property-config-pp-cli room-maintenance-reasons post-template`** - Use this API to create Template Room Maintenance Reasons. <p><strong>OperationId:</strong>postTemplateRoomMaintenanceReasons</p>
- **`opera-property-config-pp-cli room-maintenance-reasons remove-template`** - Use this API to delete Template Room Maintenance Reasons. <p><strong>OperationId:</strong>removeTemplateRoomMaintenanceReasons</p>

### room-move-reasons

Manage room move reasons

- **`opera-property-config-pp-cli room-move-reasons change`** - Use this API to update Room Move Reasons. <p><strong>OperationId:</strong>changeRoomMoveReasons</p>
- **`opera-property-config-pp-cli room-move-reasons get`** - Use this API to get Room Move Reasons. <p><strong>OperationId:</strong>getRoomMoveReasons</p>
- **`opera-property-config-pp-cli room-move-reasons post`** - Use this API to create Room Move Reasons. <p><strong>OperationId:</strong>postRoomMoveReasons</p>
- **`opera-property-config-pp-cli room-move-reasons remove`** - Use this API to delete Room Move Reasons. <p><strong>OperationId:</strong>removeRoomMoveReasons</p>

### room-owners

Manage room owners

- **`opera-property-config-pp-cli room-owners delete`** - Use this API to delete Room Ownership Record. <p><strong>OperationId:</strong>deleteRoomOwner</p>
- **`opera-property-config-pp-cli room-owners post`** - Use this API to create Create Room Ownership Record. <p><strong>OperationId:</strong>postRoomOwner</p>
- **`opera-property-config-pp-cli room-owners put`** - Use this API to update Multiple Room Ownership Records across properties. <p><strong>OperationId:</strong>putRoomOwner</p>

### room-potentials

Manage room potentials

- **`opera-property-config-pp-cli room-potentials delete`** - Use this API to delete Room Potentials. <p><strong>OperationId:</strong>deleteRoomPotentials</p>
- **`opera-property-config-pp-cli room-potentials get`** - Use this API to get Room Potentials. <p><strong>OperationId:</strong>getRoomPotentials</p>
- **`opera-property-config-pp-cli room-potentials post`** - Use this API to create Room Potentials. <p><strong>OperationId:</strong>postRoomPotentials</p>
- **`opera-property-config-pp-cli room-potentials put`** - Use this API to update Room Potentials. <p><strong>OperationId:</strong>putRoomPotentials</p>

### room-preference-priorities

Manage room preference priorities

- **`opera-property-config-pp-cli room-preference-priorities delete`** - Use this API to delete Room Preference Priorities. <p><strong>OperationId:</strong>deleteRoomPreferencePriorities</p>
- **`opera-property-config-pp-cli room-preference-priorities get`** - Use this API to get Room Preference Priorities. <p><strong>OperationId:</strong>getRoomPreferencePriorities</p>
- **`opera-property-config-pp-cli room-preference-priorities post`** - Use this API to create Room Preference Priorities. <p><strong>OperationId:</strong>postRoomPreferencePriorities</p>
- **`opera-property-config-pp-cli room-preference-priorities put`** - Use this API to update Room Preference Priorities. <p><strong>OperationId:</strong>putRoomPreferencePriorities</p>

### room-schedules

Manage room schedules

- **`opera-property-config-pp-cli room-schedules change-template-housekeeping`** - Use this API to update housekeeping room schedule configured at template level for a given unique sequence ID of the scheduled task and this operation is supported when either the Task Sheets or the Advance Task Sheets OPERA Control is active.<p><strong>OperationId:</strong>changeTemplateHousekeepingRoomSchedule</p>
- **`opera-property-config-pp-cli room-schedules delete-template-housekeeping`** - Use this API to delete the housekeeping room schedules configured at template level for a given unique sequence ID of the scheduled template task. <p><strong>OperationId:</strong> deleteTemplateHousekeepingRoomSchedule </p>
- **`opera-property-config-pp-cli room-schedules get-template-housekeeping`** - Use this API to fetch housekeeping room schedule configured at template level for the given search criteria such Room Type, Housekeeping Room Schedule Codes.<p><strong>OperationId:</strong>getTemplateHousekeepingRoomSchedules</p>
- **`opera-property-config-pp-cli room-schedules post-template-housekeeping`** - Use this API to create/configure housekeeping room schedule at template level for a given data like task code,room type,priority,sequence etc., and this operation is supported when either the Task Sheets or the Advance Task Sheets OPERA Control is active.<p><strong>OperationId:</strong>postTemplateHousekeepingRoomSchedule</p>

### room-type-based-charge-ranges

Manage room type based charge ranges

- **`opera-property-config-pp-cli room-type-based-charge-ranges delete-room-typebasedchargeranges`** - Operation to remove Room Type Based Charge Ranges. <p><strong>OperationId:</strong>deleteRoomTypebasedchargeranges</p>
- **`opera-property-config-pp-cli room-type-based-charge-ranges get`** - Use this API to return Room Type Based Charge Ranges for a hotels based on search criteria such as hotelId, transactionCode, generateTrxCode, RoomTypeGroup.<p><strong>OperationId:</strong>getRoomTypeBasedChargeRanges</p>
- **`opera-property-config-pp-cli room-type-based-charge-ranges post`** - Operation to create Room Type Based Charge Ranges. <p><strong>OperationId:</strong>postRoomTypeBasedChargeRanges</p>
- **`opera-property-config-pp-cli room-type-based-charge-ranges put`** - Operation to change Room Type Based Charge Ranges. <p><strong>OperationId:</strong>putRoomTypeBasedChargeRanges</p>

### room-types

Manage room types

- **`opera-property-config-pp-cli room-types delete-templates`** - Use this API to delete new Room Type templates. <p><strong>OperationId:</strong>deleteRoomTypeTemplates</p>
- **`opera-property-config-pp-cli room-types get-templates`** - This API accepts the room type template request search criteria and gets the Room Type templates. <p><strong>OperationId:</strong>getRoomTypeTemplates</p>
- **`opera-property-config-pp-cli room-types post-templates`** - This API is used to Use this API to create new Room Type templates. <p><strong>OperationId:</strong>postRoomTypeTemplates</p>
- **`opera-property-config-pp-cli room-types put-templates`** - This API is used to update a Room Type template. Use this API to updates can be made concurrently to multiple templates by passing Collection of Room Type templates with the new values. <p><strong>OperationId:</strong>putRoomTypeTemplates</p>

### rooms-summary

Manage rooms summary

- **`opera-property-config-pp-cli rooms-summary get`** - This API returns a list of summary information on hotel rooms  based on search criteria such as hotelId, roomClassCodes, roomTypeCodes, roomCodes, wildCard, etc.. <p><strong>OperationId:</strong>getRoomsSummary</p> <p>The maximum allowable limit for this API is <strong>1000</strong>.</p>

### routing-instructions

Manage routing instructions

- **`opera-property-config-pp-cli routing-instructions copy`** - Operation to copy routing instructions. <p><strong>OperationId:</strong>copyRoutingInstructions</p>
- **`opera-property-config-pp-cli routing-instructions delete`** - Operation to remove routing instructions. <p><strong>OperationId:</strong>deleteRoutingInstructions</p>
- **`opera-property-config-pp-cli routing-instructions get`** - Use this API to return routing instructions based on search criteria such as hotelId, trxCodeArrangementCode, wildCard. Routing instructions are used to route specific charges to different destinations. <p><strong>OperationId:</strong>getRoutingInstructions</p> <p>The maximum allowable limit for this API is <strong>20</strong>.</p>
- **`opera-property-config-pp-cli routing-instructions post`** - Operation to create routing instructions. <p><strong>OperationId:</strong>postRoutingInstructions</p>
- **`opera-property-config-pp-cli routing-instructions put`** - Operation to change routing instructions. <p><strong>OperationId:</strong>putRoutingInstructions</p>

### sales-managers

Manage sales managers

- **`opera-property-config-pp-cli sales-managers get-multiple-hotel-ids`** - You can use this API to retrieve multiple Sales Managers, you can narrow the results using different search criteria. <p><strong>OperationId:</strong>getSalesManagersMultipleHotelIds</p> <p>The maximum allowable limit for this API is <strong>20</strong>.</p>

### scripts

Manage scripts

- **`opera-property-config-pp-cli scripts change`** - Use this API to update Scripts. <p><strong>OperationId:</strong>changeScripts</p>
- **`opera-property-config-pp-cli scripts get`** - Use this API to get Scripts. <p><strong>OperationId:</strong>getScripts</p>
- **`opera-property-config-pp-cli scripts post`** - Use this API to create Scripts. <p><strong>OperationId:</strong>postScripts</p>
- **`opera-property-config-pp-cli scripts remove`** - Use this API to update Scripts. <p><strong>OperationId:</strong>removeScripts</p>

### secure-application-settings

Manage secure application settings

- **`opera-property-config-pp-cli secure-application-settings put`** - Operation to update one or more secure application settings. <p><strong>OperationId:</strong>putSecureApplicationSettings</p>

### service-request-codes

Manage service request codes

- **`opera-property-config-pp-cli service-request-codes get`** - Use this API to get service request codes. <p><strong>OperationId:</strong>getServiceRequestCode</p>
- **`opera-property-config-pp-cli service-request-codes get-priority`** - Use this API to get Service Request Code Priorities. <p><strong>OperationId:</strong>getServiceRequestCodePriority</p>

### services

Manage services

- **`opera-property-config-pp-cli services ping-activity-management`** - <p><strong>OperationId:</strong>pingActivityManagementServices</p>

### settings

Manage settings

- **`opera-property-config-pp-cli settings get-opera`** - Use this API to return OPERA controls based on search criteria such as hotelId, cROCode, parameterNameWildCard. OPERA Controls determine the functionality, behavior and defaults for OPERA Cloud. The functions, parameters and settings available are determined by the Cloud Service subscriptions.</p>

### smoking-types

Manage smoking types

- **`opera-property-config-pp-cli smoking-types delete`** - Use this API to delete Smoking Types. <p><strong>OperationId:</strong>deleteSmokingTypes</p>
- **`opera-property-config-pp-cli smoking-types get`** - Use this API to get Smoking Types. <p><strong>OperationId:</strong>getSmokingTypes</p>
- **`opera-property-config-pp-cli smoking-types post`** - Use this API to create Smoking Types. <p><strong>OperationId:</strong>postSmokingTypes</p>
- **`opera-property-config-pp-cli smoking-types put`** - Use this API to update Smoking Types. <p><strong>OperationId:</strong>putSmokingTypes</p>

### sources

Manage sources

- **`opera-property-config-pp-cli sources delete`** - Use this API to delete Sources. <p><strong>OperationId:</strong>deleteSources</p>
- **`opera-property-config-pp-cli sources get`** - Use this API to get Sources. <p><strong>OperationId:</strong>getSources</p>
- **`opera-property-config-pp-cli sources post`** - Use this API to create Sources. <p><strong>OperationId:</strong>postSources</p>
- **`opera-property-config-pp-cli sources put`** - Use this API to update Sources. <p><strong>OperationId:</strong>putSources</p>

### states

Manage states

- **`opera-property-config-pp-cli states change`** - Use this API to update States. <p><strong>OperationId:</strong>changeStates</p>
- **`opera-property-config-pp-cli states get`** - Use this API to get States. <p><strong>OperationId:</strong>getStates</p>
- **`opera-property-config-pp-cli states post`** - Use this API to create States. <p><strong>OperationId:</strong>postStates</p>
- **`opera-property-config-pp-cli states remove`** - Use this API to delete States. <p><strong>OperationId:</strong>removeStates</p>

### stop-processing-reasons

Manage stop processing reasons

- **`opera-property-config-pp-cli stop-processing-reasons delete`** - <p><strong>OperationId:</strong>deleteStopProcessingReasons</p>
- **`opera-property-config-pp-cli stop-processing-reasons get`** - <p><strong>OperationId:</strong>getStopProcessingReasons</p>
- **`opera-property-config-pp-cli stop-processing-reasons post`** - <p><strong>OperationId:</strong>postStopProcessingReasons</p>
- **`opera-property-config-pp-cli stop-processing-reasons put`** - <p><strong>OperationId:</strong>putStopProcessingReasons</p>

### tax-brackets

Manage tax brackets

- **`opera-property-config-pp-cli tax-brackets copy`** - Operation to copy Tax Brackets. This function only be available when the parameter "Tax Bracket Calculation" is on. <p><strong>OperationId:</strong>copyTaxBrackets</p>
- **`opera-property-config-pp-cli tax-brackets delete`** - Operation to remove Tax Brackets. This function only be available when the parameter "Tax Bracket Calculation" is on. <p><strong>OperationId:</strong>deleteTaxBrackets</p>
- **`opera-property-config-pp-cli tax-brackets get`** - Operation to fetch Tax Brackets. This function only be available when the parameter "Tax Bracket Calculation" is on. <p><strong>OperationId:</strong>getTaxBrackets</p>
- **`opera-property-config-pp-cli tax-brackets post`** - Operation to Create Tax Brackets. This function only be available when the parameter "Tax Bracket Calculation" is on. <p><strong>OperationId:</strong>postTaxBrackets</p>
- **`opera-property-config-pp-cli tax-brackets put`** - Operation to change Tax Brackets. This function only be available when the parameter "Tax Bracket Calculation" is on. <p><strong>OperationId:</strong>putTaxBrackets</p>

### tax-categories

Manage tax categories

- **`opera-property-config-pp-cli tax-categories delete-tax-category-codes`** - Use this API to delete Tax Category Codes. <p><strong>OperationId:</strong>deleteTaxCategoryCodes</p>
- **`opera-property-config-pp-cli tax-categories get-fetch-tax-category-codes`** - Use this API to get Tax Category Codes. <p><strong>OperationId:</strong>getFetchTaxCategoryCodes</p>
- **`opera-property-config-pp-cli tax-categories post-tax-category-codes`** - Use this API to create Tax Category Codes. <p><strong>OperationId:</strong>postTaxCategoryCodes</p>
- **`opera-property-config-pp-cli tax-categories put-tax-category-codes`** - Use this API to update Tax Category Codes. <p><strong>OperationId:</strong>putTaxCategoryCodes</p>

### tax-offices

Manage tax offices

- **`opera-property-config-pp-cli tax-offices change`** - Use this API to update Tax Offices. <p><strong>OperationId:</strong>changeTaxOffices</p>
- **`opera-property-config-pp-cli tax-offices get`** - Use this API to get Tax Offices. <p><strong>OperationId:</strong>getTaxOffices</p>
- **`opera-property-config-pp-cli tax-offices post`** - Use this API to create Tax Offices. <p><strong>OperationId:</strong>postTaxOffices</p>
- **`opera-property-config-pp-cli tax-offices remove`** - Use this API to delete Tax Offices. <p><strong>OperationId:</strong>removeTaxOffices</p>

### telephone-book-entries

Manage telephone book entries

- **`opera-property-config-pp-cli telephone-book-entries remove-without-hotel-id`** - Use this API to delete Telephone Book Entries. <p><strong>OperationId:</strong>removeTelephoneBookEntriesWithoutHotelId</p>

### template

Manage template

- **`opera-property-config-pp-cli template delete-custom-number`** - You can use this API to remove template custom number configuration. <p><strong>OperationId:</strong>deleteTemplateCustomNumber</p>
- **`opera-property-config-pp-cli template get-custom-numbers`** - You can use this API to fetch template custom number configuration. <p><strong>OperationId:</strong>getTemplateCustomNumbers</p>
- **`opera-property-config-pp-cli template post-custom-number`** - You can use this API to create a new template custom number configuration. <p><strong>OperationId:</strong>postTemplateCustomNumber</p>
- **`opera-property-config-pp-cli template put-custom-number`** - You can use this API to change template custom number configuration. <p><strong>OperationId:</strong>putTemplateCustomNumber</p>

### template-codes

Manage template codes

- **`opera-property-config-pp-cli template-codes change`** - Use this API to update Template Codes. <p><strong>OperationId:</strong>changeTemplateCodes</p>
- **`opera-property-config-pp-cli template-codes copy`** - This API is used to Copy a Template Rate Category in order to create a new Template Rate Category. <p><strong>OperationId:</strong>copyTemplateCodes</p>
- **`opera-property-config-pp-cli template-codes get`** - Use this API to get Template Codes. <p><strong>OperationId:</strong>getTemplateCodes</p>
- **`opera-property-config-pp-cli template-codes post`** - Use this API to create Template Codes. <p><strong>OperationId:</strong>postTemplateCodes</p>
- **`opera-property-config-pp-cli template-codes remove`** - Use this API to delete Template Codes. <p><strong>OperationId:</strong>removeTemplateCodes</p>

### template-floors

Manage template floors

- **`opera-property-config-pp-cli template-floors change`** - Use this API to update template floors. <p><strong>OperationId:</strong>changeTemplateFloors</p>
- **`opera-property-config-pp-cli template-floors get`** - Use this API to get template floors. <p><strong>OperationId:</strong>getTemplateFloors</p>
- **`opera-property-config-pp-cli template-floors post`** - Use this API to create template floors. <p><strong>OperationId:</strong>postTemplateFloors</p>
- **`opera-property-config-pp-cli template-floors remove`** - Use this API to delete template floors. <p><strong>OperationId:</strong>removeTemplateFloors</p>

### template-housekeeping-tasks

Manage template housekeeping tasks

- **`opera-property-config-pp-cli template-housekeeping-tasks delete`** - Use this API to delete a template Housekeeping Task. <p><strong>OperationId:</strong>deleteTemplateHousekeepingTask</p>
- **`opera-property-config-pp-cli template-housekeeping-tasks get`** - Use this API to get template Housekeeping Tasks.<p><strong>OperationId:</strong>getTemplateHousekeepingTasks</p>
- **`opera-property-config-pp-cli template-housekeeping-tasks post`** - Use this API to create template Housekeeping Tasks. <p><strong>OperationId:</strong>postTemplateHousekeepingTasks</p>
- **`opera-property-config-pp-cli template-housekeeping-tasks put`** - Use this API to update a template Housekeeping Task. <p><strong>OperationId:</strong>putTemplateHousekeepingTask</p>

### template-transaction-codes

Manage template transaction codes

- **`opera-property-config-pp-cli template-transaction-codes delete`** - Operation to remove template transaction codes. <p><strong>OperationId:</strong>deleteTemplateTransactionCodes</p>
- **`opera-property-config-pp-cli template-transaction-codes get`** - Use this API to return template transaction codes summaries based on search criteria such as transactionGroupCodes, transactionSubgroupsCodes, transactionCodes, wildCard, etc.. <p><strong>OperationId:</strong>getTemplateTransactionCodes</p>
- **`opera-property-config-pp-cli template-transaction-codes post`** - Operation to create template transaction codes. <p><strong>OperationId:</strong>postTemplateTransactionCodes</p>
- **`opera-property-config-pp-cli template-transaction-codes put`** - Operation to change template transaction codes. <p><strong>OperationId:</strong>putTemplateTransactionCodes</p>

### template-transaction-groups

Manage template transaction groups

- **`opera-property-config-pp-cli template-transaction-groups delete`** - Operation to remove existing template transaction group. <p><strong>OperationId:</strong>deleteTemplateTransactionGroups</p>
- **`opera-property-config-pp-cli template-transaction-groups get`** - Operation to fetch template transaction group. <p><strong>OperationId:</strong>getTemplateTransactionGroups</p>
- **`opera-property-config-pp-cli template-transaction-groups post`** - Operation to create new template transaction group. <p><strong>OperationId:</strong>postTemplateTransactionGroups</p>
- **`opera-property-config-pp-cli template-transaction-groups put`** - Operation to change existing template transaction group. <p><strong>OperationId:</strong>putTemplateTransactionGroups</p>

### template-transaction-sub-groups

Manage template transaction sub groups

- **`opera-property-config-pp-cli template-transaction-sub-groups delete-template-transaction-subgroups`** - Operation to remove template transaction subgroups <p><strong>OperationId:</strong>deleteTemplateTransactionSubgroups</p>
- **`opera-property-config-pp-cli template-transaction-sub-groups get-template-transaction-subgroups`** - Operation to fetch template transaction subgroups <p><strong>OperationId:</strong>getTemplateTransactionSubgroups</p>
- **`opera-property-config-pp-cli template-transaction-sub-groups post-template-transaction-subgroups`** - Operation to create template transaction subgroups <p><strong>OperationId:</strong>postTemplateTransactionSubgroups</p>
- **`opera-property-config-pp-cli template-transaction-sub-groups put-template-transaction-subgroups`** - Operation to change template transaction subgroups <p><strong>OperationId:</strong>putTemplateTransactionSubgroups</p>

### templates

Manage templates

- **`opera-property-config-pp-cli templates change-source-code`** - Use this API to Modify a Template Source Code. Only one Template Source Code can be modified at a time. <p><strong>OperationId:</strong>changeTemplateSourceCode</p>
- **`opera-property-config-pp-cli templates change-source-group`** - Use this API to Modify a Template Source Group. Only one Template Source Group can be modified at a time. <p><strong>OperationId:</strong>changeTemplateSourceGroup</p>
- **`opera-property-config-pp-cli templates delete-locator-codes`** - Delete the selected Locator Code <p><strong>OperationId:</strong>deleteLocatorCodesTemplate</p>
- **`opera-property-config-pp-cli templates get-locator-codes`** - Get existing template Locator Codes <p><strong>OperationId:</strong>getLocatorCodesTemplate</p>
- **`opera-property-config-pp-cli templates get-source-codes`** - Use this API to get template Source Codes. <p><strong>OperationId:</strong>getTemplateSourceCodes</p>
- **`opera-property-config-pp-cli templates get-source-groups`** - This API allows you to search for Template Source Groups based on the search criteria in the request. <p><strong>OperationId:</strong>getTemplateSourceGroups</p>
- **`opera-property-config-pp-cli templates post-locator-codes`** - Create a new Locator Code at template level. <p><strong>OperationId:</strong>postLocatorCodesTemplate</p>
- **`opera-property-config-pp-cli templates post-source-code`** - Use this API to create a new Template Source Code. Only one template Source Code can be created at a time. <p><strong>OperationId:</strong>postTemplateSourceCode</p>
- **`opera-property-config-pp-cli templates post-source-group`** - Use this API to create a new Template Source Group. Only one template Source Group can be created at a time. <p><strong>OperationId:</strong>postTemplateSourceGroup</p>
- **`opera-property-config-pp-cli templates put-locator-codes`** - Change an existing Locator Code <p><strong>OperationId:</strong>putLocatorCodesTemplate</p>
- **`opera-property-config-pp-cli templates remove-source-code`** - Use this API to remove a Template Source Code. <p><strong>OperationId:</strong>removeTemplateSourceCode</p>
- **`opera-property-config-pp-cli templates remove-source-group`** - Use this API to remove a Template Source Group. <p><strong>OperationId:</strong>removeTemplateSourceGroup</p>

### territories

Manage territories

- **`opera-property-config-pp-cli territories delete`** - Use this API to delete Territories. <p><strong>OperationId:</strong>deleteTerritories</p>
- **`opera-property-config-pp-cli territories get`** - Use this API to get Territories. <p><strong>OperationId:</strong>getTerritories</p>
- **`opera-property-config-pp-cli territories post`** - Use this API to create Territories. <p><strong>OperationId:</strong>postTerritories</p>
- **`opera-property-config-pp-cli territories put`** - Use this API to update Territories. <p><strong>OperationId:</strong>putTerritories</p>

### tier-management-batch-processes

Manage tier management batch processes

- **`opera-property-config-pp-cli tier-management-batch-processes get`** - You can use this API to get Tier Management Batch Processes.<br><p><strong>OperationId:</strong>getTierManagementBatchProcesses</p>

### tier-management-batch-records

Manage tier management batch records

- **`opera-property-config-pp-cli tier-management-batch-records delete`** - You can use this API to delete Tier Management Batch Record.<br><p><strong>OperationId:</strong>deleteTierManagementBatchRecords</p>
- **`opera-property-config-pp-cli tier-management-batch-records get`** - You can use this API to get Tier Management Batch Records.<br><p><strong>OperationId:</strong>getTierManagementBatchRecords</p>

### tier-management-changes

Manage tier management changes

- **`opera-property-config-pp-cli tier-management-changes apply`** - Apply Tier Management changes calculated by batch process.<br><p><strong>OperationId:</strong>applyTierManagementChanges</p>
- **`opera-property-config-pp-cli tier-management-changes delete`** - Delete Tier Management changes calculated by batch process.<br><p><strong>OperationId:</strong>deleteTierManagementChanges</p>

### titles

Manage titles

- **`opera-property-config-pp-cli titles delete`** - Use this API to delete Titles. <p><strong>OperationId:</strong>deleteTitles</p>
- **`opera-property-config-pp-cli titles get`** - Use this API to get Titles. <p><strong>OperationId:</strong>getTitles</p>
- **`opera-property-config-pp-cli titles post`** - Use this API to create Titles. <p><strong>OperationId:</strong>postTitles</p>
- **`opera-property-config-pp-cli titles put`** - Use this API to update Titles. <p><strong>OperationId:</strong>putTitles</p>

### trace-texts

Manage trace texts

- **`opera-property-config-pp-cli trace-texts delete`** - Delete an existing Trace Text for a property. <p><strong>OperationId:</strong>deleteTraceTexts</p>
- **`opera-property-config-pp-cli trace-texts get`** - Fetch all configured Trace Texts for a property. <p><strong>OperationId:</strong>getTraceTexts</p>
- **`opera-property-config-pp-cli trace-texts post`** - When you create traces for reservation, blocks, or AR accounts, you must first set up the standard messages that are available. When you create a trace, these texts can be selected and used as-is, or they can be modified as necessary. When you create a trace text, it must be associated with a department, like Reservations. <p><strong>OperationId:</strong>postTraceTexts</p>
- **`opera-property-config-pp-cli trace-texts put`** - Update an existing Trace Text for a property. <p><strong>OperationId:</strong>putTraceTexts</p>

### transaction-arrangement-codes

Manage transaction arrangement codes

- **`opera-property-config-pp-cli transaction-arrangement-codes get`** - <p><strong>OperationId:</strong>getTransactionArrangementCodes</p>

### transaction-code-access-roles

Manage transaction code access roles

- **`opera-property-config-pp-cli transaction-code-access-roles set`** - Operation to Set Transaction Code Access Roles. <p><strong>OperationId:</strong>setTransactionCodeAccessRoles</p>

### transaction-code-ownership

Manage transaction code ownership

- **`opera-property-config-pp-cli transaction-code-ownership put`** - Operation to change ownership of transaction code. <p><strong>OperationId:</strong>putTransactionCodeOwnership</p>

### transaction-codes

Manage transaction codes

- **`opera-property-config-pp-cli transaction-codes copy`** - Operation to copy transaction codes. <p><strong>OperationId:</strong>copyTransactionCodes</p>
- **`opera-property-config-pp-cli transaction-codes get`** - Use this API to return transaction codes based on search criteria such as hotelIds, transactionGroupCodes, transactionSubgroupsCodes, transactionCodes, description, etc.. <p><strong>OperationId:</strong>getTransactionCodes</p>
- **`opera-property-config-pp-cli transaction-codes post`** - Use this API to create transaction codes for a specific hotel. <p><strong>OperationId:</strong>postTransactionCodes</p>
- **`opera-property-config-pp-cli transaction-codes put`** - Operation to change transaction codes. <p><strong>OperationId:</strong>putTransactionCodes</p>

### transaction-discounts

Manage transaction discounts

- **`opera-property-config-pp-cli transaction-discounts copy`** - Operation to copy Transaction Discounts. <p><strong>OperationId:</strong>copyTransactionDiscounts</p>
- **`opera-property-config-pp-cli transaction-discounts get`** - Operation to fetch Transaction Discounts. <p><strong>OperationId:</strong>getTransactionDiscounts</p>
- **`opera-property-config-pp-cli transaction-discounts post`** - Use this API to create transaction discounts for a specific hotel. <p><strong>OperationId:</strong>postTransactionDiscounts</p>

### transaction-diversion-rules

Manage transaction diversion rules

- **`opera-property-config-pp-cli transaction-diversion-rules get`** - Operation to fetch Transaction Diversion Rules. <p><strong>OperationId:</strong>getTransactionDiversionRules</p>
- **`opera-property-config-pp-cli transaction-diversion-rules post`** - Operation to create Transaction Diversion Rules. <p><strong>OperationId:</strong>postTransactionDiversionRules</p>
- **`opera-property-config-pp-cli transaction-diversion-rules put`** - Operation to change Transaction Diversion Rules. <p><strong>OperationId:</strong>putTransactionDiversionRules</p>
- **`opera-property-config-pp-cli transaction-diversion-rules remove`** - Operation to remove Transaction Diversion Rules. <p><strong>OperationId:</strong>removeTransactionDiversionRules</p>

### transaction-generates

Manage transaction generates

- **`opera-property-config-pp-cli transaction-generates remove`** - Operation to remove transaction generates. <p><strong>OperationId:</strong>removeTransactionGenerates</p>

### transaction-groups

Manage transaction groups

- **`opera-property-config-pp-cli transaction-groups copy`** - Operation to copy transaction groups. <p><strong>OperationId:</strong>copyTransactionGroups</p>
- **`opera-property-config-pp-cli transaction-groups delete`** - Operation to remove transaction groups. <p><strong>OperationId:</strong>deleteTransactionGroups</p>
- **`opera-property-config-pp-cli transaction-groups get`** - Operation to fetch transaction groups. <p><strong>OperationId:</strong>getTransactionGroups</p>
- **`opera-property-config-pp-cli transaction-groups post`** - Operation to create transaction groups. <p><strong>OperationId:</strong>postTransactionGroups</p>
- **`opera-property-config-pp-cli transaction-groups put`** - Operation to change transaction groups. <p><strong>OperationId:</strong>putTransactionGroups</p>

### transaction-sub-groups

Manage transaction sub groups

- **`opera-property-config-pp-cli transaction-sub-groups copy-transaction-subgroups`** - Operation to copy transaction subgroups <p><strong>OperationId:</strong>copyTransactionSubgroups</p>
- **`opera-property-config-pp-cli transaction-sub-groups delete-transaction-subgroups`** - Operation to remove transaction sub groups. <p><strong>OperationId:</strong>deleteTransactionSubgroups</p>
- **`opera-property-config-pp-cli transaction-sub-groups get-transaction-subgroups`** - Operation to fetch transaction sub groups. <p><strong>OperationId:</strong>getTransactionSubgroups</p>
- **`opera-property-config-pp-cli transaction-sub-groups post-transaction-subgroups`** - Operation to create transaction sub groups. <p><strong>OperationId:</strong>postTransactionSubgroups</p>
- **`opera-property-config-pp-cli transaction-sub-groups put-transaction-subgroups`** - Operation to change transaction sub groups. <p><strong>OperationId:</strong>putTransactionSubgroups</p>

### transportations

Manage transportations

- **`opera-property-config-pp-cli transportations change-templates`** - Use this API to update transportation templates. <p><strong>OperationId:</strong>changeTransportationTemplates</p>
- **`opera-property-config-pp-cli transportations get-templates`** - Use this API to get transportation templates. <p><strong>OperationId:</strong>getTransportationTemplates</p>
- **`opera-property-config-pp-cli transportations post-templates`** - Use this API to create transportation templates. <p><strong>OperationId:</strong>postTransportationTemplates</p>
- **`opera-property-config-pp-cli transportations remove-templates`** - Use this API to delete transportation templates. <p><strong>OperationId:</strong>removeTransportationTemplates</p>

### turnaway-codes

Manage turnaway codes

- **`opera-property-config-pp-cli turnaway-codes delete-template-turn-away-codes`** - Delete an existing Turnaway Code Template. <p><strong>OperationId:</strong>deleteTemplateTurnAwayCodes</p>
- **`opera-property-config-pp-cli turnaway-codes get-template-turn-away-codes`** - Retrieve all existing Turnaway Code Templates. <p><strong>OperationId:</strong>getTemplateTurnAwayCodes</p>
- **`opera-property-config-pp-cli turnaway-codes post-template-turn-away-codes`** - Create a new Turnaway Code Template. <p><strong>OperationId:</strong>postTemplateTurnAwayCodes</p>
- **`opera-property-config-pp-cli turnaway-codes put-template-turn-away-codes`** - Update an existing Turnaway Code Template. <p><strong>OperationId:</strong>putTemplateTurnAwayCodes</p>

### udf-mappings

Manage udf mappings

- **`opera-property-config-pp-cli udf-mappings get`** - Operation to send a response to the Look-up of UDFs. <p><strong>OperationId:</strong>getUDFMappings</p>
- **`opera-property-config-pp-cli udf-mappings put`** - Operation to send a response to the Change in UDF. <p><strong>OperationId:</strong>putUDFMapping</p>

### upsert

Manage upsert

- **`opera-property-config-pp-cli upsert change-city-postal-codes`** - Use this API to create/update City Postal Codes. <p><strong>OperationId:</strong>changeUpsertCityPostalCodes</p>
- **`opera-property-config-pp-cli upsert put-membership-origin-group`** - You can use this API to create/change Membership origin group.<p><strong>OperationId:</strong>putUpsertMembershipOriginGroup</p>
- **`opera-property-config-pp-cli upsert put-membership-property-groups`** - You can use this API to create/change Membership property groups. <p><strong>OperationId:</strong>putUpsertMembershipPropertyGroups</p>
- **`opera-property-config-pp-cli upsert put-membership-rate-groups`** - You can use this API to create/change Membership rate groups. <p><strong>OperationId:</strong>putUpsertMembershipRateGroups</p>
- **`opera-property-config-pp-cli upsert put-membership-rates`** - You can use this API to create/change Membership rates. <p><strong>OperationId:</strong>putUpsertMembershipRates</p>
- **`opera-property-config-pp-cli upsert put-membership-revenue-groups`** - You can use this API to create/change Membership revenue groups.<br><p><strong><mark>This API is deprecated.</mark></strong></p> <p><strong>OperationId:</strong>putUpsertMembershipRevenueGroups</p>
- **`opera-property-config-pp-cli upsert put-membership-revenue-types`** - You can use this API to create/change Membership revenue types.<br><p><strong><mark>This API is deprecated.</mark></strong></p> <p><strong>OperationId:</strong>putUpsertMembershipRevenueTypes</p>
- **`opera-property-config-pp-cli upsert put-membership-room-groups`** - You can use this API to create/change Membership room groups.<br><p><strong><mark>This API is deprecated.</mark></strong></p> <p><strong>OperationId:</strong>putUpsertMembershipRoomGroups</p>
- **`opera-property-config-pp-cli upsert put-membership-source-group`** - You can use this API to create/change Membership source group.<p><strong>OperationId:</strong>putUpsertMembershipSourceGroup</p>
- **`opera-property-config-pp-cli upsert put-profile-name-validations`** - You can use this API to create/change Profile Name Validations. <p><strong>OperationId:</strong>putUpsertProfileNameValidations</p>
- **`opera-property-config-pp-cli upsert put-profile-relationships`** - You can use this API to create/change profile relationships. <p><strong>OperationId:</strong>putUpsertProfileRelationships</p>
- **`opera-property-config-pp-cli upsert put-qualifying-rates`** - You can use this API to upsert Qualifying Rates.<br><p><strong><mark>This API is deprecated.</mark></strong></p> <p><strong>OperationId:</strong>putUpsertQualifyingRates</p>

### user-defined-field-groups

Manage user defined field groups

- **`opera-property-config-pp-cli user-defined-field-groups change`** - Use this API to update User Defined Field Groups. <p><strong>OperationId:</strong>changeUserDefinedFieldGroups</p>
- **`opera-property-config-pp-cli user-defined-field-groups get`** - Use this API to get User Defined Field Groups. <p><strong>OperationId:</strong>getUserDefinedFieldGroups</p>
- **`opera-property-config-pp-cli user-defined-field-groups post`** - Use this API to create User Defined Field Groups. <p><strong>OperationId:</strong>postUserDefinedFieldGroups</p>
- **`opera-property-config-pp-cli user-defined-field-groups remove`** - Use this API to delete User Defined Field Groups. <p><strong>OperationId:</strong>removeUserDefinedFieldGroups</p>

### user-defined-field-values

Manage user defined field values

- **`opera-property-config-pp-cli user-defined-field-values change`** - Use this API to modify a User Defined Field Value. <p><strong>OperationId:</strong>changeUserDefinedFieldValues</p>
- **`opera-property-config-pp-cli user-defined-field-values get`** - Retrieve all User Defined Field (UDF) Values. The LOV Group and LOV Values functionality allows a hotel to create a custom group of values to be used in a specified user defined field (UDF).  This functionality provides added flexibility in allowing a site to track information or details that are specific to their business and outside of the standard fields offered in the OPERA Cloud. <p><strong>OperationId:</strong>getUserDefinedFieldValues</p>
- **`opera-property-config-pp-cli user-defined-field-values post`** - Use this API to create a new User Defined Field (UDF) Value. The LOV Group and LOV Values functionality allows a property create a custom group of values to be used in a specified user defined field (UDF).  This functionality provides added flexibility in allowing a site to track information or details that are specific to their business and outside of the standard fields offered in the OPERA Cloud. <p><strong>OperationId:</strong>postUserDefinedFieldValues</p>
- **`opera-property-config-pp-cli user-defined-field-values remove`** - Use this API to delete a User Defined Field Value. <p><strong>OperationId:</strong>removeUserDefinedFieldValues</p>

### vip-levels

Manage vip levels

- **`opera-property-config-pp-cli vip-levels delete`** - Use this API to delete VIP Levels. <p><strong>OperationId:</strong>deleteVIPLevels</p>
- **`opera-property-config-pp-cli vip-levels get`** - Use this API to get VIP Levels. <p><strong>OperationId:</strong>getVIPLevels</p>
- **`opera-property-config-pp-cli vip-levels post`** - Use this API to create VIP Levels. <p><strong>OperationId:</strong>postVIPLevels</p>
- **`opera-property-config-pp-cli vip-levels put`** - Use this API to update VIP Levels. <p><strong>OperationId:</strong>putVIPLevels</p>

### waitlist-codes

Manage waitlist codes

- **`opera-property-config-pp-cli waitlist-codes delete`** - Use this API to delete Waitlist Codes. <p><strong>OperationId:</strong>deleteWaitlistCodes</p>
- **`opera-property-config-pp-cli waitlist-codes get`** - Use this API to get Waitlist Codes. <p><strong>OperationId:</strong>getWaitlistCodes</p>
- **`opera-property-config-pp-cli waitlist-codes post`** - Use this API to create Waitlist Codes. <p><strong>OperationId:</strong>postWaitlistCodes</p>
- **`opera-property-config-pp-cli waitlist-codes put`** - Use this API to update Waitlist Codes. <p><strong>OperationId:</strong>putWaitlistCodes</p>

### waitlist-priorities

Manage waitlist priorities

- **`opera-property-config-pp-cli waitlist-priorities delete`** - Use this API to delete Waitlist Priorities. <p><strong>OperationId:</strong>deleteWaitlistPriorities</p>
- **`opera-property-config-pp-cli waitlist-priorities get`** - Use this API to get Waitlist Priorities. <p><strong>OperationId:</strong>getWaitlistPriorities</p>
- **`opera-property-config-pp-cli waitlist-priorities post`** - Use this API to create Waitlist Priorities. <p><strong>OperationId:</strong>postWaitlistPriorities</p>
- **`opera-property-config-pp-cli waitlist-priorities put`** - Use this API to update Waitlist Priorities. <p><strong>OperationId:</strong>putWaitlistPriorities</p>

### wash-schedules

Manage wash schedules

- **`opera-property-config-pp-cli wash-schedules get`** - Get block wash schedules. <p><strong>OperationId:</strong>getWashSchedule</p>

### yield-market-types

Manage yield market types

- **`opera-property-config-pp-cli yield-market-types change`** - Use this API to update Yield Market Types. <p><strong>OperationId:</strong>changeYieldMarketTypes</p>
- **`opera-property-config-pp-cli yield-market-types get`** - Use this API to get Yield Market Types. <p><strong>OperationId:</strong>getYieldMarketTypes</p>
- **`opera-property-config-pp-cli yield-market-types post`** - Use this API to create Yield Market Types. <p><strong>OperationId:</strong>postYieldMarketTypes</p>


## Output Formats

```bash
# Human-readable table (default in terminal, JSON when piped)
opera-property-config-pp-cli account-owners --chain-code example-value

# JSON for scripting and agents
opera-property-config-pp-cli account-owners --chain-code example-value --json

# Filter to specific fields
opera-property-config-pp-cli account-owners --chain-code example-value --json --select id,name,status

# Dry run — show the request without sending
opera-property-config-pp-cli account-owners --chain-code example-value --dry-run

# Agent mode — JSON + compact + no prompts in one flag
opera-property-config-pp-cli account-owners --chain-code example-value --agent
```

## Agent Usage

This CLI is designed for AI agent consumption:

- **Non-interactive** - never prompts, every input is a flag
- **Pipeable** - `--json` output to stdout, errors to stderr
- **Filterable** - `--select id,name` returns only fields you need
- **Previewable** - `--dry-run` shows the request without sending
- **Explicit retries** - add `--idempotent` to create retries and `--ignore-missing` to delete retries when a no-op success is acceptable
- **Confirmable** - `--yes` for explicit confirmation of destructive actions
- **Piped input** - write commands can accept structured input when their help lists `--stdin`
- **Offline-friendly** - sync/search commands can use the local SQLite store when available
- **Agent-safe by default** - no colors or formatting unless `--human-friendly` is set

Exit codes: `0` success, `2` usage error, `3` not found, `4` auth error, `5` API error, `7` rate limited, `10` config error.

## Use with Claude Code

Install the focused skill — it auto-installs the CLI on first invocation:

```bash
npx skills add mvanhorn/printing-press-library/cli-skills/pp-opera-property-config -g
```

Then invoke `/pp-opera-property-config <query>` in Claude Code. The skill is the most efficient path — Claude Code drives the CLI directly without an MCP server in the middle.

<details>
<summary>Use as an MCP server in Claude Code (advanced)</summary>

If you'd rather register this CLI as an MCP server in Claude Code, install the MCP binary first:


Install the MCP binary from this CLI's published public-library entry or pre-built release.

Then register it:

```bash
claude mcp add opera-property-config opera-property-config-pp-mcp -e OPERA_CLOUD_ACTIVITY_TOKEN=<your-token>
```

</details>

## Use with Claude Desktop

This CLI ships an [MCPB](https://github.com/modelcontextprotocol/mcpb) bundle — Claude Desktop's standard format for one-click MCP extension installs (no JSON config required).

To install:

1. Download the `.mcpb` for your platform from the [latest release](https://github.com/mvanhorn/printing-press-library/releases/tag/opera-property-config-current).
2. Double-click the `.mcpb` file. Claude Desktop opens and walks you through the install.
3. Fill in `OPERA_CLOUD_ACTIVITY_TOKEN` when Claude Desktop prompts you.

Requires Claude Desktop 1.0.0 or later. Pre-built bundles ship for macOS Apple Silicon (`darwin-arm64`) and Windows (`amd64`, `arm64`); for other platforms, use the manual config below.

<details>
<summary>Manual JSON config (advanced)</summary>

If you can't use the MCPB bundle (older Claude Desktop, unsupported platform), install the MCP binary and configure it manually.


Install the MCP binary from this CLI's published public-library entry or pre-built release.

Add to your Claude Desktop config (`~/Library/Application Support/Claude/claude_desktop_config.json`):

```json
{
  "mcpServers": {
    "opera-property-config": {
      "command": "opera-property-config-pp-mcp",
      "env": {
        "OPERA_CLOUD_ACTIVITY_TOKEN": "<your-key>"
      }
    }
  }
}
```

</details>

## Health Check

```bash
opera-property-config-pp-cli doctor
```

Verifies configuration, credentials, and connectivity to the API.

## Configuration

Config file: `~/.config/opera-property-config-pp-cli/config.toml`

Static request headers can be configured under `headers`; per-command header overrides take precedence.

Environment variables:

| Name | Kind | Required | Description |
| --- | --- | --- | --- |
| `OPERA_CLOUD_ACTIVITY_TOKEN` | per_call | Yes | Set to your API credential. |

## Troubleshooting
**Authentication errors (exit code 4)**
- Run `opera-property-config-pp-cli doctor` to check credentials
- Verify the environment variable is set: `echo $OPERA_CLOUD_ACTIVITY_TOKEN`
**Not found errors (exit code 3)**
- Check the resource ID is correct
- Run the `list` command to see available items

---

Generated by [CLI Printing Press](https://github.com/mvanhorn/cli-printing-press)
