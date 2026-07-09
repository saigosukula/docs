orgs/stellantics/locations/NY
type:location

sellers/pritchard/* : roles admin, sales support 

orgs/pritchard


sellers/pirtchard/customers/sunbelt : roles customer admin

org sunbelt  : sunbelt -> pritchard : buyer 



For backward compatibility we need to create a new profile You can call that as in a backward profile and that should give you all the details often a user resources and all the relationships into one profile

first of all we have only two orgs one is pritchard and other is amerit, so first we need to get the orgs which are linked with the pritchard and amerit by making a API call. and connection type should be the buyer and internal. user who are belongs to the pritchard org they consider as internal and who are buyering from the pritchards they are considered as buyers. same goes with the amerit org as well.

first of all we need to check the user profile from user profile we will knowing is organization that his organization, if he belongs the pritchard then internal user.
if user belongs to any other org and that is linked with the pritchard or amerit then we need to get the relationship type should a buyer.
we need a API where keycloak call that API to get the details from onboarding service and then we need to create the profile in the old format.

I will be calling the api with the email address and it should give me response using the above context and I will be using that in the keycloak.


this i will be doing in the keycloak is to match the this below profile from the response as token parity.
"profile": {
    "organizations": [
      {
        "organizationId": "5b099de0-ffbb-4eac-b59a-13d248e69ba1",   ~ new org id
        "organizationName": "Pritchard",  ~ new org name
        "groups": [    ~scopes + relationships
          {
            "urn": "/sellers/Pritchard",  org + re;lationship   ~ keycloak new mapper we are going to add the sellers/pritchard/* and customers no parters, upfitters etc. 
            "roles": [
                "dealer_admin" + role associated to the scope.   
            ],
          }
        ]
      }
    ]
  }



this is the old profile you need to match with this.
  "profile": {
    "organizations": [
      {
        "organizationId": "5b099de0-ffbb-4eac-b59a-13d248e69ba1", 
        "organizationName": "Pritchard",
        "groups": [
          {
            "urn": "/sellers/Pritchard", // you will be get from the response
            "groupName": "Pritchard", // org name
            "groupId": "6d7addec-7040-482f-8c74-d226f1c0340f",  // use the org id as group id, you are printing the groupid not found that wouldnt be thier you no need to check in the keycloak also just parity them.
            "roles": {
              "client": [], // keep empty
              "realm": [
                "dealer_admin" // get the role from the response and add here and this may not be thier in the keycloak.
              ]
            },
            "attributes": {
              "type": "seller"  // keep empty
            }
          }
        ],
        "attributes": {
          "tenantId": "1" //keep empty
        }
      }
    ]
  }
