___TERMS_OF_SERVICE___

By creating or modifying this file you agree to Google Tag Manager's Community
Template Gallery Developer Terms of Service available at
https://developers.google.com/tag-manager/gallery-tos (or such other URL as
Google may provide), as modified from time to time.


___INFO___

{
  "type": "TAG",
  "id": "cvt_temp_public_id",
  "version": 1,
  "securityGroups": [],
  "displayName": "Deckflag Live Chat",
  "categories": [
    "CHAT"
  ],
  "brand": {
    "id": "brand_dummy",
    "displayName": "Deckflag",
    "thumbnail": "data:image/png;base64,iVBORw0KGgoAAAANSUhEUgAAAGAAAABgCAYAAADimHc4AAAACXBIWXMAAFiVAABYlQHZbTfTAAABi0lEQVR42u3RQXFCARAE0X/HASYiDB3cuKMkFiIkRj4egKqe3empGgOvj8vP7fSf/f78Pd/dISCHbwAY3wAwvgFgfAPA+AaA8Q0A4xsAxjcAjG8AGN8AML4BYHwDwPgGgPHP/4cBSPzz72oAEt8AMH59ABq/OkACfm2AFPzKAEn4dQHS8KsCJOLXBEjFrwiQjL8+QDr+6gAT8NcGmIK/MsAk/HUBpuGvCjARf02AqfgrAkzGHx9gOv7oABvwxwbYgj8ywCb8cQG24Y8KsBF/TICt+CMCbMaPD7AdPzpAA35sgBb8yABN+HEB2vCjAjTixwRoxY8I0IyPB2jHRwOIDwYQHwwgPhhAfDCA+GAA8cEA4oMBxAcDiA8GEB8MID4YQHwwgPhgAPHBAOKDAcQHA4gPBhAfDCA+GEB8MID4YADxwQDigwHEBwOIDwYQHwwgPhhAfDCA+GAA8cEA4sMBxG8JID4YQHwwgPhgAPHBAOKDAcQHA4gPBhAfDCA+GEB8MID4YADxwQDif+UvM68BwZbqZ5YAAAAASUVORK5CYII\u003d"
  },
  "description": "Adds the Deckflag live chat to your website, so visitors can write to you and people on your team answer. You need a site key. Setup and help: https://deckflag.com/docs/google-tag-manager",
  "containerContexts": [
    "WEB"
  ]
}


___TEMPLATE_PARAMETERS___

[
  {
    "type": "TEXT",
    "name": "siteKey",
    "displayName": "Site key",
    "simpleValueType": true,
    "alwaysInSummary": true,
    "valueHint": "st_…",
    "help": "Copy it from \u003cstrong\u003eSettings\u003c/strong\u003e in your Deckflag dashboard. It starts with \u003cstrong\u003est_\u003c/strong\u003e. The key is public, so it\u0027s safe to keep it here.",
    "valueValidators": [
      {
        "type": "NON_EMPTY",
        "errorMessage": "Paste the site key from your Deckflag settings."
      },
      {
        "type": "REGEX",
        "args": [
          "^\\s*(st_[a-z0-9]{20}|\\{\\{.+\\}\\})\\s*$"
        ],
        "errorMessage": "This doesn\u0027t look like a site key. It\u0027s st_ and 20 lowercase letters or digits. Paste only the key, without the rest of the code."
      }
    ]
  }
]


___SANDBOXED_JS_FOR_WEB_TEMPLATE___

const encodeUriComponent = require('encodeUriComponent');
const getType = require('getType');
const injectScript = require('injectScript');

const LOADER = 'https://deckflag.com/embed.js';

// The editor checks the field, but a variable can return anything on the page.
const siteKey = getType(data.siteKey) === 'string' ? data.siteKey.trim() : '';

if (siteKey.indexOf('st_') === 0) {
  // LOADER is also the cache token: the page gets one chat, however many times the tag fires.
  injectScript(LOADER + '?site=' + encodeUriComponent(siteKey), data.gtmOnSuccess, data.gtmOnFailure, LOADER);
} else {
  data.gtmOnFailure();
}


___WEB_PERMISSIONS___

[
  {
    "instance": {
      "key": {
        "publicId": "inject_script",
        "versionId": "1"
      },
      "param": [
        {
          "key": "urls",
          "value": {
            "type": 2,
            "listItem": [
              {
                "type": 1,
                "string": "https://deckflag.com/embed.js?site\u003d*"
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

scenarios:
- name: Loads the chat with the site key in the address
  code: |-
    runCode({siteKey: KEY});

    assertThat(urls).isEqualTo([LOADER + '?site=' + KEY]);
    assertApi('gtmOnSuccess').wasCalled();
    assertApi('gtmOnFailure').wasNotCalled();
- name: Ignores spaces around the key
  code: |-
    runCode({siteKey: '  ' + KEY + ' '});

    assertThat(urls).isEqualTo([LOADER + '?site=' + KEY]);
    assertApi('gtmOnSuccess').wasCalled();
- name: Asks for the script under one cache token every time
  code: |-
    runCode({siteKey: KEY});
    runCode({siteKey: KEY});

    assertThat(cacheTokens).isEqualTo([LOADER, LOADER]);
- name: Keeps a value from a variable inside the site parameter
  code: |-
    runCode({siteKey: 'st_a&b=c#d'});

    assertThat(urls).isEqualTo([LOADER + '?site=st_a%26b%3Dc%23d']);
- name: Fails when there is no key
  code: |-
    runCode({siteKey: undefined});

    assertApi('injectScript').wasNotCalled();
    assertApi('gtmOnSuccess').wasNotCalled();
    assertApi('gtmOnFailure').wasCalled();
- name: Fails when the value is not a site key
  code: |-
    runCode({siteKey: 'G-0123456789'});

    assertApi('injectScript').wasNotCalled();
    assertApi('gtmOnSuccess').wasNotCalled();
    assertApi('gtmOnFailure').wasCalled();
- name: Fails when the script does not load
  code: |-
    mock('injectScript', (url, onSuccess, onFailure) => {
      onFailure();
    });

    runCode({siteKey: KEY});

    assertApi('gtmOnSuccess').wasNotCalled();
    assertApi('gtmOnFailure').wasCalled();
setup: |-
  const LOADER = 'https://deckflag.com/embed.js';
  const KEY = 'st_0123456789abcdefghij';

  // Nothing is loaded in the tests: the mock remembers the call and reports success.
  const urls = [];
  const cacheTokens = [];
  mock('injectScript', (url, onSuccess, onFailure, cacheToken) => {
    urls.push(url);
    cacheTokens.push(cacheToken);
    onSuccess();
  });


___NOTES___

Created on 12/22/2026, 8:00:00 PM


