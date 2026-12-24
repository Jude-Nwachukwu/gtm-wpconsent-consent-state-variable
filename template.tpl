___TERMS_OF_SERVICE___

By creating or modifying this file you agree to Google Tag Manager's Community
Template Gallery Developer Terms of Service available at
https://developers.google.com/tag-manager/gallery-tos (or such other URL as
Google may provide), as modified from time to time.


___INFO___

{
  "type": "MACRO",
  "id": "cvt_temp_public_id",
  "version": 1,
  "securityGroups": [],
  "displayName": "DD WP Consent State/Status (Unofficial)",
  "description": "Returns visitor consent from the WPConsent banner for Essential, Statistics and Marketing categories, all at once or one at a time, with optional granted/denied style values.",
  "containerContexts": [
    "WEB"
  ]
}


___TEMPLATE_PARAMETERS___

[
  {
    "type": "SELECT",
    "name": "wpConsentStateCheckType",
    "displayName": "Select Consent State Check Type",
    "macrosInSelect": false,
    "selectItems": [
      {
        "value": "wpAllConsentState",
        "displayValue": "All Consent State Check"
      },
      {
        "value": "wpSpecificConsentState",
        "displayValue": "Specific Consent State"
      }
    ],
    "simpleValueType": true,
    "help": "Select the type of consent state check you want to perform—either a specific consent category or all consent categories, based on Termly."
  },
  {
    "type": "RADIO",
    "name": "wpConsentCategoryCheck",
    "displayName": "Select Consent Category",
    "radioItems": [
      {
        "value": "wpEssential",
        "displayValue": "Essential"
      },
      {
        "value": "wpStatistics",
        "displayValue": "Statistics (Analytics)"
      },
      {
        "value": "wpMarketing",
        "displayValue": "Marketing"
      }
    ],
    "simpleValueType": true,
    "enablingConditions": [
      {
        "paramName": "wpConsentStateCheckType",
        "paramValue": "wpSpecificConsentState",
        "type": "EQUALS"
      }
    ]
  },
  {
    "type": "CHECKBOX",
    "name": "wpEnableOptionalConfig",
    "checkboxText": "Enable Optional Output Transformation",
    "simpleValueType": true
  },
  {
    "type": "GROUP",
    "name": "wpOptionalConfig",
    "displayName": "WP Consent State Value Transformation",
    "groupStyle": "ZIPPY_CLOSED",
    "subParams": [
      {
        "type": "SELECT",
        "name": "wpConsentStateTrue",
        "displayName": "Transform \"True\"",
        "macrosInSelect": false,
        "selectItems": [
          {
            "value": "wpTrueGranted",
            "displayValue": "granted"
          },
          {
            "value": "wpTrueAccept",
            "displayValue": "accept"
          }
        ],
        "simpleValueType": true
      },
      {
        "type": "SELECT",
        "name": "wpConsentStateFalse",
        "displayName": "Transform \"False\"",
        "macrosInSelect": false,
        "selectItems": [
          {
            "value": "wpFalseDenied",
            "displayValue": "denied"
          },
          {
            "value": "wpFalseDeny",
            "displayValue": "deny"
          }
        ],
        "simpleValueType": true
      },
      {
        "type": "CHECKBOX",
        "name": "wpUndefined",
        "checkboxText": "Also transform \"undefined\" to \"denied\"",
        "simpleValueType": true
      }
    ],
    "enablingConditions": [
      {
        "paramName": "wpEnableOptionalConfig",
        "paramValue": true,
        "type": "EQUALS"
      }
    ]
  }
]


___SANDBOXED_JS_FOR_WEB_TEMPLATE___

// WPConsent - Consent State (Web GTM variable template)
const copyFromWindow = require('copyFromWindow');
const getCookieValues = require('getCookieValues');
const getType = require('getType');
const JSON = require('JSON');

const COOKIE_NAME = 'wpconsent_preferences';
const CATEGORIES = ['essential', 'statistics', 'marketing'];
const CATEGORY_MAP = {
  wpEssential: 'essential',
  wpStatistics: 'statistics',
  wpMarketing: 'marketing'
};
const TRUE_VALUES = {wpTrueGranted: 'granted', wpTrueAccept: 'accept'};
const FALSE_VALUES = {wpFalseDenied: 'denied', wpFalseDeny: 'deny'};

// Keeps only boolean category values. Returns undefined if there are none.
const readCategories = (source) => {
  if (getType(source) !== 'object') return undefined;

  const result = {};
  let found = false;
  CATEGORIES.forEach((category) => {
    if (getType(source[category]) === 'boolean') {
      result[category] = source[category];
      found = true;
    }
  });
  return found ? result : undefined;
};

const readFromCookie = () => {
  const values = getCookieValues(COOKIE_NAME);
  // More than one cookie can share a name, so use the first readable one.
  for (let i = 0; i < values.length; i++) {
    const result = readCategories(JSON.parse(values[i]));
    if (result) return result;
  }
  return undefined;
};

// Order: WPConsent.lastPreferences > cookie > WPConsent defaults > undefined
const getConsent = () => {
  const fromWindow = readCategories(copyFromWindow('WPConsent.lastPreferences'));
  if (fromWindow) return fromWindow;

  const fromCookie = readFromCookie();
  if (fromCookie) return fromCookie;

  // WPConsent is on the page, but no choice has been stored yet.
  const wpConsent = copyFromWindow('WPConsent');
  if (wpConsent !== undefined && wpConsent !== null) {
    return {essential: true, statistics: false, marketing: false};
  }

  return undefined;
};

// Applies the optional output transformation to a single value.
const formatValue = (value) => {
  const transform = data.wpEnableOptionalConfig === true;

  if (getType(value) === 'boolean') {
    if (!transform) return value;
    return value ?
        TRUE_VALUES[data.wpConsentStateTrue] :
        FALSE_VALUES[data.wpConsentStateFalse];
  }

  return transform && data.wpUndefined === true ? 'denied' : undefined;
};

const consent = getConsent() || {};

if (data.wpConsentStateCheckType === 'wpAllConsentState') {
  const output = {};
  let hasValue = false;
  CATEGORIES.forEach((category) => {
    output[category] = formatValue(consent[category]);
    if (output[category] !== undefined) hasValue = true;
  });
  return hasValue ? output : undefined;
}

if (data.wpConsentStateCheckType === 'wpSpecificConsentState') {
  const category = CATEGORY_MAP[data.wpConsentCategoryCheck];
  return category ? formatValue(consent[category]) : undefined;
}

return undefined;


___WEB_PERMISSIONS___

[
  {
    "instance": {
      "key": {
        "publicId": "access_globals",
        "versionId": "1"
      },
      "param": [
        {
          "key": "keys",
          "value": {
            "type": 2,
            "listItem": [
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "WPConsent.lastPreferences"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "key"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  },
                  {
                    "type": 1,
                    "string": "execute"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "WPConsent"
                  },
                  {
                    "type": 8,
                    "boolean": true
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": false
                  }
                ]
              }
            ]
          }
        }
      ]
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  },
  {
    "instance": {
      "key": {
        "publicId": "get_cookies",
        "versionId": "1"
      },
      "param": [
        {
          "key": "cookieAccess",
          "value": {
            "type": 1,
            "string": "specific"
          }
        },
        {
          "key": "cookieNames",
          "value": {
            "type": 2,
            "listItem": [
              {
                "type": 1,
                "string": "wpconsent_preferences"
              }
            ]
          }
        }
      ]
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  }
]


___TESTS___

scenarios: []


___NOTES___

Created on 12/24/2026, 4:02:02 PM


