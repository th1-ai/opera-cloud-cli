# Opera Property Ops CLI

Combined CLI for multiple API services

Printed by [@PiersThackray](https://github.com/PiersThackray) (DigiGrowthAgency).

## Install

The recommended path installs both the `opera-property-ops-pp-cli` binary and the `pp-opera-property-ops` agent skill in one shot:

```bash
npx -y @mvanhorn/printing-press install opera-property-ops
```

For CLI only (no skill):

```bash
npx -y @mvanhorn/printing-press install opera-property-ops --cli-only
```


### Without Node

The generated install path is category-agnostic until this CLI is published. If `npx` is not available before publish, install Node or use the category-specific Go fallback from the public-library entry after publish.

### Pre-built binary

Download a pre-built binary for your platform from the [latest release](https://github.com/mvanhorn/printing-press-library/releases/tag/opera-property-ops-current). On macOS, clear the Gatekeeper quarantine: `xattr -d com.apple.quarantine <binary>`. On Unix, mark it executable: `chmod +x <binary>`.

<!-- pp-hermes-install-anchor -->
## Install for Hermes

From the Hermes CLI:

```bash
hermes skills install mvanhorn/printing-press-library/cli-skills/pp-opera-property-ops --force
```

Inside a Hermes chat session:

```bash
/skills install mvanhorn/printing-press-library/cli-skills/pp-opera-property-ops --force
```

## Install for OpenClaw

Tell your OpenClaw agent (copy this):

```
Install the pp-opera-property-ops skill from https://github.com/mvanhorn/printing-press-library/tree/main/cli-skills/pp-opera-property-ops. The skill defines how its required CLI can be installed.
```

## Quick Start

### 1. Install

See [Install](#install) above.

### 2. Set Up Credentials

Get your access token from your API provider's developer portal, then store it:

```bash
opera-property-ops-pp-cli auth set-token YOUR_TOKEN_HERE
```

Or set it via environment variable:

```bash
export OPERA_CLOUD_ACTIVITY_TOKEN="your-token-here"
```

### 3. Verify Setup

```bash
opera-property-ops-pp-cli doctor
```

This checks your configuration and credentials.

### 4. Try Your First Command

```bash
opera-property-ops-pp-cli accounts
```

## Usage

Run `opera-property-ops-pp-cli --help` for the full command reference and flag list.

## Commands

### account-reminders

Manage account reminders

- **`opera-property-ops-pp-cli account-reminders get-reminders`** - Use this API to get AR account holders' reminder letter that includes detail of payment due, their current account balance, or for other purposes. <p><strong>OperationId:</strong>getReminders</p>
- **`opera-property-ops-pp-cli account-reminders post-reminders`** - Use this API to generate a reminder statement which includes payment due,  current account balance, and etc. of account receivable account holder. <p><strong>OperationId:</strong>postReminders</p>

### accounts

Manage accounts

- **`opera-property-ops-pp-cli accounts get`** - Use this API to search for AR Accounts for a given OPERA Profile id. API returns contain a list of AR Accounts and their AR information. <p><strong>OperationId:</strong>getAccounts</p> <p>The maximum allowable limit for this API is <strong>20</strong>.</p>

### activities

Manage activities

- **`opera-property-ops-pp-cli activities delete-multiple`** - If you want to delete an activity, use this API.  You must know the activity ID for the request. <p><strong>OperationId:</strong>deleteMultipleActivities</p>
- **`opera-property-ops-pp-cli activities delete-with-out-hotel-id`** - Use this API to mark an Activity as deleted.  You must know the OPERA Activity ID for this API. <p><strong>OperationId:</strong>deleteActivitiesWithOutHotelId</p>
- **`opera-property-ops-pp-cli activities get-activity-with-out-hotel-id`** - You can use this API to retrieve an Activity, using the OPERA Activity ID in the request. <p><strong>OperationId:</strong>getActivityWithOutHotelId</p>
- **`opera-property-ops-pp-cli activities get-by-multiple-hotel-ids`** - Use this API to retrieve activities for multiple hotels.  Results can be narrowed down by your search criteria in the request message. <p><strong>OperationId:</strong>getActivitiesByMultipleHotelIds</p> <p>The maximum allowable limit for this API is <strong>200</strong>.</p>
- **`opera-property-ops-pp-cli activities get-emails`** - Use this API to retrieve emails which have been received from an external system and stored in OPERA. They are stored against accounts, contacts and blocks in OPERA. <p><strong>OperationId:</strong>getEmails</p> <p>The maximum allowable limit for this API is <strong>200</strong>.</p> <p>This API allows a time span of <strong>90</strong> days.</p>
- **`opera-property-ops-pp-cli activities post-multiple-completion`** - Use this API to mark multiple Activities as completed in 1 request.  You must know the OPERA Activity ID's for this API. <p><strong>OperationId:</strong>postMultipleActivitiesCompletion</p>
- **`opera-property-ops-pp-cli activities put-bulk`** - You can use this API to bulk update activities <p><strong>OperationId:</strong>putBulkActivities</p>

### activity-locations

Manage activity locations

- **`opera-property-ops-pp-cli activity-locations delete`** - Use this API to delete an Activity location for a property. <p><strong>OperationId:</strong>deleteActivityLocations</p>
- **`opera-property-ops-pp-cli activity-locations get`** - Use this API to fetch Activity location codes for a property. <p><strong>OperationId:</strong>getActivityLocations</p>
- **`opera-property-ops-pp-cli activity-locations post`** - Use this API to create a new Activity location for a property. <p><strong>OperationId:</strong>postActivityLocations</p>
- **`opera-property-ops-pp-cli activity-locations put`** - Use this API to update an existing Activity location Code for a property. <p><strong>OperationId:</strong>putActivityLocations</p>

### activity-status-codes

Manage activity status codes

- **`opera-property-ops-pp-cli activity-status-codes delete`** - Remove an Activity Status Code that is configured for a property.  <p><strong>OperationId:</strong>deleteActivityStatusCodes</p>
- **`opera-property-ops-pp-cli activity-status-codes get`** - Fetch Activity Status Codes that are configured for a property.  <p><strong>OperationId:</strong>getActivityStatusCodes</p>
- **`opera-property-ops-pp-cli activity-status-codes post`** - Retrieve Activity Status Code that are configured for a property.  Activity Status Codes are typically used when an EAS (External Activities Scheduler system) interface is connected to OPERA.   <p><strong>OperationId:</strong>postActivityStatusCodes</p>
- **`opera-property-ops-pp-cli activity-status-codes put`** - Modify an Activity Status Code that is configured for a property.  <p><strong>OperationId:</strong>putActivityStatusCodes</p>

### activity-types

Manage activity types

- **`opera-property-ops-pp-cli activity-types delete`** - Delete an Activity Type Code that is configured for a property. <p><strong>OperationId:</strong>deleteActivityTypes</p>
- **`opera-property-ops-pp-cli activity-types get`** - Retrieve Activity Types that are configured for a property.  Activity Types are typically used when an EAS (External Activities Scheduler system) interface is connected to OPERA.   <p><strong>OperationId:</strong>getActivityTypes</p> <p>The maximum allowable limit for this API is <strong>25</strong>.</p>
- **`opera-property-ops-pp-cli activity-types post`** - Create a new Activity Type Code for a specific property. <p><strong>OperationId:</strong>postActivityTypes</p>
- **`opera-property-ops-pp-cli activity-types put`** - Modify an Activity Type Code that is configured for a property. <p><strong>OperationId:</strong>putActivityTypes</p>

### address

Manage address

- **`opera-property-ops-pp-cli address get`** - This API will get city and states. <p><strong>OperationId:</strong>getAddress</p>

### advance-folio

Manage advance folio

- **`opera-property-ops-pp-cli advance-folio post`** - You can use this API to create Batch Advance Folio. <p><strong>OperationId:</strong>postAdvanceFolio</p>

### airline

Manage airline

- **`opera-property-ops-pp-cli airline get-transactions-status`** - Request for fetching membership transactions processed by the airline. <p><strong>OperationId:</strong>getAirlineTransactionsStatus</p> <p>The maximum allowable limit for this API is <strong>200</strong>.</p>

### allocation

Manage allocation

- **`opera-property-ops-pp-cli allocation post-sub`** - Use this API to create sub allocation. <p><strong>OperationId:</strong>postSubAllocation</p>

### alternate-events

Manage alternate events

- **`opera-property-ops-pp-cli alternate-events manage`** - <p><strong>OperationId:</strong>manageAlternateEvents</p>

### ar-transactions

Manage ar transactions

- **`opera-property-ops-pp-cli ar-transactions get`** - Use this API to get list of transaction data for a given account receivable account number and list of hotels <p><strong>OperationId:</strong>getARTransactions</p> <p>This API allows a time span of <strong>30</strong> days.</p>

### articles-sale

Manage articles sale

- **`opera-property-ops-pp-cli articles-sale post`** - You can use this API to create Articles Sale. <p><strong>OperationId:</strong>postArticlesSale</p>

### attendants

Manage attendants

- **`opera-property-ops-pp-cli attendants delete-housekeeping-schedule`** - This API will allow you to delete housekeeping attendant schedule. <p><strong>OperationId:</strong>deleteHousekeepingAttendantSchedule</p>
- **`opera-property-ops-pp-cli attendants get-housekeeping-schedule`** - This API will allow you to get the housekeeping attendants schedule. <p><strong>OperationId:</strong>getHousekeepingAttendantsSchedule</p> <p>This API allows a time span of <strong>30</strong> days.</p>

### authorization-reservations

Manage authorization reservations

- **`opera-property-ops-pp-cli authorization-reservations get-resv-for-batch-ccauth`** - This API is used to get reservations for batch CC Authorization. <p><strong>OperationId:</strong>getResvForBatchCCAuth</p>

### authorizers

Manage authorizers

- **`opera-property-ops-pp-cli authorizers get-credit-info`** - You can use this API to get Authorizers Credit Info. <p><strong>OperationId:</strong>getAuthorizersCreditInfo</p>

### auto-checkout-reservations

Manage auto checkout reservations

- **`opera-property-ops-pp-cli auto-checkout-reservations post`** - You can use this API to create Auto Checkout Reservation Batch. <p><strong>OperationId:</strong>postAutoCheckoutReservations</p>

### auto-settlements

Manage auto settlements

- **`opera-property-ops-pp-cli auto-settlements post-batch`** - You can use this API to create Batch Auto Settlement. <p><strong>OperationId:</strong>postBatchAutoSettlement</p>

### auto-task-sheets

Manage auto task sheets

- **`opera-property-ops-pp-cli auto-task-sheets auto-generate-task-sheets`** - This API will allow you to Auto generate the task sheets. <p><strong>OperationId:</strong>autoGenerateTaskSheets</p>

### availability

The Availability APIs allow you to manage a properties room-rate availability, which is configured for a channel. This also includes operations to manage restrictions and hurdles.

- **`opera-property-ops-pp-cli availability get-regional-rate-parity`** - Operation to Fetch the Regional Rate Parity. <p><strong>OperationId:</strong>getRegionalRateParity</p>

### available-awards-based-on-type

Manage available awards based on type

- **`opera-property-ops-pp-cli available-awards-based-on-type get`** - Get available awards based on type of award selected like Rates, products or services, room type upgrades, and other gifts. <p><strong>OperationId:</strong>getAvailableAwardsBasedOnType</p> <p>This API allows a time span of <strong>90</strong> days.</p>

### awards

Manage awards

- **`opera-property-ops-pp-cli awards delete`** - Operation to cancel an award already been granted to a member. <p><strong>OperationId:</strong>deleteAwards</p>

### awards-to-grant

Manage awards to grant

- **`opera-property-ops-pp-cli awards-to-grant get`** - Fetch awards list to be able to grant the award to a member <p><strong>OperationId:</strong>getAwardsToGrant</p>

### bank-accounts

Manage bank accounts

- **`opera-property-ops-pp-cli bank-accounts get`** - <p><strong>OperationId:</strong>getBankAccounts</p>

### batch-deposits

Manage batch deposits

- **`opera-property-ops-pp-cli batch-deposits post`** - You can use this API to create batch deposits. <p><strong>OperationId:</strong>postBatchDeposit</p>

### batch-reservation-authorizations

Manage batch reservation authorizations

- **`opera-property-ops-pp-cli batch-reservation-authorizations process-batch-ccauth`** - This API is used to process batch CC Authorization. <p><strong>OperationId:</strong>processBatchCCAuth</p>

### bed-tax

Manage bed tax

- **`opera-property-ops-pp-cli bed-tax get-info`** - You can use this API to Retrieve bed tax information for a property. <p><strong>OperationId:</strong>getBedTaxInfo</p>
- **`opera-property-ops-pp-cli bed-tax post-info`** - You can use this API to create new bed tax information for a property. <p><strong>OperationId:</strong>postBedTaxInfo</p>
- **`opera-property-ops-pp-cli bed-tax put-info`** - You can use this API to Update bed tax information for a property. <p><strong>OperationId:</strong>putBedTaxInfo</p>
- **`opera-property-ops-pp-cli bed-tax remove-info`** - You can use this API to delete bed tax information for a property. <p><strong>OperationId:</strong>removeBedTaxInfo</p>

### billing-charges

Manage billing charges

- **`opera-property-ops-pp-cli billing-charges put`** - You can use this API to change Billing Charges. <p><strong>OperationId:</strong>putBillingCharges</p>

### billing-reservations

Manage billing reservations

- **`opera-property-ops-pp-cli billing-reservations get-reservations-for-billing`** - You can use this API to fetch the reservations for billing. <p><strong>OperationId:</strong>getReservationsForBilling</p> <p>This API allows a time span of <strong>50</strong> days.</p>

### block-activity-log

Manage block activity log

- **`opera-property-ops-pp-cli block-activity-log get`** - Use this API to facilitate retrieving the block activity log. <p><strong>OperationId:</strong>getBlockActivityLog</p> <p>The maximum allowable limit for this API is <strong>200</strong>.</p>

### block-inventory-statistics

Manage block inventory statistics

- **`opera-property-ops-pp-cli block-inventory-statistics get-multiple-hotel-ids`** - You can use this API to retrieve Block inventory for multiple hotel codes. Narrow down your results using the query parameters available. <p><strong>OperationId:</strong>getBlockInventoryStatisticsMultipleHotelIds</p> <p>The maximum allowable limit for this API is <strong>100</strong>.</p> <p>This API allows a time span of <strong>90</strong> days.</p>

### block-reservation-statistics-by-date-and-room-pool

Manage block reservation statistics by date and room pool

- **`opera-property-ops-pp-cli block-reservation-statistics-by-date-and-room-pool get`** - Get block Reservation statistics by date and room pool <p><strong>OperationId:</strong>getBlockReservationStatisticsByDateAndRoomPool</p> <p>This API allows a time span of <strong>90</strong> days.</p>

### block-wash

Manage block wash

- **`opera-property-ops-pp-cli block-wash get-info`** - This API retrieves block information needed to perform block wash operation. <p><strong>OperationId:</strong>getBlockWashInfo</p>
- **`opera-property-ops-pp-cli block-wash put-block-allocation-wash`** - This API removes block allocation to a range of dates for a set of room types. <p><strong>OperationId:</strong>putBlockAllocationWash</p>

### blocks

These APIs will allow you to completely create and manage your block in OPERA Cloud - including all related functionalities of a block such as manage Room allocation, Status update, block reservations.You can search for a block, get a Block, update and create new Blocks.

- **`opera-property-ops-pp-cli blocks get`** - Use this API to retrieve a list of blocks for requested query parameters. A wide range of query parameters is available to support various persona requirements, so it is recommended to include, at least, the hotel block date range, stay date range, and/or number of days as query parameters. You can use more query parameters to narrow your results. This API is not designed to support sync between two systems or initial upload of data. If x-hubid is used as a header, it returns matching data from multiple hotels within the same chain. <p><strong>OperationId:</strong>getBlocks</p> <p>The maximum allowable limit for this API is <strong>200</strong>.</p>
- **`opera-property-ops-pp-cli blocks get-daily-statistics`** - Use this API to retrieve block daily statistics for the given date range and hotel ID. <p><strong>OperationId:</strong>getBlockDailyStatistics</p> <p>The maximum allowable limit for this API is <strong>31</strong>.</p> <p>This API allows a time span of <strong>90</strong> days.</p>
- **`opera-property-ops-pp-cli blocks get-next-status`** - Use this API to retrieve next set of statuses and their next statuses for the current status passed in the request. <p><strong>OperationId:</strong>getNextBlockStatus</p>
- **`opera-property-ops-pp-cli blocks get-stats`** - This API retrieves block statistics. <p><strong>OperationId:</strong>getBlockStats</p> <p>This API allows a time span of <strong>90</strong> days.</p>
- **`opera-property-ops-pp-cli blocks post-validate`** - Use this API to validate if block rate code has overlapping blocks and also validates and creates block details. <p><strong>OperationId:</strong>postBlockValidate</p>

### bulk-ccsettlements

Manage bulk ccsettlements


### bulk-prepaid-cards

Manage bulk prepaid cards

- **`opera-property-ops-pp-cli bulk-prepaid-cards post`** - You can use this API to create multiple Prepaid Cards. <p><strong>OperationId:</strong>postBulkPrepaidCards</p>

### business-events

Manage business events

- **`opera-property-ops-pp-cli business-events get-by-external-system`** - Business Event messages are placed in a queue. Use this API to dequeue/fetch the Business Event messages based on the external system for all hotels within the same chain. In order to get events, you must have a unique consumer code for the External System and hotels. <p><strong>OperationId:</strong>getBusinessEventsByExternalSystem</p> <p>The maximum allowable limit for this API is <strong>20</strong>.</p>

### calls

Manage calls

- **`opera-property-ops-pp-cli calls get-statistics`** - Use this API to get call statistics. <p><strong>OperationId:</strong>getCallStatistics</p> <p>This API allows a time span of <strong>30</strong> days.</p>
- **`opera-property-ops-pp-cli calls post`** - Register call on a reservation. <p><strong>OperationId:</strong>postCall</p>

### cashier-report-postings

Manage cashier report postings

- **`opera-property-ops-pp-cli cashier-report-postings get`** - You can use this API to get Cashier Report postings. <p><strong>OperationId:</strong>getCashierReportPostings</p> <p>This API allows a time span of <strong>30</strong> days.</p>

### cashiers

Manage cashiers


### cashiers-lock

Manage cashiers lock

- **`opera-property-ops-pp-cli cashiers-lock release-cashier-lock`** - You can use this API to Release Cashier Lock. <p><strong>OperationId:</strong>releaseCashierLock</p>

### cashierslock

Manage cashierslock

- **`opera-property-ops-pp-cli cashierslock put-cashier-lock`** - You can use this API to Extend cashiers lock. <p><strong>OperationId:</strong>putCashierLock</p>

### catering-events

Manage catering events

- **`opera-property-ops-pp-cli catering-events bulk-update`** - You can use this API to update one/more catering events for the same block <p><strong>OperationId:</strong>cateringEventsBulkUpdate</p>

### catering-packages-revenue

Manage catering packages revenue

- **`opera-property-ops-pp-cli catering-packages-revenue change-catering-package-revenue`** - Update the catering package revenue on a block. <p><strong>OperationId:</strong>changeCateringPackageRevenue</p>
- **`opera-property-ops-pp-cli catering-packages-revenue delete-catering-package-revenue`** - Delete the catering package revenue on a block. <p><strong>OperationId:</strong>deleteCateringPackageRevenue</p>

### caterings

Manage caterings


### cc-settlement

Manage cc settlement

- **`opera-property-ops-pp-cli cc-settlement post`** - You can use this API to create cc Settlement. <p><strong>OperationId:</strong>postCCSettlement</p>

### cc-settlements

Manage cc settlements

- **`opera-property-ops-pp-cli cc-settlements post-batch`** - You can use this API to create Batch CC Settlements. <p><strong>OperationId:</strong>postBatchCCSettlements</p>

### certificates

Manage certificates

- **`opera-property-ops-pp-cli certificates delete`** - This API will allow you to delete a certificate. <p><strong>OperationId:</strong>deleteCertificate</p>

### channels

The Channel APIs allows you to view, configure and manage the mappings for your channel rate codes, negotiated rates, room types, global descriptions, letters, credit card types and channel codes.

- **`opera-property-ops-pp-cli channels copy-account-contracts`** - This API creates copy of channel account contracts. <p><strong>OperationId:</strong>copyChannelAccountContracts</p>
- **`opera-property-ops-pp-cli channels copy-marketing-text`** - Use this API to copy one channel's mapping for marketing messages to another channel and hotel mapping. <p><strong>OperationId:</strong>copyChannelMarketingText</p>
- **`opera-property-ops-pp-cli channels delete-account-contracts`** - This API deletes channel account contracts. <p><strong>OperationId:</strong>deleteChannelAccountContracts</p>
- **`opera-property-ops-pp-cli channels delete-amenities-mapping`** - Use this API to delete channel amenities mapping <p><strong>OperationId:</strong>deleteAmenitiesMapping</p>
- **`opera-property-ops-pp-cli channels delete-billing-statements`** - This API deletes channel billing statements. <p><strong>OperationId:</strong>deleteChannelBillingStatements</p>
- **`opera-property-ops-pp-cli channels delete-carriers`** - Use this API to delete sub-channel (carrier) configuration for a given channel code. <p><strong>OperationId:</strong>deleteChannelCarriers</p>
- **`opera-property-ops-pp-cli channels delete-credit-cards-mapping`** - Use this API to delete channel credit card code mapping to OPERA credit card code. <p><strong>OperationId:</strong>deleteCreditCardsMapping</p>
- **`opera-property-ops-pp-cli channels delete-currencies-mapping`** - Use this API to delete channel mapping to OPERA currency codes. <p><strong>OperationId:</strong>deleteCurrenciesMapping</p>
- **`opera-property-ops-pp-cli channels delete-distribution-templates`** - Use this API to delete existing distribution rate template. <p><strong>OperationId:</strong>deleteDistributionTemplates</p>
- **`opera-property-ops-pp-cli channels delete-errors`** - Use this API to delete channel error code mapping configurations. <p><strong>OperationId:</strong>deleteChannelErrors</p>
- **`opera-property-ops-pp-cli channels delete-guarantees-mapping`** - Use this API to delete channel's guarantee codes mapping to OPERA guarantee codes. <p><strong>OperationId:</strong>deleteGuaranteesMapping</p>
- **`opera-property-ops-pp-cli channels delete-hotel-letters`** - Use this API to delete channel property confirmation letter configuration. <p><strong>OperationId:</strong>deleteChannelHotelLetters</p>
- **`opera-property-ops-pp-cli channels delete-hotels-mapping`** - Use this API to delete channel mapping to OPERA hotel id including channel hotel code, room sell limit per reservation, city code, end date. <p><strong>OperationId:</strong>deleteHotelsMapping</p>
- **`opera-property-ops-pp-cli channels delete-marketing-text`** - Use this API to delete channel mapping for marketing messages. <p><strong>OperationId:</strong>deleteChannelMarketingText</p>
- **`opera-property-ops-pp-cli channels delete-negotiated-rate`** - Use this API to update channel's negotiated rate code mapping including negotiated profile, negotiate rate access code, start date, end date, and sequence. <p><strong>OperationId:</strong>deleteChannelNegotiatedRate</p>
- **`opera-property-ops-pp-cli channels delete-rate-categories`** - Use this API to delete channel rate categories for a given channel. <p><strong>OperationId:</strong>deleteChannelRateCategories</p>
- **`opera-property-ops-pp-cli channels delete-rate-levels`** - Use this API to delete channel rate level code's description. <p><strong>OperationId:</strong>deleteChannelRateLevels</p>
- **`opera-property-ops-pp-cli channels delete-rate-mapping`** - Use this API to delete channel property rate mapping including channel rate code, start date, end date, rate level, channel rate description. <p><strong>OperationId:</strong>deleteChannelRateMapping</p>
- **`opera-property-ops-pp-cli channels delete-rates-global-descriptions`** - Use this API to delete global rate description for given hotel id and rate code. <p><strong>OperationId:</strong>deleteChannelRatesGlobalDescriptions</p>
- **`opera-property-ops-pp-cli channels delete-room-types`** - Use this API to delete channel configuration. <p><strong>OperationId:</strong>deleteChannelRoomTypes</p>
- **`opera-property-ops-pp-cli channels delete-rooms-global-descriptions`** - Use this API to delete global room description for given hotel id and room type code. <p><strong>OperationId:</strong>deleteChannelRoomsGlobalDescriptions</p>
- **`opera-property-ops-pp-cli channels generate-billing-statements`** - This API generates channel billing statements. <p><strong>OperationId:</strong>generateChannelBillingStatements</p>
- **`opera-property-ops-pp-cli channels get`** - Use this API to get list of channels from OPERA. <p><strong>OperationId:</strong>getChannels</p>
- **`opera-property-ops-pp-cli channels get-account`** - Use this API to get existing channel account for a given OPERA profile id. <p><strong>OperationId:</strong>getChannelAccount</p>
- **`opera-property-ops-pp-cli channels get-account-contract-elements`** - Use this API to get existing cannel account contract for a given OPERA profile id. <p><strong>OperationId:</strong>getChannelAccountContractElements</p>
- **`opera-property-ops-pp-cli channels get-accounts`** - This API retrieves channel accounts. <p><strong>OperationId:</strong>getChannelAccounts</p>
- **`opera-property-ops-pp-cli channels get-amenities-mapping`** - Use this API to get channel amenities mapping. <p><strong>OperationId:</strong>getAmenitiesMapping</p>
- **`opera-property-ops-pp-cli channels get-billing-statement`** - This API retrieves channel billing statement for a given statement Id. <p><strong>OperationId:</strong>getChannelBillingStatement</p>
- **`opera-property-ops-pp-cli channels get-billing-statement-details`** - This API retrieves channel billing statement details for a given statement Id. <p><strong>OperationId:</strong>getChannelBillingStatementDetails</p>
- **`opera-property-ops-pp-cli channels get-billing-statements`** - This API retrieves channel billing statements. <p><strong>OperationId:</strong>getChannelBillingStatements</p>
- **`opera-property-ops-pp-cli channels get-card-type-mappings`** - Use this API to get channel mapping for OPERA credit cards to channel for a given hotel id. <p><strong>OperationId:</strong>getChannelCardTypeMappings</p>
- **`opera-property-ops-pp-cli channels get-channelcode`** - This API retrieves channel information for the given channel code. <p><strong>OperationId:</strong>getChannel</p>
- **`opera-property-ops-pp-cli channels get-credit-cards-mapping`** - Use this API to get channel credit card code mapping to OPERA credit card code. <p><strong>OperationId:</strong>getCreditCardsMapping</p>
- **`opera-property-ops-pp-cli channels get-currencies-mapping`** - Use this API to update channel mapping to OPERA currency codes. <p><strong>OperationId:</strong>getCurrenciesMapping</p>
- **`opera-property-ops-pp-cli channels get-distribution-templates`** - This API retrieves distribution templates. <p><strong>OperationId:</strong>getDistributionTemplates</p>
- **`opera-property-ops-pp-cli channels get-guarantees-mapping`** - Use this API to get channel guarantee code mapping to OPERA guarantee code for a given hotel. <p><strong>OperationId:</strong>getGuaranteesMapping</p>
- **`opera-property-ops-pp-cli channels get-hotel-letters`** - Use this API to get channel property confirmation letter configuration <p><strong>OperationId:</strong>getChannelHotelLetters</p>
- **`opera-property-ops-pp-cli channels get-hotels-mapping`** - Use this API to get channel mapping to OPERA hotel id including channel hotel code, room sell limit per reservation, city code, end date. <p><strong>OperationId:</strong>getHotelsMapping</p>
- **`opera-property-ops-pp-cli channels get-marketing-text`** - Use this API to get channel mapping for marketing messages. <p><strong>OperationId:</strong>getChannelMarketingText</p>
- **`opera-property-ops-pp-cli channels get-negotiated-rate`** - Use this API to update channel's negotiated rate code mapping including negotiated profile, negotiate rate access code, start date, end date, and sequence. <p><strong>OperationId:</strong>getChannelNegotiatedRate</p>
- **`opera-property-ops-pp-cli channels get-rate-mapping`** - Use this API to get channel property rate mapping including channel rate code, start date, end date, rate level, channel rate description. <p><strong>OperationId:</strong>getChannelRateMapping</p>
- **`opera-property-ops-pp-cli channels get-rates-global-descriptions`** - Use this API to get global rate description for given hotel id. <p><strong>OperationId:</strong>getChannelRatesGlobalDescriptions</p>
- **`opera-property-ops-pp-cli channels get-rooms-global-descriptions`** - Use this API to get global room description for given hotel id and room type code. <p><strong>OperationId:</strong>getChannelRoomsGlobalDescriptions</p>
- **`opera-property-ops-pp-cli channels get-statement-details-statistics`** - This API retrieves billing statement details statistics. <p><strong>OperationId:</strong>getStatementDetailsStatistics</p>
- **`opera-property-ops-pp-cli channels manage-room-mapping`** - Use this API to update channel room description <p><strong>OperationId:</strong>manageChannelRoomMapping</p>
- **`opera-property-ops-pp-cli channels post`** - Use this API to add new channel code in OPERA <p><strong>OperationId:</strong>postChannels</p>
- **`opera-property-ops-pp-cli channels post-account-contracts`** - This API adds channel account contracts for given profile Id. <p><strong>OperationId:</strong>postChannelAccountContracts</p>
- **`opera-property-ops-pp-cli channels post-accounts`** - This API adds channel accounts. <p><strong>OperationId:</strong>postChannelAccounts</p>
- **`opera-property-ops-pp-cli channels post-amenities-mapping`** - Use this API to add channel amenities mapping <p><strong>OperationId:</strong>postAmenitiesMapping</p>
- **`opera-property-ops-pp-cli channels post-billing-statements`** - This API adds channel billing statements. <p><strong>OperationId:</strong>postChannelBillingStatements</p>
- **`opera-property-ops-pp-cli channels post-credit-cards-mapping`** - Use this API to add channel mapping for OPERA Credit cards <p><strong>OperationId:</strong>postCreditCardsMapping</p>
- **`opera-property-ops-pp-cli channels post-currencies-mapping`** - Use this API to add channel currency code mapping to OPERA currency codes. <p><strong>OperationId:</strong>postCurrenciesMapping</p>
- **`opera-property-ops-pp-cli channels post-distribution-templates`** - Use this API to add a distribution rate template. <p><strong>OperationId:</strong>postDistributionTemplates</p>
- **`opera-property-ops-pp-cli channels post-guarantees-mapping`** - Use this API to add channel's guarantee codes mapping to OPERA guarantee codes. <p><strong>OperationId:</strong>postGuaranteesMapping</p>
- **`opera-property-ops-pp-cli channels post-hotel-letters`** - Use this API to add channel property confirmation letter configuration <p><strong>OperationId:</strong>postChannelHotelLetters</p>
- **`opera-property-ops-pp-cli channels post-hotels-mapping`** - Use this API to add channel mapping to OPERA hotel id including channel hotel code, room sell limit per reservation, city code, end date. <p><strong>OperationId:</strong>postHotelsMapping</p>
- **`opera-property-ops-pp-cli channels post-marketing-text`** - Use this API to add channel mapping for marketing messages <p><strong>OperationId:</strong>postChannelMarketingText</p>
- **`opera-property-ops-pp-cli channels post-negotiated-rate`** - Use this API to add channel's negotiated rate code mapping with an OPERA profile for a given hotel id <p><strong>OperationId:</strong>postChannelNegotiatedRate</p>
- **`opera-property-ops-pp-cli channels post-rate-mapping`** - Use this API to add channel property rate mapping with OPERA hotel rate <p><strong>OperationId:</strong>postChannelRateMapping</p>
- **`opera-property-ops-pp-cli channels post-rates-global-descriptions`** - Use this API to adds global room description for given hotel id and room type code <p><strong>OperationId:</strong>postChannelRatesGlobalDescriptions</p>
- **`opera-property-ops-pp-cli channels post-room-mapping`** - Use this API to add channel room mapping to OPERA hotel's room. <p><strong>OperationId:</strong>postChannelRoomMapping</p>
- **`opera-property-ops-pp-cli channels post-rooms-global-descriptions`** - Use this API to add global rate description for given hotel id and rate code <p><strong>OperationId:</strong>postChannelRoomsGlobalDescriptions</p>
- **`opera-property-ops-pp-cli channels publish-availability`** - This API changes publishes channel availability. <p><strong>OperationId:</strong>publishChannelAvailability</p>
- **`opera-property-ops-pp-cli channels publish-restrictions`** - This API changes the channel restrictions. <p><strong>OperationId:</strong>publishChannelRestrictions</p>
- **`opera-property-ops-pp-cli channels put`** - Use this API to update channel configuration <p><strong>OperationId:</strong>putChannels</p>
- **`opera-property-ops-pp-cli channels put-account-contracts`** - Use this API to update existing cannel account contract for a given OPERA profile id <p><strong>OperationId:</strong>putChannelAccountContracts</p>
- **`opera-property-ops-pp-cli channels put-accounts`** - Use this API to update existing channel account for a given OPERA profile id <p><strong>OperationId:</strong>putChannelAccounts</p>
- **`opera-property-ops-pp-cli channels put-amenities-mapping`** - Use this API to update channel amenities mapping <p><strong>OperationId:</strong>putAmenitiesMapping</p>
- **`opera-property-ops-pp-cli channels put-billing-statements`** - Use this API to update channels billing statements for a given OPERA statement id <p><strong>OperationId:</strong>putChannelBillingStatements</p>
- **`opera-property-ops-pp-cli channels put-credit-cards-mapping`** - Use this API to update channel credit card code mapping to OPERA credit card code <p><strong>OperationId:</strong>putCreditCardsMapping</p>
- **`opera-property-ops-pp-cli channels put-currencies-mapping`** - Use this API to update channel mapping to OPERA currency codes <p><strong>OperationId:</strong>putCurrenciesMapping</p>
- **`opera-property-ops-pp-cli channels put-distribution-templates`** - Use this API to update existing distribution rate template <p><strong>OperationId:</strong>putDistributionTemplates</p>
- **`opera-property-ops-pp-cli channels put-guarantees-mapping`** - Use this API to update channel's guarantee codes mapping to OPERA guarantee codes <p><strong>OperationId:</strong>putGuaranteesMapping</p>
- **`opera-property-ops-pp-cli channels put-hotel-letters`** - Use this API to update channel property confirmation letter configuration <p><strong>OperationId:</strong>putChannelHotelLetters</p>
- **`opera-property-ops-pp-cli channels put-hotels-mapping`** - Use this API to update channel mapping to OPERA hotel id including channel hotel code, room sell limit per reservation, city code, end date <p><strong>OperationId:</strong>putHotelsMapping</p>
- **`opera-property-ops-pp-cli channels put-marketing-text`** - Use this API to update channel mapping for marketing messages <p><strong>OperationId:</strong>putChannelMarketingText</p>
- **`opera-property-ops-pp-cli channels put-negotiated-rate`** - Use this API to update channel's negotiated rate code mapping including negotiated profile, negotiate rate access code, start date, end date, and sequence. <p><strong>OperationId:</strong>putChannelNegotiatedRate</p>
- **`opera-property-ops-pp-cli channels put-rate-mapping`** - Use this API to update channel property rate mapping including channel rate code, start date, end date, rate level, channel rate description. <p><strong>OperationId:</strong>putChannelRateMapping</p>
- **`opera-property-ops-pp-cli channels put-rate-room-seq`** - Use this API to update sequence for given channel property rate room mapping  <p><strong>OperationId:</strong>putChannelRateRoomSeq</p>
- **`opera-property-ops-pp-cli channels put-rates-global-descriptions`** - Use this API to update global rate description for given hotel id and rate code <p><strong>OperationId:</strong>putChannelRatesGlobalDescriptions</p>
- **`opera-property-ops-pp-cli channels put-room-description`** - Use this API to update OPERA room's global description for global distribution type channels <p><strong>OperationId:</strong>putRoomDescription</p>
- **`opera-property-ops-pp-cli channels put-rooms-global-descriptions`** - Use this API to update global room description for given hotel id and room type code <p><strong>OperationId:</strong>putChannelRoomsGlobalDescriptions</p>

### check

Manage check

- **`opera-property-ops-pp-cli check get-details`** - You can use this API to get check details. <p><strong>OperationId:</strong>getCheckDetails</p>
- **`opera-property-ops-pp-cli check post-guest-details`** - This operation is to add guest check details for posted check transactions. <p><strong>OperationId:</strong>postGuestCheckDetails</p>

### closure-list

Manage closure list

- **`opera-property-ops-pp-cli closure-list get-cashier-closure-info`** - You can use this API to get Cashier Closure Information. <p><strong>OperationId:</strong>getCashierClosureInfo</p>

### clusters

Manage clusters


### commission-agent

Manage commission agent


### commission-checks

Manage commission checks

- **`opera-property-ops-pp-cli commission-checks discard`** - <p><strong>OperationId:</strong>discardCommissionChecks</p>

### commission-payments

Manage commission payments

- **`opera-property-ops-pp-cli commission-payments process`** - <p><strong>OperationId:</strong>processCommissionPayments</p>

### commissions

Commission web service provides commission processing service like payment processing, payment activity and search.

- **`opera-property-ops-pp-cli commissions calculate`** - <p><strong>OperationId:</strong>calculateCommissions</p>
- **`opera-property-ops-pp-cli commissions change`** - <p><strong>OperationId:</strong>changeCommission</p>
- **`opera-property-ops-pp-cli commissions get`** - Operation to fetch commissions. The search results are filtered based on the provided criteria, with a specific hierarchy applied when multiple parameters are specified. The filtering parameters are prioritized in the following order: batchId, resvNameId, agentId, and bankAccountId, with the highest-priority parameter being used to narrow down the results.
- **`opera-property-ops-pp-cli commissions get-hotels`** - <p><strong>OperationId:</strong>getCommission</p>
- **`opera-property-ops-pp-cli commissions remove`** - <p><strong>OperationId:</strong>removeCommission</p>
- **`opera-property-ops-pp-cli commissions set-processing-instructions`** - <p><strong>OperationId:</strong>setProcessingInstructions</p>

### comp-accounting-journal

Manage comp accounting journal

- **`opera-property-ops-pp-cli comp-accounting-journal get`** - You can use this API to get Comp Accounting Journal. <br><p><strong><mark>This API is deprecated. Please use getCompPostingJournal instead</mark></strong></p> <p><strong>OperationId:</strong>getCompAccountingJournal</p> <p>The maximum allowable limit for this API is <strong>50</strong>.</p> <p>This API allows a time span of <strong>30</strong> days.</p>
- **`opera-property-ops-pp-cli comp-accounting-journal get-comp-posting-journal`** - You can use this API to get Comp Accounting Journal. <p><strong>OperationId:</strong>getCompPostingJournal</p> <p>The maximum allowable limit for this API is <strong>50</strong>.</p> <p>This API allows a time span of <strong>30</strong> days.</p>

### comp-routing-instructions

Manage comp routing instructions

- **`opera-property-ops-pp-cli comp-routing-instructions get`** - You can use this API to get Comp Routing Instructions. <p><strong>OperationId:</strong>getCompRoutingInstructions</p> <p>This API allows a time span of <strong>30</strong> days.</p>

### comp-trx-authorizers

Manage comp trx authorizers

- **`opera-property-ops-pp-cli comp-trx-authorizers get`** - You can use this API to get Comp Trx Authorizers. <p><strong>OperationId:</strong>getCompTrxAuthorizers</p>

### companies

Manage companies

- **`opera-property-ops-pp-cli companies get-company-profile`** - Use this to retrieve a specific Company, Travel Agent, Group or Source profile. You must know the corporate ID of the profile for the request API. <p><strong>OperationId:</strong>getCompanyProfile</p>
- **`opera-property-ops-pp-cli companies post-company-profile`** - When a profile doesn't already exist for a guest, use this to create a new profile.  The response will provide the newly created profile's OPERA ID. There are many fields in postProfile defined by ListOfValues; ensure you have reviewed ListOfValues APIs in order successfully to use postProfile. <p><strong>OperationId:</strong>postCompanyProfile</p>

### conditions

Manage conditions

- **`opera-property-ops-pp-cli conditions get-room`** - This API will allow you to get a list of rooms that have a condition set. <p><strong>OperationId:</strong>getRoomConditions</p>
- **`opera-property-ops-pp-cli conditions set-room`** - This API will allow you to set, change, or delete a condition on rooms. A condition is used to designate rooms that are available for show, set aside for special housekeeping attention, or are to be treated differently for any other reason. <p><strong>OperationId:</strong>setRoomCondition</p>

### contract-defaults

Manage contract defaults

- **`opera-property-ops-pp-cli contract-defaults put`** - Use this API to set the contract defaults. <p><strong>OperationId:</strong>putContractDefaults</p>

### covers

Manage covers

- **`opera-property-ops-pp-cli covers change-transaction`** - You can use this API to change Trx Covers. <p><strong>OperationId:</strong>changeTransactionCovers</p>
- **`opera-property-ops-pp-cli covers get-transaction`** - You can use this API to get Trx Covers. <p><strong>OperationId:</strong>getTransactionCovers</p>

### credit-bill

Manage credit bill

- **`opera-property-ops-pp-cli credit-bill post`** - You can use this API to create Credit Bill. <p><strong>OperationId:</strong>postCreditBill</p>
- **`opera-property-ops-pp-cli credit-bill validate`** - You can use this API to validate credit Bill. <p><strong>OperationId:</strong>validateCreditBill</p>

### credit-limits-overage-payments

Manage credit limits overage payments

- **`opera-property-ops-pp-cli credit-limits-overage-payments get-credit-limit-overage-payments`** - You can use this API to get Credit Limits Overage Payments. <p><strong>OperationId:</strong>getCreditLimitOveragePayments</p>
- **`opera-property-ops-pp-cli credit-limits-overage-payments post-credit-limit-overage-payments`** - You can use this API to create Credit Limit Overage Payments. <p><strong>OperationId:</strong>postCreditLimitOveragePayments</p>

### creditcard-transaction

Manage creditcard transaction

- **`opera-property-ops-pp-cli creditcard-transaction register-vault-transaction`** - You can use this API to create vault transaction. <p><strong>OperationId:</strong>registerVaultTransaction</p>

### creditcardsurcharge

Manage creditcardsurcharge

- **`opera-property-ops-pp-cli creditcardsurcharge get-ccsurcharge-info`** - You can use this API to get CC Surcharge Information. <p><strong>OperationId:</strong>getCCSurchargeInfo</p>

### daily-docket

Manage daily docket

- **`opera-property-ops-pp-cli daily-docket delete`** - Use this API to delete a Daily Docket. <p><strong>OperationId:</strong>deleteDailyDocket</p>
- **`opera-property-ops-pp-cli daily-docket get`** - Use this API to fetch Daily Dockets. <p><strong>OperationId:</strong>getDailyDocket</p>
- **`opera-property-ops-pp-cli daily-docket post`** - Use this API to create a Daily Docket. <p><strong>OperationId:</strong>postDailyDocket</p>
- **`opera-property-ops-pp-cli daily-docket put`** - Use this API to change Daily Docket. <p><strong>OperationId:</strong>putDailyDocket</p>

### default-block-code

Manage default block code

- **`opera-property-ops-pp-cli default-block-code get`** - Use this API to retrieve a default block code based on template. <p><strong>OperationId:</strong>getDefaultBlockCode</p>
- **`opera-property-ops-pp-cli default-block-code post`** - Use this API to create the default block code for multiple blocks based on the pattern for the Block Code Template OPERA Control.<p><strong>OperationId:</strong>postDefaultBlockCode</p>

### delete-suspended-stays

Manage delete suspended stays

- **`opera-property-ops-pp-cli delete-suspended-stays delete_suspended_stays`** - This API can be used to delete multiple suspended stay records based on the available criteria. <p><strong>OperationId:</strong>deleteSuspendedStays</p>
- **`opera-property-ops-pp-cli delete-suspended-stays get-suspended-stays-delete`** - Use this to check whether the request sent has been processed. <p><strong>OperationId:</strong>getSuspendedStaysDelete</p>
- **`opera-property-ops-pp-cli delete-suspended-stays get-suspended-stays-delete-status`** - Use the API to retrieve the status of the delete suspended stays process job associated with the unique request ID obtained from the 'Location' header in the deleteSuspendedStays API response. <p><strong>OperationId:</strong>getSuspendedStaysDeleteStatus</p>

### deposit-folio

Manage deposit folio

- **`opera-property-ops-pp-cli deposit-folio get`** - You can use this API to get Deposit Folio. <p><strong>OperationId:</strong>getDepositFolio</p>

### deposit-transactions

Manage deposit transactions

- **`opera-property-ops-pp-cli deposit-transactions get-deposit-folio-transaction-details`** - You can use this API to get Deposit Folio Transaction Details. <p><strong>OperationId:</strong>getDepositFolioTransactionDetails</p>

### depositfolios

Manage depositfolios

- **`opera-property-ops-pp-cli depositfolios validate-deposit-folio`** - You can use this API to validate Deposit Folio. <p><strong>OperationId:</strong>validateDepositFolio</p>

### display-sets

Manage display sets

- **`opera-property-ops-pp-cli display-sets delete`** - Use this API to delete Display Sets. <p><strong>OperationId:</strong>deleteDisplaySets</p>
- **`opera-property-ops-pp-cli display-sets get`** - Use this API to get Display Sets. <p><strong>OperationId:</strong>getDisplaySets</p>
- **`opera-property-ops-pp-cli display-sets post`** - Use this API to create Display Sets. <p><strong>OperationId:</strong>postDisplaySets</p>
- **`opera-property-ops-pp-cli display-sets put`** - Use this API to update Display Sets. <p><strong>OperationId:</strong>putDisplaySets</p>

### duplicate-external-subscriptions

Manage duplicate external subscriptions

- **`opera-property-ops-pp-cli duplicate-external-subscriptions get`** - Fetch profile subscriptions where the same OPERA Cloud profile is linked to multiple external profiles, within the same external system. <p><strong>OperationId:</strong>getDuplicateExternalSubscriptions</p> <p>The maximum allowable limit for this API is <strong>200</strong>.</p>

### duplicate-operasubscriptions

Manage duplicate operasubscriptions

- **`opera-property-ops-pp-cli duplicate-operasubscriptions get`** - Fetch subscriptions where an external profile within a particular external system is linked to multiple OPERA Cloud profiles. <p><strong>OperationId:</strong>getDuplicateOPERASubscriptions</p> <p>The maximum allowable limit for this API is <strong>200</strong>.</p>

### ecertificates

Manage ecertificates

- **`opera-property-ops-pp-cli ecertificates consume`** - Use this API to consume (use) an E-Certificate.  <p><strong>OperationId:</strong>consumeECertificate</p>
- **`opera-property-ops-pp-cli ecertificates delete`** - This API allows you to delete an eCertificates which exist on a profile in OPERA Cloud. <p><strong>OperationId:</strong>deleteECertificate</p>
- **`opera-property-ops-pp-cli ecertificates get`** - This API allows you to retrieve eCertificates which exist on a profile in OPERA Cloud. <p><strong>OperationId:</strong>getECertificates</p>
- **`opera-property-ops-pp-cli ecertificates post`** - This API allows you to create a new eCertificates onto a profile in OPERA Cloud. <p><strong>OperationId:</strong>postECertificate</p>

### enrollments

Manage enrollments

- **`opera-property-ops-pp-cli enrollments post`** - Use this API when you have a guest profile and you want to enroll that guest profile into a membership program in an external system. <p><strong>OperationId:</strong>postEnrollment</p>

### event-resource

Manage event resource

- **`opera-property-ops-pp-cli event-resource change-by-menu`** - Use this API to update the Event Resources by specifying the block ID, and event ID in the request. <p><strong>OperationId:</strong>changeEventResourceByMenu</p>

### eventcalendar

Manage eventcalendar

- **`opera-property-ops-pp-cli eventcalendar get-event-calendar-multiple-hotel-ids`** - You will be able to retrieve all events on the calendar for a specified property.  Narrow the results down by using the available parameters, such as Event Status, Event eventStartDate date, Location, Number of Attendees and so on. <p><strong>OperationId:</strong>getEventCalendarMultipleHotelIds</p> <p>This API allows a time span of <strong>21</strong> days.</p>

### events

Manage events

- **`opera-property-ops-pp-cli events delete-multiple`** - This API will delete multiple existing events <p><strong>OperationId:</strong>deleteMultipleEvents</p>
- **`opera-property-ops-pp-cli events get-multiple-hotels`** - This API fetches catering events for multiple hotels, based on search criteria such as dates, linked block, status, function space, and more. The data returned in the result contains, event type, description, dates and times, attendees, function space, setup style and more. <p><strong>OperationId:</strong>getEventsMultipleHotels</p> <p>The maximum allowable limit for this API is <strong>200</strong>.</p> <p>This API allows a time span of <strong>90</strong> days.</p>
- **`opera-property-ops-pp-cli events post`** - You can use this API to create an Event. <p><strong>OperationId:</strong>postEvents</p>

### events-resources

Manage events resources

- **`opera-property-ops-pp-cli events-resources change-by-chain`** - Update the details of an existing event resource on an event in OPERA Cloud. <p><strong>OperationId:</strong>changeEventsResourcesByChain</p>

### external-room-keys

Manage external room keys

- **`opera-property-ops-pp-cli external-room-keys post`** - API that manages requests for Door Lock Room Keys. This operation is used by OPERA Cloud PMS connected to external Door Lock Systems systems via Outbound Systems configuration: 

<strong>OPERA Cloud utilizes this operation </strong>

- to request new or additional room keys - e.g. when guest checks in, or additional keys post check in.

- to request to activate new keys after check on e.g. when a room key has been lost for a room.

- to request a room key which is not related to a guest reservation but valid for a defined time - (for show rooms, repair) - One Shot Key.

- to request to re-encode a key whereby other keys for this room remain active.

- to request to read a key data from a room key and display it to the user in the PMS.

- to request to modify existing key data - upon room move or change of departure date. (online key systems only!!)

- to request to remove / delete a room key from a room on. Usually sent with check out of a reservation.

Use this API to post a room key action to the active Door Lock System.

<strong>Notes on keyType values:</strong>

<strong>keyType = New

keyType = Lost </strong>

It is expected that all previous active keys for the room will become invalid.

It is expected that partner system handles multiple keys being active in case numberOfKeys is >1.

<strong>keyType = Duplicate

keyType = ReEncode</strong>

It is expected that existing active keys for this room remain active.

<strong>keyType = OneShot</strong>

It is expected that the room key is only valid for a room for specific time (for maintenance or Show room).

It is never related to a reservation.

<strong>keyType = Read</strong> A request to the Key Card system to read Key Card information from requested Key Encoder/reader.

The Key Read functionality is of pure informational purpose. None of the received information is stored or processed in the PMS, and it is only for display to the user.

<strong>keyType = Remove</strong>

It is expected that with this request all active keys for a room or reservation will become inactive or invalid so they will not be able to open the room after defined validityEnd time.

<strong>Additional KeyType actions used by Online Door Lock Systems:</strong>

<strong>Online Key card Systems</strong> are systems which do not write guest data to the room key directly but do store guest data internally and send the information to the related door lock.

<strong>keyType = ModifyStay</strong>

For Online Door Lock Systems - Request to adjust Room key data when guest changes length of stay (validityEnd)

<strong>keyType = RoomMove</strong>

For Online Door Lock Systems - adjust Room key data when guest performs room move. 

<p><strong>OperationId:</strong> postExternalRoomKeys</p>

### external-systems

Manage external systems


### fba-reimbursements

Manage fba reimbursements

- **`opera-property-ops-pp-cli fba-reimbursements post`** - You can use this API to create FBA Reimbursement. <p><strong>OperationId:</strong>postFBAReimbursement</p>

### fba-settlements

Manage fba settlements

- **`opera-property-ops-pp-cli fba-settlements post`** - You can use this API to create FBA Settlement. <p><strong>OperationId:</strong>postFBASettlement</p>

### financial-postings

Manage financial postings

- **`opera-property-ops-pp-cli financial-postings get`** - You can use this API to get Financial postings. <p><strong>OperationId:</strong>getFinancialPostings</p> <p>The maximum allowable limit for this API is <strong>50</strong>.</p> <p>This API allows a time span of <strong>30</strong> days.</p>

### financial-postings-net-vat

Manage financial postings net vat

- **`opera-property-ops-pp-cli financial-postings-net-vat get`** - You can use this API to get Financial postings with Net and Vat breakdown. <p><strong>OperationId:</strong>financialPostingsNetVat</p> <p>The maximum allowable limit for this API is <strong>50</strong>.</p> <p>This API allows a time span of <strong>30</strong> days.</p>

### fiscal-commands

Manage fiscal commands

- **`opera-property-ops-pp-cli fiscal-commands post-invoice`** - You can use this API to create Fiscal Invoice. <p><strong>OperationId:</strong>postFiscalCommandInvoice</p>

### fiscal-folio-response

Manage fiscal folio response

- **`opera-property-ops-pp-cli fiscal-folio-response get-fiscal-folio-activity`** - You can use this API to get the fiscal folio activity details for a folio. <p><strong>OperationId:</strong>getFiscalFolioActivity</p>
- **`opera-property-ops-pp-cli fiscal-folio-response get-fiscal-folio-activity-details`** - You can use this API to get the fiscal folio activity response details for a folio. <p><strong>OperationId:</strong>getFiscalFolioActivityDetails</p>

### fiscal-folios

Manage fiscal folios

- **`opera-property-ops-pp-cli fiscal-folios generate`** - You can use this API to create Fiscal Information Folio. <p><strong>OperationId:</strong>generateFiscalFolio</p>

### fiscal-printing

Manage fiscal printing

- **`opera-property-ops-pp-cli fiscal-printing get-validate-details`** - You can use this API to get Fiscal Printing Details. <p><strong>OperationId:</strong>getValidateFiscalPrintingDetails</p>

### fiscal-supporting-documents

Manage fiscal supporting documents

- **`opera-property-ops-pp-cli fiscal-supporting-documents get`** - This API is used to get the list of supporting documents for the reservations. <p><strong>OperationId:</strong>getSupportingDocuments</p> <p>The maximum allowable limit for this API is <strong>20</strong>.</p>
- **`opera-property-ops-pp-cli fiscal-supporting-documents resend-supporting-document`** - This API is used to resend the failed supporting documents. <p><strong>OperationId:</strong>resendSupportingDocument</p>

### floor-plans

Manage floor plans

- **`opera-property-ops-pp-cli floor-plans get`** - Use this API to get Floor Plans for a property. Floor Plans provide a graphical layout of floors, rooms, and other physical features such as stairways, HVAC closets, elevators, and more <p><strong>OperationId:</strong>getFloorPlans</p>

### folio

Manage folio


### folio-history

Manage folio history

- **`opera-property-ops-pp-cli folio-history get`** - You can use this API to get folio history for a reservation. <p><strong>OperationId:</strong>getFolioHistory</p>

### folio-printers

Manage folio printers

- **`opera-property-ops-pp-cli folio-printers get`** - You can use this API to get folio printers. <p><strong>OperationId:</strong>getFolioPrinters</p>

### folio-type-names

Manage folio type names

- **`opera-property-ops-pp-cli folio-type-names get`** - You can use this API to get Folio Type Name. <p><strong>OperationId:</strong>getFolioTypeName</p>

### folio-types

Manage folio types

- **`opera-property-ops-pp-cli folio-types get`** - You can use this API to get Folio Types. <p><strong>OperationId:</strong>getFolioTypes</p>

### folios

Manage folios


### forecast-task-schedules

Manage forecast task schedules

- **`opera-property-ops-pp-cli forecast-task-schedules get-facility-forecast`** - This API will allow you to get facility forecast for Housekeeping attendants and tasks for a current or future start date . <p><strong>OperationId:</strong>getFacilityForecast</p> <p>This API allows a time span of <strong>30</strong> days.</p>

### foreign-currency

Manage foreign currency

- **`opera-property-ops-pp-cli foreign-currency calculate`** - This API will allow you to Calculate Foreign Currency exchange. <p><strong>OperationId:</strong>calculateForeignCurrency</p>

### foreign-currency-exchange

Manage foreign currency exchange

- **`opera-property-ops-pp-cli foreign-currency-exchange post`** - You can use this API to Create Foreign Currency Exchange. <p><strong>OperationId:</strong>postForeignCurrencyExchange</p>

### front-office-statistics

Manage front office statistics

- **`opera-property-ops-pp-cli front-office-statistics get`** - Use this API to return front office statistics for a specific hotel based on search criteria such as statisticsCode, hotelId, date, parameterNames, parameterValues, room Classes. <p><strong>OperationId:</strong>getFrontOfficeStatistics</p>

### front-office-statistics-range

Manage front office statistics range

- **`opera-property-ops-pp-cli front-office-statistics-range get-front-office-statistics-with-date-range`** - This API is useful to retrieve statistics regarding front office operations <p><strong>OperationId:</strong>getFrontOfficeStatisticsWithDateRange</p> <p>This API allows a time span of <strong>7</strong> days.</p>

### fulfillment-activity-logs

Manage fulfillment activity logs

- **`opera-property-ops-pp-cli fulfillment-activity-logs get`** - You can use this API to get the fullfillment activity log. <p><strong>OperationId:</strong>getFulfillmentActivityLog</p> <p>This API allows a time span of <strong>180</strong> days.</p>

### guests

Manage guests

- **`opera-property-ops-pp-cli guests get-profile`** - Use this API to retrieve all data stored for a guest Profile, such as their address, phone number, preferences. You must already know the guests Profile ID. If you don't know the profile ID, first use the API getGuests to find the profile ID. <p><strong>OperationId:</strong>getGuestProfile</p>
- **`opera-property-ops-pp-cli guests post-profile`** - When a profile doesn't already exist for a guest, use this to create a new profile.  The response will provide the newly created profile's OPERA ID. There are many fields in postProfile defined by ListOfValues; ensure you have reviewed ListOfValues APIs in order successfully to use postProfile. <p><strong>OperationId:</strong>postGuestProfile</p>

### hotels

Manage hotels


### house-keeping-statistics

Manage house keeping statistics

- **`opera-property-ops-pp-cli house-keeping-statistics get-task-sheet-statistics`** - This Api will get the housekeeping statistics for your property. <p><strong>OperationId:</strong>getTaskSheetStatistics</p>

### house-keeping-tasks

Manage house keeping tasks

- **`opera-property-ops-pp-cli house-keeping-tasks delete-sheets`** - Use this API to delete all task sheets for an existing task sheet set for a specific property. Task Sheet Sets can be used to break out the rooms to be cleaned by the housekeeping attendants.<p><strong>OperationId:</strong>deleteHouseKeepingTaskSheets</p>

### house-keepingtasks

Manage house keepingtasks

- **`opera-property-ops-pp-cli house-keepingtasks get-house-keeping-tasks`** - This API will allow you to get the existing task sheets. <p><strong>OperationId:</strong>getHouseKeepingTasks</p>

### housekeeping-discrepancies

Manage housekeeping discrepancies

- **`opera-property-ops-pp-cli housekeeping-discrepancies get`** - Use this API to return the current housekeeping discrepant rooms for a specific property based on search parameters such as roomDiscrepancyStatus, roomClass, floor, dueOut, etc. These are rooms where the housekeeping status does not match the front office status.<p><strong>OperationId:</strong>getHousekeepingDiscrepancies</p>

### housekeeping-overview

Manage housekeeping overview

- **`opera-property-ops-pp-cli housekeeping-overview get`** - Use this API to return the status of rooms for a specific property based on search criteria such as hotelId, limit, housekeepingRoomStatus, frontOfficeRoomStatus, roomAssignmentStatus, roomType, roomFeatures. The results will give you a list of rooms, and their current housekeeping details.  You could then go ahead and update any of these rooms by using postOutOfOrderRoom for example. <p><strong>OperationId:</strong>getHousekeepingOverview</p>

### hurdles

Manage hurdles

- **`opera-property-ops-pp-cli hurdles get-multi-prop-rates`** - This API allows to fetch multiple properties existing Hurdle Rates. <p><strong>OperationId:</strong>getHurdleRates</p>

### interfaces

Manage interfaces


### inventory

Manage inventory

- **`opera-property-ops-pp-cli inventory put`** - Use this API to borrow inventory from the block or house when you encounter an insufficient number of rooms for block a reservation. <p><strong>OperationId:</strong>putInventory</p>

### inventory-released

Manage inventory released

- **`opera-property-ops-pp-cli inventory-released put-released-inventory`** - Use this API to return the previously borrowed inventory on the block back to the original source from which it was borrowed. The original source can be a room type or house inventory, as indicated in the request. <p><strong>OperationId:</strong>putReleasedInventory</p>

### inventory-statistics

Manage inventory statistics

- **`opera-property-ops-pp-cli inventory-statistics get-async`** - This API returns inventory statistics for a hotel by given dates in the startInventoryStatisticsProcess API request. You can get the value of the summaryId with the getInventoryStatisticsProcessStatus API response (under header location). <p><strong>OperationId:</strong>getInventoryStatisticsAsync</p>
- **`opera-property-ops-pp-cli inventory-statistics get-process-status`** - Use this API to check whether the statistics of the hotel's inventory statistics is ready yet. You can get value of summaryId with startInventoryStatisticsProcess API response (under header location). <p><strong>OperationId:</strong>getInventoryStatisticsProcessStatus</p>
- **`opera-property-ops-pp-cli inventory-statistics start-process`** - Use this API to start the process to get a hotel's inventory statistics for a given date range. The maximum limit of the date range is 365 days with a single request, but the recommendation is to use a date range proportionate to the size of the hotel. Returns a header parameter Location that can be used in the getInventoryStatisticsProcessStatus operation.<p><strong>OperationId:</strong>startInventoryStatisticsProcess</p>

### inventory-to-borrow

Manage inventory to borrow

- **`opera-property-ops-pp-cli inventory-to-borrow get`** - Use this API to retrieve borrowable inventory for the requested dates when encountering an insufficient number of rooms in a block  for a specific room type, or for overall inventory. This operations would usually be used when attempting to pick up a reservation against a block, and the block inventory does not have enough rooms left to support the reservation pick up. <p><strong>OperationId:</strong>getInventoryToBorrow</p> <p>This API allows a time span of <strong>30</strong> days.</p>

### invoice-payments

Manage invoice payments

- **`opera-property-ops-pp-cli invoice-payments get-invoices-payments`** - Use this API to get payment data for account receivable invoices. <p><strong>OperationId:</strong>getInvoicesPayments</p> <p>The maximum allowable limit for this API is <strong>50</strong>.</p>

### invoice-postings

Manage invoice postings

- **`opera-property-ops-pp-cli invoice-postings get`** - Use this API to get account receivable postings. <p><strong>OperationId:</strong>getInvoicePostings</p> <p>This API allows a time span of <strong>30</strong> days.</p>

### invoices

Manage invoices

- **`opera-property-ops-pp-cli invoices put`** - Use this API to close ("freeze") one or more selected invoices at any point after they have been created. When an invoice has been closed, no new postings to the invoice can be made, transaction reference or supplemental information can be edited, or adjustments to transaction codes can be made. However, payments can be posted to an invoice after it has been closed. <p><strong>OperationId:</strong>putInvoices</p>

### invoices-account

Manage invoices account

- **`opera-property-ops-pp-cli invoices-account put-arinvoices-account`** - Use this API to update existing AR invoice for a given profile and/or a reservation. <p><strong>OperationId:</strong>putARInvoicesAccount</p>

### issue-other-awards

Manage issue other awards

- **`opera-property-ops-pp-cli issue-other-awards issue_other_awards`** - This API will allow you to issue OTHER type award based on membership id or membership type and membership card number <p><strong>OperationId:</strong>issueOtherAwards</p>

### key-interfaces

Manage key interfaces

- **`opera-property-ops-pp-cli key-interfaces get-room-details`** - You can use thie API to get key encoder interface configuration details. <p><strong>OperationId:</strong>getRoomKeyInterfaceDetails</p>

### listofvalues

Manage listofvalues

- **`opera-property-ops-pp-cli listofvalues get-currencies`** - Operation to fetch all currencies that are valid in the Environment. <p><strong>OperationId:</strong>getShells</p>

### maintenances

Manage maintenances

- **`opera-property-ops-pp-cli maintenances delete-room`** - Use this API to delete maintenances from rooms. <p><strong>OperationId:</strong>deleteRoomMaintenance</p>

### membership-claims

Manage membership claims

- **`opera-property-ops-pp-cli membership-claims change`** - Change membership claim details based on the claim number and instructions provided in the request. <p><strong>OperationId:</strong>changeMembershipClaim</p>
- **`opera-property-ops-pp-cli membership-claims get`** - Get membership claim details based on the claim number and instructions provided in the request. <p><strong>OperationId:</strong>getMembershipClaim</p>
- **`opera-property-ops-pp-cli membership-claims get-all`** - Retrieve available membership claims without specifying the membership ID. <p><strong>OperationId:</strong>getAllMembershipClaims</p> <p>This API allows a time span of <strong>90</strong> days.</p>
- **`opera-property-ops-pp-cli membership-claims post`** - This will create membership claim details based on the claim number and instructions provided in the request. <p><strong>OperationId:</strong>postMembershipClaim</p>

### membership-points

Manage membership points

- **`opera-property-ops-pp-cli membership-points calculate`** - Start Membership Points Calculation process <p><strong>OperationId:</strong>calculateMembershipPoints</p>

### membership-points-exceptions

Manage membership points exceptions

- **`opera-property-ops-pp-cli membership-points-exceptions get`** - Use this API to get membership points exceptions.<p><strong>OperationId:</strong>getMembershipPointsExceptions</p><br>The maximum date Range supported between arrival and departure date is 90 days.
- **`opera-property-ops-pp-cli membership-points-exceptions put`** - Use this API to update membership points exceptions.<p><strong>OperationId:</strong>putMembershipPointsExceptions</p>

### membership-reservation-activity

Manage membership reservation activity

- **`opera-property-ops-pp-cli membership-reservation-activity get`** - This API is useful to retrieve membership reservation activity for the day(ExpectedArrival, ExpectedDepartures, InHouse, Projected Room Revenue) <p><strong>OperationId:</strong>getMembershipReservationActivity</p>

### membership-tier-projections

Manage membership tier projections

- **`opera-property-ops-pp-cli membership-tier-projections get`** - Retrieve a list of membership Tier Projection such as upgrades and downgrades. <p><strong>OperationId:</strong>getMembershipTierProjections</p> <p>The maximum allowable limit for this API is <strong>200</strong>.</p>

### membership-transactions

Manage membership transactions

- **`opera-property-ops-pp-cli membership-transactions get`** - Retrieve membership transactions. <p><strong>OperationId:</strong>getMembershipTransaction</p>

### memberships

Manage memberships


### memberships-card

Manage memberships card


### move-task-rooms

Manage move task rooms

- **`opera-property-ops-pp-cli move-task-rooms move_task_rooms`** - This API will allow you to Move the tasksheet rooms. <p><strong>OperationId:</strong>moveTaskRooms</p>

### old-balances

Manage old balances

- **`opera-property-ops-pp-cli old-balances post-arold-balances`** - Use this API to add old balances from external accounting systems into OPERA Accounts Receivable. <p><strong>OperationId:</strong>postAROldBalances</p>

### opera-cloud-accounts-hotels

Manage hotels


### opera-cloud-accounts-services

Manage services

- **`opera-property-ops-pp-cli opera-cloud-accounts-services ping-accounts-receivable`** - Use this API to check account receivable service status. <p><strong>OperationId:</strong>pingAccountsReceivableService</p>

### opera-cloud-back-hotels

Manage hotels


### opera-cloud-back-services

Manage services

- **`opera-property-ops-pp-cli opera-cloud-back-services ping-back-office-operations`** - Use this API to Ping back office operations service. <p><strong>OperationId:</strong>pingBackOfficeOperationsService</p>

### opera-cloud-block-hotels

Manage hotels


### opera-cloud-block-services

Manage services

- **`opera-property-ops-pp-cli opera-cloud-block-services ping-block`** - Use this API to ping and retrieve block service status. <p><strong>OperationId:</strong>pingBlockService</p>
- **`opera-property-ops-pp-cli opera-cloud-block-services ping-block-external-status`** - Use this API to facilitate ping the Block service. <p><strong>OperationId:</strong>pingBlockExternalServiceStatus</p>
- **`opera-property-ops-pp-cli opera-cloud-block-services ping-block-stats`** - Use this API to retrieve block stats service status. <p><strong>OperationId:</strong>pingBlockStatsService</p>

### opera-cloud-cashiering-external-systems

Manage external systems


### opera-cloud-cashiering-financial-postings-net-vat

Manage financial postings net vat

- **`opera-property-ops-pp-cli opera-cloud-cashiering-financial-postings-net-vat get-financial-postings-async`** - This API returns response for the process initiated with startFinancialPostingsAsync. You can get the value of statusId with getFinancialPostingsProcessStatusAsync API response (under header location). <p><strong>OperationId:</strong>getFinancialPostingsAsync</p>
- **`opera-property-ops-pp-cli opera-cloud-cashiering-financial-postings-net-vat get-financial-postings-process-status-async`** - Use this to check whether the response is ready yet. You can get  the value of statusId with startFinancialPostingsAsync API response (under header location). <p><strong>OperationId:</strong>getFinancialPostingsProcessStatusAsync</p>
- **`opera-property-ops-pp-cli opera-cloud-cashiering-financial-postings-net-vat start-financial-postings-async`** - You can use this API to get Financial postings with Net and Vat breakdown. <p><strong>OperationId:</strong>startFinancialPostingsAsync</p> <p>This API allows a time span of <strong>15</strong> days.</p>

### opera-cloud-cashiering-profiles

Manage profiles


### opera-cloud-cashiering-services

Manage services

- **`opera-property-ops-pp-cli opera-cloud-cashiering-services ping-cashiering`** - You can use this API to Status check of cashiering services. <p><strong>OperationId:</strong>pingCashieringService</p>

### opera-cloud-channel-hotels

Manage hotels

- **`opera-property-ops-pp-cli opera-cloud-channel-hotels copy-total-pricing-elements`** - Use this API to copy global distribution system's fee and tax configurations from one hotel to another hotel within same chain/tenant <p><strong>OperationId:</strong>copyTotalPricingElements</p>
- **`opera-property-ops-pp-cli opera-cloud-channel-hotels delete-total-pricing-elements`** - Use this API to delete global distribution channels tax and fee configurations. <p><strong>OperationId:</strong>deleteTotalPricingElements</p>
- **`opera-property-ops-pp-cli opera-cloud-channel-hotels post-total-pricing-elements`** - Use this API to add global distribution channels tax and fee configurations. <p><strong>OperationId:</strong>postTotalPricingElements</p>
- **`opera-property-ops-pp-cli opera-cloud-channel-hotels put-total-pricing-elements`** - Use this API to update global distribution channels tax and fee configurations <p><strong>OperationId:</strong>putTotalPricingElements</p>

### opera-cloud-channel-services

Manage services

- **`opera-property-ops-pp-cli opera-cloud-channel-services ping-channel`** - This API retrieves channel service version. <p><strong>OperationId:</strong>pingChannelService</p>

### opera-cloud-customer-external-systems

Manage external systems


### opera-cloud-customer-hotels

Manage hotels


### opera-cloud-customer-profiles

The Profile APIs allow you to view, create, update, and delete profiles in OPERA Cloud. Each time a new profile in created in OPERA Cloud, a profileID is assigned.  Use this profileID to retrieve and update details relating to that profile.   The resource 'Companies' includes group, source, company and travel agent profile types.   The resource 'Guests' includes individual and contact profile types.

- **`opera-property-ops-pp-cli opera-cloud-customer-profiles check-type`** - This API validates/checks allowed actions, the existence of attached records and/or indicators of a profile. <p><strong>OperationId:</strong>checkProfileType</p>
- **`opera-property-ops-pp-cli opera-cloud-customer-profiles delete`** - Use this to anonymize a guest or contact profile in OPERA. <p><strong>OperationId:</strong>deleteProfile</p>
- **`opera-property-ops-pp-cli opera-cloud-customer-profiles get`** - Use this API when you want to search for a profile. The response will include a list of profiles that exist in OPERA, based on your search criteria.  For example, you want to see if  a profile for Mr David Smith exists - you can search by various criteria, such as first, last name, email.  The response will include a list of any profiles that exist for Mr Davis Smith.  If a profile matches the criteria, and you want to get more details of that profile, proceed to use getProfile with the profileID in the request. In the response TotalResults=1000 means, it returns maximum 1000 matching records even matching records can be equal to or greater than 1000. To get more accurate results, provide more search criteria. <p><strong>OperationId:</strong>getProfiles</p> <p>The maximum allowable limit for this API is <strong>200</strong>.</p>
- **`opera-property-ops-pp-cli opera-cloud-customer-profiles get-activity-log`** - Use this API to fetch the activity log for a specific profile.  This will allow you to see the changes that have occurred on this profile. <p><strong>OperationId:</strong>getProfileActivityLog</p> <p>The maximum allowable limit for this API is <strong>200</strong>.</p>
- **`opera-property-ops-pp-cli opera-cloud-customer-profiles get-matches`** - This API will provide a list of potential profiles matching the given criteria. <p><strong>OperationId:</strong>getProfileMatches</p>
- **`opera-property-ops-pp-cli opera-cloud-customer-profiles get-profileid`** - You would use this to retrieve any type of profile, whether it is a company, travel agent, individual, source or group <p><strong>OperationId:</strong>getProfile</p>
- **`opera-property-ops-pp-cli opera-cloud-customer-profiles get-staged-matches`** - This API provides a list of potential profiles matching the given stage profile. <p><strong>OperationId:</strong>getStagedProfileMatches</p>
- **`opera-property-ops-pp-cli opera-cloud-customer-profiles post`** - When a profile doesn't already exist for a guest, use this to create a new profile. The response will provide the newly created profile's OPERA ID. There are many fields in postProfile defined by ListOfValues; ensure you have reviewed ListOfValues APIs in order successfully to use postProfile. <p><strong>OperationId:</strong>postProfile</p>
- **`opera-property-ops-pp-cli opera-cloud-customer-profiles put`** - Use this to update a guests details on their profile.  You will need to know the OPERA Profile ID to use this API, and you will also need to know the List of Values for profile fields, such as AddressType, PhoneType, Title.  <p><strong>OperationId:</strong>putProfile</p>

### opera-cloud-customer-services

Manage services

- **`opera-property-ops-pp-cli opera-cloud-customer-services ping-membership`** - <p><strong>OperationId:</strong>pingMembershipService</p>
- **`opera-property-ops-pp-cli opera-cloud-customer-services ping-profile`** - <p><strong>OperationId:</strong>pingProfileService</p>
- **`opera-property-ops-pp-cli opera-cloud-customer-services ping-profile-external`** - <p><strong>OperationId:</strong>pingProfileExternalService</p>
- **`opera-property-ops-pp-cli opera-cloud-customer-services ping-profile-stats`** - <p><strong>OperationId:</strong>pingProfileStatsService</p>

### opera-cloud-datavaluemapping-external-systems

Manage external systems


### opera-cloud-datavaluemapping-services

Manage services

- **`opera-property-ops-pp-cli opera-cloud-datavaluemapping-services clear-default-value-cache`** - This API allows you to delete the default values cache <p><strong>OperationId:</strong>clearDefaultValueCache</p>
- **`opera-property-ops-pp-cli opera-cloud-datavaluemapping-services ping-data-value-mapping`** - ping Data Value Mapping Service <p><strong>OperationId:</strong>pingDataValueMappingService</p>

### opera-cloud-front-reservations

Manage reservations

- **`opera-property-ops-pp-cli opera-cloud-front-reservations assign-rooms-ai`** - This API runs AI Room Assignment and allocates rooms to incoming reservations. <p><strong>OperationId:</strong>assignRoomsAI</p>
- **`opera-property-ops-pp-cli opera-cloud-front-reservations auto-assign-room`** - This API can be used to assign the room automatically. <p><strong>OperationId:</strong>autoAssignRoom</p>
- **`opera-property-ops-pp-cli opera-cloud-front-reservations auto-un-assign-room`** - This API can be used to auto unassign a room. <p><strong>OperationId:</strong>autoUnAssignRoom</p>
- **`opera-property-ops-pp-cli opera-cloud-front-reservations get-aira-last-run-status`** - This API fetches the last run status of an Automated Intelligence Room Assignment. <p><strong>OperationId:</strong>getAiraLastRunStatus</p>
- **`opera-property-ops-pp-cli opera-cloud-front-reservations post-mass-advance-check-in`** - Use this API to perform a mass advance checkin for reservations. <p><strong>OperationId:</strong>postMassAdvanceCheckIn</p>
- **`opera-property-ops-pp-cli opera-cloud-front-reservations post-mass-check-in`** - Use this API to perform a mass Checkin for reservations. <p><strong>OperationId:</strong>postMassCheckIn</p>

### opera-cloud-front-services

Manage services

- **`opera-property-ops-pp-cli opera-cloud-front-services ping-commissions`** - Get the commissions service version <p><strong>OperationId:</strong>pingCommissionsService</p>
- **`opera-property-ops-pp-cli opera-cloud-front-services ping-fofstats`** - Ping FOF stats service <p><strong>OperationId:</strong>pingFOFStatsService</p>
- **`opera-property-ops-pp-cli opera-cloud-front-services ping-front-desk-operations`** - Ping front desk service <p><strong>OperationId:</strong>pingFrontDeskOperationsService</p>

### opera-cloud-front-source-reservations

Manage source reservations


### opera-cloud-housekeeping-reservations

Manage reservations


### opera-cloud-housekeeping-rooms

Manage rooms

- **`opera-property-ops-pp-cli opera-cloud-housekeeping-rooms complete-out-of-order`** - Use this API when one or more rooms are no longer Out Of Order, and can now be available for a guest to stay in.  Specify in the request what status the room(s) should be returned to, such as clean, Inspected, dirty or Pickup. <p><strong>OperationId:</strong>completeOutOfOrderRooms</p>
- **`opera-property-ops-pp-cli opera-cloud-housekeeping-rooms complete-out-of-service`** - Use this API when one or more rooms are no longer Out Of Service, and can now be available for a guest to stay in.  Specify in the request what status the room(s) should be returned to, such as clean, Inspected, dirty or Pickup. <p><strong>OperationId:</strong>completeOutOfServiceRooms</p>
- **`opera-property-ops-pp-cli opera-cloud-housekeeping-rooms get-maintenance`** - Use this API to get a list of rooms with maintenances. <p><strong>OperationId:</strong>getRoomMaintenance</p> <p>This API allows a time span of <strong>90</strong> days.</p>
- **`opera-property-ops-pp-cli opera-cloud-housekeeping-rooms get-out-of-order`** - Use this API to get a list of rooms for a hotel that are Out of Order.  You can narrow down your results with search criteria such as Room class, Room Type, date range. <p><strong>OperationId:</strong>getOutOfOrderRooms</p> <p>This API allows a time span of <strong>90</strong> days.</p>
- **`opera-property-ops-pp-cli opera-cloud-housekeeping-rooms get-out-of-service`** - Use this API to get a list of rooms for a hotel that are Out of Service.  You can narrow down your results with search criteria such as Room class, Room Type, date range. <p><strong>OperationId:</strong>getOutOfServiceRooms</p> <p>This API allows a time span of <strong>90</strong> days.</p>
- **`opera-property-ops-pp-cli opera-cloud-housekeeping-rooms post-maintenance`** - Use this API to create maintenances for rooms. <p><strong>OperationId:</strong>postRoomMaintenance</p>
- **`opera-property-ops-pp-cli opera-cloud-housekeeping-rooms post-out-of-order`** - This API allows you to initially set rooms to 'Out Of Order' housekeeping status and update existing outOfOrderRooms. <p><strong>OperationId:</strong>postOutOfOrderRooms</p>
- **`opera-property-ops-pp-cli opera-cloud-housekeeping-rooms post-out-of-service`** - This API allows you to initially set rooms to 'Out Of Service' housekeeping status and update existing outOfServiceRooms. <p><strong>OperationId:</strong>postOutOfServiceRooms</p>
- **`opera-property-ops-pp-cli opera-cloud-housekeeping-rooms put-cleaning-priority`** - This API will allow you to delete room cleaning priority. <p><strong>OperationId:</strong>putRoomCleaningPriority</p>
- **`opera-property-ops-pp-cli opera-cloud-housekeeping-rooms put-related-status`** - Use this API to update the housekeeping room status for multiple rooms.  Statuses typically include Inspected, Clean, Pickup or Dirty. <p><strong>OperationId:</strong>putRoomRelatedStatus</p>

### opera-cloud-housekeeping-service-requests

Manage service requests

- **`opera-property-ops-pp-cli opera-cloud-housekeeping-service-requests set-guest-housekeeping`** - This API allows you to Set the guest housekeeping service requests <p><strong>OperationId:</strong>setGuestHousekeepingServiceRequest</p>

### opera-cloud-housekeeping-services

Manage services

- **`opera-property-ops-pp-cli opera-cloud-housekeeping-services ping-house-keeping`** - This API allows you to ping the house keeping service. <p><strong>OperationId:</strong>pingHouseKeepingService</p>

### opera-cloud-integration-hotels

Manage hotels


### opera-cloud-inventory-hotels

Manage hotels


### opera-cloud-inventory-services

Manage services

- **`opera-property-ops-pp-cli opera-cloud-inventory-services ping-inventory`** - This API facilitates status check of inventory service <p><strong>OperationId:</strong>pingInventoryService</p>
- **`opera-property-ops-pp-cli opera-cloud-inventory-services pinginv-stats`** - Check inventory statistics service <p><strong>OperationId:</strong>pinginvStatsService</p>

### opera-cloud-leisure-hotels

Manage hotels


### opera-cloud-leisure-services

Manage services

- **`opera-property-ops-pp-cli opera-cloud-leisure-services ping-leisure-management`** - Service ping the Leisure Management Service. <p><strong>OperationId:</strong>pingLeisureManagementService</p>

### opera-cloud-price-availability

The Availability module provides APIs to fetch a properties room/rate availability, manage restrictions and hurdles.  Restrictions can be set for the entire property or for a rate category, rate code, room class or room type. <br /><br />Restrictions can also be set for a combination of these attributes, for example room class and rate code.  You can also fetch available guarantee policies for a property in this module.

- **`opera-property-ops-pp-cli opera-cloud-price-availability get-hotel-cro`** - This API fetches hotel availablity for multiple hotels, given dates, RatePlans, Rate Category, Rate Group, Membership Rates, Number of People. <p><strong>OperationId:</strong>getHotelAvailabilityCRO</p> <p>This API allows a time span of <strong>90</strong> days.</p>

### opera-cloud-price-hotels

Manage hotels

- **`opera-property-ops-pp-cli opera-cloud-price-hotels get`** - This API is to search hotels for the sales process. <p><strong>OperationId:</strong>getHotels</p>

### opera-cloud-price-services

Manage services

- **`opera-property-ops-pp-cli opera-cloud-price-services ping-availability`** - This API allows to retrieve the Availability Service version. <p><strong>OperationId:</strong>pingAvailabilityService</p>

### opera-cloud-rate-external-systems

Manage external systems


### opera-cloud-rate-hotels

Manage hotels


### opera-cloud-rate-profiles

Manage profiles


### opera-cloud-rate-services

Manage services

- **`opera-property-ops-pp-cli opera-cloud-rate-services ping-rate-plan`** - This API allows you to fetch Rate Plan Service version. <p><strong>OperationId:</strong>pingRatePlanService</p>

### opera-cloud-reservation-external-systems

Manage external systems


### opera-cloud-reservation-hotels

Manage hotels


### opera-cloud-reservation-profiles

Manage profiles


### opera-cloud-reservation-reservations

The REST APIs allow you to perform all actions related to reservations from creating a new reservation, to adding on sharers, updating packages, item inventory and even pre-checking in a reservation.

- **`opera-property-ops-pp-cli opera-cloud-reservation-reservations delete`** - This API will delete only an on hold (in-session) reservation.<p><strong>OperationId:</strong>deleteReservation</p>
- **`opera-property-ops-pp-cli opera-cloud-reservation-reservations delete-links-by-chain`** - Use this API to unlink a reservation from its currently associated reservation. <p><strong>OperationId:</strong>deleteReservationLinksByChain</p>
- **`opera-property-ops-pp-cli opera-cloud-reservation-reservations get`** - This API will allow a user to retrieve a list of reservations based on the search criteria specified in the request body. For example you can search for reservations using query parameters like first name, last name, arrival/departure date, external confirmation number. <p><strong>OperationId:</strong>getReservations</p>
- **`opera-property-ops-pp-cli opera-cloud-reservation-reservations get-indicators`** - Get Reservation indicators. <p><strong>OperationId:</strong>getReservationIndicators</p>
- **`opera-property-ops-pp-cli opera-cloud-reservation-reservations get-pace`** - Use this API to get Reservation pace. <p><strong>OperationId:</strong>getReservationPace</p>
- **`opera-property-ops-pp-cli opera-cloud-reservation-reservations get-statistics`** - Use this API to get Reservation Statistics. <p><strong>OperationId:</strong>getReservationStatistics</p> <p>This API allows a time span of <strong>90</strong> days.</p>
- **`opera-property-ops-pp-cli opera-cloud-reservation-reservations post-links-by-chain`** - This will allow you to link 1 or more reservations to an existing reservation.  <p><strong>OperationId:</strong>postReservationLinksByChain</p>

### opera-cloud-reservation-services

Manage services

- **`opera-property-ops-pp-cli opera-cloud-reservation-services ping-reservation`** - Get the reservation service version <p><strong>OperationId:</strong>pingReservationService</p>
- **`opera-property-ops-pp-cli opera-cloud-reservation-services ping-reservation-external`** - Get the version for Reservation External Service <p><strong>OperationId:</strong>pingReservationExternalService</p>
- **`opera-property-ops-pp-cli opera-cloud-reservation-services ping-rsvstats`** - Get version for RSV Stats service <p><strong>OperationId:</strong>pingRSVStatsService</p>

### opera-cloud-room-hotels

Manage hotels


### opera-cloud-room-profiles

Manage profiles


### opera-cloud-room-services

Manage services

- **`opera-property-ops-pp-cli opera-cloud-room-services ping-room-rotation`** - This API facilitates status check of room rotation service <p><strong>OperationId:</strong>pingRoomRotationService</p>

### opera-cloud-sales-blocks

Manage blocks


### opera-cloud-sales-hotels

Manage hotels


### opera-cloud-sales-services

Manage services

- **`opera-property-ops-pp-cli opera-cloud-sales-services ping-event-management`** - <p><strong>OperationId:</strong>pingEventManagementService</p>

### opportunity-events

Manage opportunity events

- **`opera-property-ops-pp-cli opportunity-events post`** - You can use this API to add Events for an Opportunity Block. <p><strong>OperationId:</strong>postOpportunityEvents</p>

### package-forecast-groups

Manage package forecast groups

- **`opera-property-ops-pp-cli package-forecast-groups delete-template`** - This API allows you to delete Package Forecast groups template. <p><strong>OperationId:</strong>deleteTemplatePackageForecastGroups</p>
- **`opera-property-ops-pp-cli package-forecast-groups get-template`** - This API allows you to fetch Package Forecast groups template. <p><strong>OperationId:</strong>getTemplatePackageForecastGroups</p>
- **`opera-property-ops-pp-cli package-forecast-groups post-template`** - This API allows you to create Package Forecast groups template. <p><strong>OperationId:</strong>postTemplatePackageForecastGroups</p>
- **`opera-property-ops-pp-cli package-forecast-groups put-template`** - This API allows you to update Package Forecast groups template. <p><strong>OperationId:</strong>putTemplatePackageForecastGroups</p>

### packages

Manage packages

- **`opera-property-ops-pp-cli packages copy`** - This API allows you to copy package codes(s) from one hotel to another. <p><strong>OperationId:</strong>copyPackages</p>
- **`opera-property-ops-pp-cli packages get`** - This API allows you to fetch packages for a hotel id. <p><strong>OperationId:</strong>getPackages</p> <p>This API allows a time span of <strong>365</strong> days.</p>

### passer-by-sale

Manage passer by sale

- **`opera-property-ops-pp-cli passer-by-sale post`** - You can use this API to create passer by sale. <p><strong>OperationId:</strong>postPasserBySale</p>

### payees

Manage payees


### policies

Manage policies


### posting-dates

Manage posting dates

- **`opera-property-ops-pp-cli posting-dates get-posting-summary`** - You can use this API to get posting Summary. <p><strong>OperationId:</strong>getPostingSummary</p>

### prepaid-cards

Manage prepaid cards

- **`opera-property-ops-pp-cli prepaid-cards activate`** - You can use this API to activate Prepaid Card. <p><strong>OperationId:</strong>activatePrepaidCard</p>
- **`opera-property-ops-pp-cli prepaid-cards cancel-transaction`** - You can use this API to cancel PrepaidCard Transaction. <p><strong>OperationId:</strong>cancelPrepaidCardTransaction</p>
- **`opera-property-ops-pp-cli prepaid-cards cash-out`** - You can use this API to cashOut Prepaid Card. <p><strong>OperationId:</strong>cashOutPrepaidCard</p>
- **`opera-property-ops-pp-cli prepaid-cards post`** - You can use this API to create Prepaid Cards. <p><strong>OperationId:</strong>postPrepaidCards</p>
- **`opera-property-ops-pp-cli prepaid-cards reload`** - You can use this API to reload Prepaid Card. <p><strong>OperationId:</strong>reloadPrepaidCard</p>

### process-staged-profile

Manage process staged profile

- **`opera-property-ops-pp-cli process-staged-profile process_staged_profile`** - Use this API to process one profile that has been staged. <p><strong>OperationId:</strong>processStagedProfile</p>

### process-suspended-stays

Manage process suspended stays

- **`opera-property-ops-pp-cli process-suspended-stays put`** - This API processes Suspended Stay. If no Suspended Stay Record IDs are sent in the body all suspended stays will be processed. <p><strong>OperationId:</strong>putProcessSuspendedStays</p>

### profile-for-enrollment

Manage profile for enrollment

- **`opera-property-ops-pp-cli profile-for-enrollment get-enrollment-match-profiles`** - Get detailed information regarding match profiles <p><strong>OperationId:</strong>getEnrollmentMatchProfiles</p>

### profile-list-of-values

Manage profile list of values

- **`opera-property-ops-pp-cli profile-list-of-values get-available-araddresses`** - Use this API to fetch the available AR Addresses List Of Values for profiles <p><strong>OperationId:</strong>getAvailableARAddresses</p>
- **`opera-property-ops-pp-cli profile-list-of-values get-available-preferences`** - Use this API to fetch the available preferences List Of Values for profiles <p><strong>OperationId:</strong>getAvailablePreferences</p>

### profile-match

Manage profile match

- **`opera-property-ops-pp-cli profile-match get`** - Use this operation to fetch guest profile (profile Id). This operation can be integrated with createReservation API, to prevent creation of duplicate profiles.<p><strong>OperationId:</strong>getProfileMatch</p>

### profile-membership-statistics

Manage profile membership statistics

- **`opera-property-ops-pp-cli profile-membership-statistics get`** - Retrieve the summary statistics and/or the details of each of the membership transactions and its points.  You can filter by membership Type, or Membership Number. <p><strong>OperationId:</strong>getProfileMembershipStatistics</p> <p>This API allows a time span of <strong>90</strong> days.</p>

### profile-statistics

These APIs will allow you to retrieve statistical data for a specified profile.

- **`opera-property-ops-pp-cli profile-statistics get`** - This API provides summary/detail/revenue statistics information <p><strong>OperationId:</strong>getProfileStatistics</p> <p>This API allows a time span of <strong>90</strong> days.</p>

### profile-transactions

Manage profile transactions

- **`opera-property-ops-pp-cli profile-transactions get`** - Retrieve the Transactions associated to a profile related to Stay Records or Membership Adjustments.<p><strong>OperationId:</strong>getProfileTransactions</p> <p>This API allows a time span of <strong>90</strong> days.</p>

### profiles

Manage profiles


### profiles-by-ids

Manage profiles by ids

- **`opera-property-ops-pp-cli profiles-by-ids get`** - Use this API when you want to search for a profile. The response will include a list of profiles that exist in OPERA, based on your search criteria.  For example, you want to see if  a profile for Mr David Smith exists - you can search by various criteria, such as first, last name, email.  The response will include a list of any profiles that exist for Mr Davis Smith.  If a profile matches the criteria, and you want to get more details of that profile, proceed to use getProfile with the profileID in the request. <p><strong>OperationId:</strong>getProfilesByIds</p> <p>The maximum allowable limit for this API is <strong>200</strong>.</p>

### profiles-match-list

Manage profiles match list

- **`opera-property-ops-pp-cli profiles-match-list get`** - This API provides list of matching profiles based on the profile match configuration. These profiles are matched based on address, Postal codes, Last Name etc.<p><strong>OperationId:getProfilesMatchList</strong></p> <p>The maximum allowable limit for this API is <strong>200</strong>.</p>
- **`opera-property-ops-pp-cli profiles-match-list put`** - Use this API to update a list of records of profiles match to skip or don't skip profile match

### promotion-codes

Manage promotion codes

- **`opera-property-ops-pp-cli promotion-codes get-template`** - This API allows you to fetch Promotion Code template. <p><strong>OperationId:</strong>getTemplatePromotionCodes</p> <p>The maximum allowable limit for this API is <strong>1000</strong>.</p>
- **`opera-property-ops-pp-cli promotion-codes post-template`** - This API allows you to create Promotion Code template. <p><strong>OperationId:</strong>postTemplatePromotionCode</p>
- **`opera-property-ops-pp-cli promotion-codes put-template`** - This API allows you to update Promotion Code template. <p><strong>OperationId:</strong>putTemplatePromotionCode</p>

### queue-reservations-statistics

Manage queue reservations statistics

- **`opera-property-ops-pp-cli queue-reservations-statistics get-reservation-queue-statistics`** - Use this API to return reservation queue statistics for a specific hotel. <p><strong>OperationId:</strong>getReservationQueueStatistics</p>

### queued-reservations

Manage queued reservations

- **`opera-property-ops-pp-cli queued-reservations add-reservation-to-queue`** - Using this API you can assign reservations to the reservation queue if the guest's room is not ready for assignment or if there are no available rooms of the room type attached to the reservation. Housekeeping staff can use the Queue Rooms functionality to determine if there are guests waiting to check in to a particular room or type of room; if there are, the queue list can provide guidance in determining which rooms need attention first. <p><strong>OperationId:</strong>addReservationToQueue</p>
- **`opera-property-ops-pp-cli queued-reservations delete-reservation-from-queue`** - Use this API to remove a reservation that is already set as a Queued Reservation. <p><strong>OperationId:</strong>deleteReservationFromQueue</p>
- **`opera-property-ops-pp-cli queued-reservations get-reservations-in-queue`** - Fetch all current reservations that are Queued Reservations.  These reservations are guests that have arrived at the hotel, but their room isn't ready, so they're sitting in a queue.  <p><strong>OperationId:</strong>getReservationsInQueue</p>

### rate-plan-schedules

Manage rate plan schedules

- **`opera-property-ops-pp-cli rate-plan-schedules manage-rate-plans-schedules`** - This API allows you to update Rate Plan schedules. <p><strong>OperationId:</strong>manageRatePlansSchedules</p>

### rate-plans

The Rate Plan APIs allow for creating, managing, and retrieving rates and their related components such as negotiated rates and packages.

- **`opera-property-ops-pp-cli rate-plans get`** - This API allows you to fetch Rate Plans. API returns only Nightly rates when posting interval is not provided. <p><strong>OperationId:</strong>getRatePlans</p> <p>The maximum allowable limit for this API is <strong>1000</strong>.</p>

### rate-strategies

Manage rate strategies

- **`opera-property-ops-pp-cli rate-strategies set`** - This API allows you to set Rate strategies. <p><strong>OperationId:</strong>setRateStrategies</p>

### re-process-stage-records

Manage re process stage records

- **`opera-property-ops-pp-cli re-process-stage-records get-logs`** - Use this API to fetch logs for reProcess and rematch operations. The log can be filtered by date, users, and job ID.<p><strong>OperationId:</strong>getReProcessStageRecordsLogs</p>
- **`opera-property-ops-pp-cli re-process-stage-records re_process_stage_records`** - Use this API to Re-Process all Stage Records.<br><p><strong>OperationId:</strong>reProcessStageRecords</p>

### receipt-history

Manage receipt history

- **`opera-property-ops-pp-cli receipt-history get`** - You can use this API to get Receipt History. <p><strong>OperationId:</strong>getReceiptHistory</p> <p>This API allows a time span of <strong>30</strong> days.</p>

### recently-accessed-activities

Manage recently accessed activities

- **`opera-property-ops-pp-cli recently-accessed-activities get-with-out-hotel-id`** - This API allows you to retrieve a list of activities that have recently been accessed.   <p><strong>OperationId:</strong>getRecentlyAccessedActivitiesWithOutHotelId</p>

### recently-accessed-blocks

Manage recently accessed blocks

- **`opera-property-ops-pp-cli recently-accessed-blocks get`** - This API retrieves recently accessed blocks. <p><strong>OperationId:</strong>getRecentlyAccessedBlocks</p>

### recently-accessed-profiles

Manage recently accessed profiles

- **`opera-property-ops-pp-cli recently-accessed-profiles get`** - Use this API to fetch the profiles that have recently been accessed by an application user. <p><strong>OperationId:</strong>getRecentlyAccessedProfiles</p>

### recently-accessed-reservations

Manage recently accessed reservations

- **`opera-property-ops-pp-cli recently-accessed-reservations get`** - This API will return all recently accessed Reservations. <p><strong>OperationId:</strong>getRecentlyAccessedReservations</p>

### released-item-inventory

Manage released item inventory

- **`opera-property-ops-pp-cli released-item-inventory put-item-inventory-hold`** - This API will release item inventory that has been held. <p><strong>OperationId:</strong>putItemInventoryHold</p>

### reopen-invoices

Manage reopen invoices

- **`opera-property-ops-pp-cli reopen-invoices reopen_invoices`** - Use this API to unfreeze or reopen invoice for account receivable. <p><strong>OperationId:</strong>reopenInvoices</p>

### reservation

Manage reservation


### reservation-status-statistics

Manage reservation status statistics

- **`opera-property-ops-pp-cli reservation-status-statistics get`** - This API will fetch reservation statistics for the given status per room type. <p><strong>OperationId:</strong>getReservationStatusStatistics</p>

### reservation-summaries

Manage reservation summaries

- **`opera-property-ops-pp-cli reservation-summaries get`** - Use this API to return reservation summaries for a specific hotel based on search criteria such as reservationId, blockId, rrivalStart, membershipNumber, roomId, etc.. <p><strong>OperationId:</strong>getReservationSummaries</p> <p>This API allows a time span of <strong>30</strong> days.</p>

### reservations

Manage reservations

- **`opera-property-ops-pp-cli reservations get-batch-ccsettlements`** - You can use this API to get batch CC Settlements. <p><strong>OperationId:</strong>getBatchCCSettlements</p>
- **`opera-property-ops-pp-cli reservations get-vouchers`** - This API is used to fetch the list of vouchers from a list of reservations. <p><strong>OperationId:</strong>getReservationsVouchers</p>
- **`opera-property-ops-pp-cli reservations post-billing-charges-in-batch`** - You can use this API to create Billing Charges in Batch. <p><strong>OperationId:</strong>postBillingChargesInBatch</p>

### reservations-key-options

Manage reservations key options

- **`opera-property-ops-pp-cli reservations-key-options get`** - This API is used to retrieve the key options attached to the room, reservation and profile for all the reservations in reservationIdList. These key options are preferences that correspond to the Door Lock System in use that control the access to areas with the room key. Key option preferences can be configured and saved on profiles, rooms, and reservations to be included when requesting a room key. <p><strong>OperationId:</strong>getKeyOptions</p>

### restrictions

Manage restrictions

- **`opera-property-ops-pp-cli restrictions get`** - Use this to check whether the restrictions sent have been processed. <p><strong>OperationId:</strong>getRestrictions</p>
- **`opera-property-ops-pp-cli restrictions get-process-status`** - Use this to check whether the restrictions sent have been processed. <p><strong>OperationId:</strong>getRestrictionsProcessStatus</p>
- **`opera-property-ops-pp-cli restrictions post-process`** - A user can send various restrictions to OPERA by specifying restriction details in the request. <p><strong>OperationId:</strong>postRestrictionsProcess</p>

### revenue

Manage revenue

- **`opera-property-ops-pp-cli revenue get-hotel`** - You can use this API to get Hotel Revenue. <p><strong>OperationId:</strong>getHotelRevenue</p>

### revenue-inventory-statistics

Manage revenue inventory statistics

- **`opera-property-ops-pp-cli revenue-inventory-statistics get`** - This API returns inventory revenue&apos;s statistics for a hotel within dates given in the startRevenueInventoryStatisticsProcess API request. You can get the value of the summaryId from the Location header returned by the getRevenueInventoryStatisticsProcessStatus operation after the process is completed.<p><strong>OperationId:</strong>getRevenueInventoryStatistics</p>
- **`opera-property-ops-pp-cli revenue-inventory-statistics get-process-status`** - Use this API to check whether the process to collate inventory revenue statistics is complete. You can get value of summaryId from the Location header returned by the startRevenueInventoryStatisticsProcess operation.<p><strong>OperationId:</strong>getRevenueInventoryStatisticsProcessStatus</p>
- **`opera-property-ops-pp-cli revenue-inventory-statistics start-process`** - Use this API to start the process to get a hotel inventory&apos;s revenue statistics for a given date range. Maximum limit of the date range is 94 days with a single request, but the recommendation is to use a date range proportionate to the size of the hotel. Returns a header parameter Location that can be used in the getRevenueInventoryStatisticsProcessStatus operation.  Use event driven APIs (see https://docs.oracle.com/cd/F29336_01/doc.201/f27480/c_business_events.htm#OHIPU-BusinessEvents-F0AC1F1C) to get real time inventory updates.<p><strong>OperationId:</strong>startRevenueInventoryStatisticsProcess</p>

### room-keys-details

Manage room keys details

- **`opera-property-ops-pp-cli room-keys-details read-room-key`** - This API can be used to read the Room Key. <p><strong>OperationId:</strong>readRoomKey</p>

### room-keys-external

Manage room keys external

- **`opera-property-ops-pp-cli room-keys-external post`** - API that manages requests for Door Lock Room Keys. This operation is used by OPERA Cloud PMS connected to external Door Lock Systems systems via Outbound Systems configuration: 

<strong>OPERA Cloud utilizes this operation </strong>

- to request new or additional room keys - e.g. when guest checks in, or additional keys post check in.

- to request to activate new keys after check on e.g. when a room key has been lost for a room.

- to request a room key which is not related to a guest reservation but valid for a defined time - (for show rooms, repair) - One Shot Key.

- to request to re-encode a key whereby other keys for this room remain active.

- to request to read a key data from a room key and display it to the user in the PMS.

- to request to modify existing key data - upon room move or change of departure date. (online key systems only!!)

- to request to remove / delete a room key from a room on. Usually sent with check out of a reservation.

Use this API to post a room key action to the active Door Lock System.

<strong>Notes on keyType values:</strong>

<strong>keyType = New

keyType = Lost </strong>

It is expected that all previous active keys for the room will become invalid.

It is expected that partner system handles multiple keys being active in case numberOfKeys is >1.

<strong>keyType = Duplicate

keyType = ReEncode</strong>

It is expected that existing active keys for this room remain active.

<strong>keyType = OneShot</strong>

It is expected that the room key is only valid for a room for specific time (for maintenance or Show room).

It is never related to a reservation.

<strong>keyType = Read</strong> A request to the Key Card system to read Key Card information from requested Key Encoder/reader.

The Key Read functionality is of pure informational purpose. None of the received information is stored or processed in the PMS, and it is only for display to the user.

<strong>keyType = Remove</strong>

It is expected that with this request all active keys for a room or reservation will become inactive or invalid so they will not be able to open the room after defined validityEnd time.

<strong>Additional KeyType actions used by Online Door Lock Systems:</strong>

<strong>Online Key card Systems</strong> are systems which do not write guest data to the room key directly but do store guest data internally and send the information to the related door lock.

<strong>keyType = ModifyStay</strong>

For Online Door Lock Systems - Request to adjust Room key data when guest changes length of stay (validityEnd)

<strong>keyType = RoomMove</strong>

For Online Door Lock Systems - adjust Room key data when guest performs room move. 

<p><strong>OperationId:</strong> postRoomKeysExternal</p>

### room-owners

Manage room owners

- **`opera-property-ops-pp-cli room-owners get`** - Get Room Ownership details for specific room(s) or owners. Hotel Id(s) and at least one other search criteria is required. <p><strong>OperationId:</strong>getRoomOwners</p>

### room-status-statistics

Manage room status statistics

- **`opera-property-ops-pp-cli room-status-statistics get-rooms-by-room-status`** - For current business date, rooms are grouped by the roomClass and roomType to display their housekeeping roomStatus.

### rooms

Manage rooms

- **`opera-property-ops-pp-cli rooms get-hotel`** - This API will allow you to search for available rooms based on various search criteria such as hotelId, hotelRoomStatus, roomType, roomFeatureCode, etc.. This is to find suitable rooms to assign them to a reservation in the next step. This is not to search for hotel availability in order to make a reservation. <p><strong>OperationId:</strong>getHotelRooms</p> <p>This API allows a time span of <strong>180</strong> days.</p>
- **`opera-property-ops-pp-cli rooms place-on-hold`** - You can use this API to place Rooms On Hold. <p><strong>OperationId:</strong>placeRoomsOnHold</p>
- **`opera-property-ops-pp-cli rooms release-on-hold`** - You can use this API to release Rooms On Hold. <p><strong>OperationId:</strong>releaseRoomsOnHold</p>

### rounding-difference

Manage rounding difference

- **`opera-property-ops-pp-cli rounding-difference get`** - You can use this API to get Rounding Difference. <p><strong>OperationId:</strong>getRoundingDifference</p>

### routing-instruction-codes

Manage routing instruction codes

- **`opera-property-ops-pp-cli routing-instruction-codes get-billing-instruction-codes`** - You can use this API to get Billing Instruction Codes. <p><strong>OperationId:</strong>getBillingInstructionCodes</p>

### sales-allowances

Manage sales allowances

- **`opera-property-ops-pp-cli sales-allowances get`** - Use this API to retrieve the Sales Allowance of max amount of rooms that can be sold. <p><strong>OperationId:</strong>getSalesAllowances</p>

### schedules

Manage schedules

- **`opera-property-ops-pp-cli schedules post-housekeeping-attendant`** - This API will allow you to create housekeeping attendant schedule. <p><strong>OperationId:</strong>postHousekeepingAttendantSchedule</p>

### sell-limits

Manage sell limits

- **`opera-property-ops-pp-cli sell-limits get`** - This API returns the status log if any of sell limit data creation is failed. You can get the value of summaryId with the getSellLimitsProcessStatus API response (under header location). <p><strong>OperationId:</strong>getSellLimits</p>
- **`opera-property-ops-pp-cli sell-limits get-process-status`** - Use this API to check whether the sell limit data creation is completed yet. You can get the value of the summaryId with the postSellLimitsProcess API response (under header location). <p><strong>OperationId:</strong>getSellLimitsProcessStatus</p>
- **`opera-property-ops-pp-cli sell-limits post-process`** - You can use this API to create sell limits in OPERA by date. <p><strong>OperationId:</strong>postSellLimitsProcess</p>

### sell-messages

Manage sell messages

- **`opera-property-ops-pp-cli sell-messages delete-config-by-chain`** - Delete an existing sell message configuration. <p><strong>OperationId:</strong>deleteSellMessageConfigByChain</p>
- **`opera-property-ops-pp-cli sell-messages get`** - Fetch the configured sell messages for a property. <p><strong>OperationId:</strong>getSellMessages</p>
- **`opera-property-ops-pp-cli sell-messages get-config-by-chain`** - Fetch the existing sell message configuration. <p><strong>OperationId:</strong>getSellMessageConfigByChain</p>
- **`opera-property-ops-pp-cli sell-messages post-config-by-chain`** - Create sell message configuration. <p><strong>OperationId:</strong>postSellMessageConfigByChain</p>
- **`opera-property-ops-pp-cli sell-messages put-config-by-chain`** - Update the existing sell message configuration. <p><strong>OperationId:</strong>putSellMessageConfigByChain</p>

### service

Manage service

- **`opera-property-ops-pp-cli service clear-profile-cache`** - <p><strong>OperationId:</strong>clearProfileServiceCache</p>

### service-requests

Manage service requests

- **`opera-property-ops-pp-cli service-requests delete`** - Use this API to delete any service requests that exist on a reservation. <p><strong>OperationId:</strong>deleteServiceRequests</p>
- **`opera-property-ops-pp-cli service-requests get`** - Use this API to retrieve any service requests that exist on a reservation. <p><strong>OperationId:</strong>getServiceRequests</p> <p>This API allows a time span of <strong>30</strong> days.</p>
- **`opera-property-ops-pp-cli service-requests post`** - Service Request functionality provides the ability to define, track and report Service Requests on a reservation.  They go through a preset flow including creating the request, completing it and then following up on the resolution with the guest. <p><strong>OperationId:</strong>postServiceRequests</p>
- **`opera-property-ops-pp-cli service-requests put`** - Use this API to modify any service requests that exist on a reservation. <p><strong>OperationId:</strong>putServiceRequests</p>

### services

Manage services

- **`opera-property-ops-pp-cli services ping-activity`** - <p><strong>OperationId:</strong>pingActivityService</p>

### sheets

Manage sheets

- **`opera-property-ops-pp-cli sheets get-task-companion`** - This API allows you to get task companion. <p><strong>OperationId:</strong>getTaskCompanion</p>

### source-reservations

Manage source reservations


### staged-profile

Manage staged profile

- **`opera-property-ops-pp-cli staged-profile change`** - This API can be used to update the staged Profile. <p><strong>OperationId:</strong>changeStagedProfile</p>
- **`opera-property-ops-pp-cli staged-profile get`** - The system suspends / stages a profile with a point value between the upper and lower thresholds. When a profile is staged, you must review the suspended profile and determine if it should be merged with an internal profile or added as a new profile.  This API will get a specific profile that has been staged. <p><strong>OperationId:</strong>getStagedProfile</p>

### staged-profiles

Manage staged profiles

- **`opera-property-ops-pp-cli staged-profiles get`** - The system suspends / stages a profile with a point value between the upper and lower thresholds. When a profile is staged, you must review the suspended profile and determine if it should be merged with an internal profile or added as a new profile. <p><strong>OperationId:</strong>getStagedProfiles</p> <p>The maximum allowable limit for this API is <strong>200</strong>.</p>

### statements

Manage statements

- **`opera-property-ops-pp-cli statements get-arstatements`** - Use this API to prepare statement for an AR account holders. It is typically prepared for billing purposes. <p><strong>OperationId:</strong>getARStatements</p>

### stay-membership

Manage stay membership

- **`opera-property-ops-pp-cli stay-membership add-replace`** - A user can add a new membership or substitute an existing membership for a stay record by providing the relevant membership information in the request.<p><strong>OperationId:</strong>addReplaceStayMembership</p>

### stay-record

Manage stay record

- **`opera-property-ops-pp-cli stay-record get-detail`** - This API is used to retrieve details of a given stay record (including UDFs, Daily Rates and Revenue). <p><strong>OperationId:</strong>getStayRecordDetail</p>
- **`opera-property-ops-pp-cli stay-record post`** - A user can upload stay record to OPERA by specifying stay record column details in the request.<p><strong>OperationId:</strong>postStayRecord</p>

### stay-records

Manage stay records

- **`opera-property-ops-pp-cli stay-records get-process`** - Use this to check whether the request sent have been processed. <p><strong>OperationId:</strong>getStayRecordsProcess</p>
- **`opera-property-ops-pp-cli stay-records get-process-status`** - Use this to check whether the request sent have been processed. <p><strong>OperationId:</strong>getStayRecordsProcessStatus</p>
- **`opera-property-ops-pp-cli stay-records stay_records`** - A user can upload various stay records to OPERA by specifying stay record column details in the request.<p><strong>OperationId:</strong>stayRecords</p>

### stored-folios

Manage stored folios

- **`opera-property-ops-pp-cli stored-folios get-details`** - You can use this API to get Stored Folio Details. <p><strong>OperationId:</strong>getStoredFolioDetails</p>
- **`opera-property-ops-pp-cli stored-folios post-details`** - You can use this API to create Stored Folio Details. <p><strong>OperationId:</strong>postStoredFolioDetails</p>

### supplement-folios

Manage supplement folios

- **`opera-property-ops-pp-cli supplement-folios post-supplemental-folio`** - You can use this API to post supplemental folio. <p><strong>OperationId:</strong>postSupplementalFolio</p>

### suspended-addresses

Manage suspended addresses

- **`opera-property-ops-pp-cli suspended-addresses get`** - Fetch Suspended Profile Addresses <p><strong>OperationId:</strong>getSuspendedAddresses</p> <p>The maximum allowable limit for this API is <strong>200</strong>.</p>

### suspended-profiles

Manage suspended profiles

- **`opera-property-ops-pp-cli suspended-profiles get-errors-stat-by-property`** - Use this api to get the profiles match errors summary to see the count of errors appears in each property. <p><strong>OperationId:</strong>getSuspendedProfilesErrorsStatByProperty</p>
- **`opera-property-ops-pp-cli suspended-profiles get-errors-summary`** - Retrieve the suspended profiles errors summary details <p><strong>OperationId:</strong>getSuspendedProfilesErrorsSummary</p>
- **`opera-property-ops-pp-cli suspended-profiles get-errors-summary-by-profile-type`** - Use this api to get the profiles match errors summary grouped by profile type <p><strong>OperationId:</strong>getSuspendedProfilesErrorsSummaryByProfileType</p>
- **`opera-property-ops-pp-cli suspended-profiles get-errors-summary-by-property`** - Use this api to get the profiles match errors summary for a specific error and see the number of times it appears in each property. <p><strong>OperationId:</strong>getSuspendedProfilesErrorsSummaryByProperty</p>
- **`opera-property-ops-pp-cli suspended-profiles get-match-stats`** - Retrieve the suspended profile match statistics information. <p><strong>OperationId:</strong>getSuspendedProfilesMatchStats</p>
- **`opera-property-ops-pp-cli suspended-profiles get-match-stats-by-match-criteria`** - Use this api to get the profile match statistics grouped by match criteria. <p><strong>OperationId:</strong>getSuspendedProfilesMatchStatsByMatchCriteria</p>
- **`opera-property-ops-pp-cli suspended-profiles get-match-stats-by-profile-type`** - Use this api to get the profiles match statistics grouped by profile type. <p><strong>OperationId:</strong>getSuspendedProfilesMatchStatsByProfileType</p>
- **`opera-property-ops-pp-cli suspended-profiles get-match-stats-by-property`** - Use this api to get the profiles match statistics grouped by property. <p><strong>OperationId:</strong>getSuspendedProfilesMatchStatsByProperty</p>
- **`opera-property-ops-pp-cli suspended-profiles get-match-stats-by-property-and-profile-type`** - Use this api to get the profiles match statistics grouped by property and profile type. <p><strong>OperationId:</strong>getSuspendedProfilesMatchStatsByPropertyAndProfileType</p>
- **`opera-property-ops-pp-cli suspended-profiles get-match-stats-by-threshold`** - Use this api to get the profiles match statistics filtered by region, name type and threshold type. <p><strong>OperationId:</strong>getSuspendedProfilesMatchStatsByThreshold</p>

### suspended-stay-record-id

Manage suspended stay record id

- **`opera-property-ops-pp-cli suspended-stay-record-id delete-suspended-stay`** - Use this to remove a Suspended Stay from OPERA including all its details like Revenue, Rate, Membership, Errors. <p><strong>OperationId:</strong>deleteSuspendedStay</p>
- **`opera-property-ops-pp-cli suspended-stay-record-id get-suspended-stay`** - This API provides Suspended Stay information including Revenue, Rate, Membership and Error details. <p><strong>OperationId:</strong>getSuspendedStay</p>
- **`opera-property-ops-pp-cli suspended-stay-record-id put-suspended-stay`** - Use this to update a Suspended Stay information including Revenue, Rate and Membership details.  <p><strong>OperationId:</strong>putSuspendedStay</p>

### suspended-stays

These APIs will allow you to view, create, update, and delete profiles in OPERA Cloud.

- **`opera-property-ops-pp-cli suspended-stays get`** - This API provides Suspended Stay information. Suspended stays are records that need to be manually processed, as they have been suspended during an upload to OPERA Cloud. <p><strong>OperationId:</strong>getSuspendedStays</p>

### suspended-stays-errors-summary

Manage suspended stays errors summary

- **`opera-property-ops-pp-cli suspended-stays-errors-summary get`** - Use this API to fetch the suspended stays errors summary.

### synchronize-profile-subscriptions

Manage synchronize profile subscriptions

- **`opera-property-ops-pp-cli synchronize-profile-subscriptions synchronize_profile_subscriptions`** - Synchronize profile subscriptions <p><strong>OperationId:</strong>synchronizeProfileSubscriptions</p>

### task-sheet

Manage task sheet


### task-sheet-set

Manage task sheet set


### task-sheet-templates

Manage task sheet templates

- **`opera-property-ops-pp-cli task-sheet-templates delete`** - This API allows you to delete task sheet templates. <p><strong>OperationId:</strong>deleteTaskSheetTemplate</p>
- **`opera-property-ops-pp-cli task-sheet-templates get`** - This API allows you to get the task sheet templates. <p><strong>OperationId:</strong>getTaskSheetTemplate</p>
- **`opera-property-ops-pp-cli task-sheet-templates put`** - This API allows you to change the task sheet templates. <p><strong>OperationId:</strong>putTaskSheetTemplate</p>

### task-sheets

Manage task sheets

- **`opera-property-ops-pp-cli task-sheets delete`** - This API allows you to delete the task sheet. <p><strong>OperationId:</strong>deleteTaskSheet</p>
- **`opera-property-ops-pp-cli task-sheets delete-rooms`** - This API allows you to delete task sheet rooms. <p><strong>OperationId:</strong>deleteTaskSheetRooms</p>
- **`opera-property-ops-pp-cli task-sheets post`** - This API allows you to create the task sheet. <p><strong>OperationId:</strong>postTaskSheet</p>
- **`opera-property-ops-pp-cli task-sheets post-rooms`** - This API allows you to create the task sheet rooms. <p><strong>OperationId:</strong>postTaskSheetRooms</p>
- **`opera-property-ops-pp-cli task-sheets put`** - This API allows you to change the task sheet. <p><strong>OperationId:</strong>putTaskSheet</p>
- **`opera-property-ops-pp-cli task-sheets put-rooms`** - This API allows you to change the task sheet rooms. <p><strong>OperationId:</strong>putTaskSheetRooms</p>

### templates

Manage templates

- **`opera-property-ops-pp-cli templates change-rate-category`** - Use this API to Modify a Template Rate Category. Only one template can be updated at a time. <p><strong>OperationId:</strong>changeTemplateRateCategory</p>
- **`opera-property-ops-pp-cli templates change-rate-class`** - Use this API to modify template rate class. <p><strong>OperationId:</strong>changeTemplateRateClass</p>
- **`opera-property-ops-pp-cli templates change-rate-seasons`** - Use this API to update Template Rate Seasons. <p><strong>OperationId:</strong>changeTemplateRateSeasons</p>
- **`opera-property-ops-pp-cli templates delete-rate-category`** - Use this API to delete a Template Rate Category. Only one rate category template can be sent as part of the request. <p><strong>OperationId:</strong>deleteTemplateRateCategory</p>
- **`opera-property-ops-pp-cli templates delete-rate-class`** - Use this API to delete template rate class. <p><strong>OperationId:</strong>deleteTemplateRateClass</p>
- **`opera-property-ops-pp-cli templates get-rate-category`** - Use this API to fetch a Template Rate Category. The search criteria can include rate category and the property code. <p><strong>OperationId:</strong>getTemplateRateCategory</p>
- **`opera-property-ops-pp-cli templates get-rate-class`** - Use this API to get template rate classes. <p><strong>OperationId:</strong>getTemplateRateClass</p>
- **`opera-property-ops-pp-cli templates get-rate-seasons`** - Use this API to get Template Rate Seasons. <p><strong>OperationId:</strong>getTemplateRateSeasons</p>
- **`opera-property-ops-pp-cli templates post-rate-category`** - Use this API to create a new Template Rate Category. <p><strong>OperationId:</strong>postTemplateRateCategory</p>
- **`opera-property-ops-pp-cli templates post-rate-class`** - Use this API to create new template rate class. <p><strong>OperationId:</strong>postTemplateRateClass</p>
- **`opera-property-ops-pp-cli templates post-rate-seasons`** - Use this API to create Template Rate Seasons. <p><strong>OperationId:</strong>postTemplateRateSeasons</p>
- **`opera-property-ops-pp-cli templates remove-rate-seasons`** - Use this API to delete Template Rate Seasons. <p><strong>OperationId:</strong>removeTemplateRateSeasons</p>

### text-messages

Manage text messages

- **`opera-property-ops-pp-cli text-messages get-queue-rooms`** - You can use this API to get Queue room text message. <p><strong>OperationId:</strong>getQueueRoomsTextMessage</p>

### transaction-codes

Manage transaction codes

- **`opera-property-ops-pp-cli transaction-codes get`** - You can use this API to retrieve a list of Transaction Codes configured for a property. <p><strong>OperationId:</strong>getTransactionCodes</p>

### transaction-details

Manage transaction details

- **`opera-property-ops-pp-cli transaction-details get-folio`** - You can use this API to get Folio Transaction Details. <p><strong>OperationId:</strong>getFolioTransactionDetails</p>

### transactions

Manage transactions

- **`opera-property-ops-pp-cli transactions adjust`** - You can use this API to Adjust Transactions. <p><strong>OperationId:</strong>adjustTransactions</p>
- **`opera-property-ops-pp-cli transactions get-guests`** - You can use this API to get  Guests Transactions. <p><strong>OperationId:</strong>getGuestsTransactions</p> <p>This API allows a time span of <strong>30</strong> days.</p>
- **`opera-property-ops-pp-cli transactions post-comp`** - You can use this API to submit Comp Transactions. <p><strong>OperationId:</strong>postCompTransaction</p>
- **`opera-property-ops-pp-cli transactions reverse-arinvoice`** - You can use this API to reverse an AR Invoice. <p><strong>OperationId:</strong>reverseARInvoice</p>
- **`opera-property-ops-pp-cli transactions split`** - You can use this API to Split transactions. <p><strong>OperationId:</strong>splitTransaction</p>
- **`opera-property-ops-pp-cli transactions split-and-transfer`** - You can use this API to split and transfer transactions. <p><strong>OperationId:</strong>splitAndTransferTransaction</p>
- **`opera-property-ops-pp-cli transactions validate-codes`** - You can use this API to validate Transaction Codes. <p><strong>OperationId:</strong>validateTransactionCodes</p>

### transactions-total

Manage transactions total

- **`opera-property-ops-pp-cli transactions-total get-balance-info`** - You can use this API to get Balance Information. <br><p><strong><mark>This API is deprecated.</mark></strong></p> <p><strong>OperationId:</strong>getBalanceInfo</p>

### transfer-comp-transactions

Manage transfer comp transactions

- **`opera-property-ops-pp-cli transfer-comp-transactions transfer_comp_transactions`** - You can use this API to transfer comp transactions to window <p><strong>OperationId:</strong>transferCompTransactions</p>

### transfer-invoices-and-payments

Manage transfer invoices and payments

- **`opera-property-ops-pp-cli transfer-invoices-and-payments transfer_invoices_and_payments`** - Use this API to move all or a portion of an invoice or a payment from one AR account to another AR account <p><strong>OperationId:</strong>transferInvoicesAndPayments</p>

### transfer-postings

Manage transfer postings

- **`opera-property-ops-pp-cli transfer-postings transfer_postings`** - Use this API to transfer postings from one account receivable invoice to another account receivable invoice. <p><strong>OperationId:</strong>transferPostings</p>

### upsert

Manage upsert

- **`opera-property-ops-pp-cli upsert change-rate-seasons`** - Use this API to create/update Hotel Rate Seasons. <p><strong>OperationId:</strong>changeUpsertRateSeasons</p>

### validate-email

Manage validate email

- **`opera-property-ops-pp-cli validate-email validate_email`** - Use this API when you want to validate email Id from a third party vendor. <p><strong>OperationId:</strong>validateEmail</p>

### validate-forget-profiles

Manage validate forget profiles

- **`opera-property-ops-pp-cli validate-forget-profiles validate_forget_profiles`** - Validate forget profiles. <p><strong>OperationId:</strong>validateForgetProfiles</p>

### validate-phone

Manage validate phone

- **`opera-property-ops-pp-cli validate-phone validate_phone`** - Use this API when you want to validate phone number from a third party vendor. <p><strong>OperationId:</strong>validatePhone</p>

### vouchers

Manage vouchers

- **`opera-property-ops-pp-cli vouchers post-generate-batch`** - This api can be used to generate Batch Vouchers. <p><strong>OperationId:</strong>postGenerateBatchVouchers</p>

### wake-up-calls

Manage wake up calls

- **`opera-property-ops-pp-cli wake-up-calls get`** - Use thisAPI to get existing wake up calls on an in-house reservation. <p><strong>OperationId:</strong>getWakeUpCalls</p>

### zero-balance-checkout-reservations

Manage zero balance checkout reservations

- **`opera-property-ops-pp-cli zero-balance-checkout-reservations post`** - You can use this API to create Zero Balance Checkout Reservation Batch. <p><strong>OperationId:</strong>postZeroBalanceCheckoutReservations</p>


## Output Formats

```bash
# Human-readable table (default in terminal, JSON when piped)
opera-property-ops-pp-cli accounts

# JSON for scripting and agents
opera-property-ops-pp-cli accounts --json

# Filter to specific fields
opera-property-ops-pp-cli accounts --json --select id,name,status

# Dry run — show the request without sending
opera-property-ops-pp-cli accounts --dry-run

# Agent mode — JSON + compact + no prompts in one flag
opera-property-ops-pp-cli accounts --agent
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
npx skills add mvanhorn/printing-press-library/cli-skills/pp-opera-property-ops -g
```

Then invoke `/pp-opera-property-ops <query>` in Claude Code. The skill is the most efficient path — Claude Code drives the CLI directly without an MCP server in the middle.

<details>
<summary>Use as an MCP server in Claude Code (advanced)</summary>

If you'd rather register this CLI as an MCP server in Claude Code, install the MCP binary first:


Install the MCP binary from this CLI's published public-library entry or pre-built release.

Then register it:

```bash
claude mcp add opera-property-ops opera-property-ops-pp-mcp -e OPERA_CLOUD_ACTIVITY_TOKEN=<your-token>
```

</details>

## Use with Claude Desktop

This CLI ships an [MCPB](https://github.com/modelcontextprotocol/mcpb) bundle — Claude Desktop's standard format for one-click MCP extension installs (no JSON config required).

To install:

1. Download the `.mcpb` for your platform from the [latest release](https://github.com/mvanhorn/printing-press-library/releases/tag/opera-property-ops-current).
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
    "opera-property-ops": {
      "command": "opera-property-ops-pp-mcp",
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
opera-property-ops-pp-cli doctor
```

Verifies configuration, credentials, and connectivity to the API.

## Configuration

Config file: `~/.config/opera-property-ops-pp-cli/config.toml`

Static request headers can be configured under `headers`; per-command header overrides take precedence.

Environment variables:

| Name | Kind | Required | Description |
| --- | --- | --- | --- |
| `OPERA_CLOUD_ACTIVITY_TOKEN` | per_call | Yes | Set to your API credential. |

## Troubleshooting
**Authentication errors (exit code 4)**
- Run `opera-property-ops-pp-cli doctor` to check credentials
- Verify the environment variable is set: `echo $OPERA_CLOUD_ACTIVITY_TOKEN`
**Not found errors (exit code 3)**
- Check the resource ID is correct
- Run the `list` command to see available items

---

Generated by [CLI Printing Press](https://github.com/mvanhorn/cli-printing-press)
