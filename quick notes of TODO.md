1\.  add the \[ship thru] at the location level and also add the org-invite and org-connections apis also.

2\.  Brand object need to have the array of body\_codes + Model {ford, model\_year, \[body]} + org-invite + org\_connections + bulk template of dealers

3\. Location v2 api including partner support refer the screenshot

4\. check the multiple org types for partner





**5/11/2026**

1\. we need to update the customer and partner templates for dealers column to work with the org\_name and make it unique in the system.   --done

2\. Microsoft SHAED IDP configured for prod and nonprod. --done

3\. Point the Onboarding service redis to old redis.

4\. Fix the email content based on the what action perform. - Pending

5\. change the capabilities to change or add new org type based on the org connect/ org invite/ onboarding template. -- done

6\. we need to make the body\_code to object and support the code and description. -- Done

7\. remove the partner org\_type -Done

8\. Bulk Imports 4 items  - Response collection for sync API -done

9\. Org profile v3 API , just send orgId, name, type and locations \[ id, type, name] - always send active record - Done
10. User invitation when we are adding user to org. -done
11. invitation login url needs to update to dynamic where they triggering. --Done
12. testing the network tab with different users with different roles and also org types. -done
13. body code sync response body is missing. -done
14. perf with 1000 records of users, orgs, relationships, bulk load, etc. with disabling the OTM sync. -inprocess

15\. Fill timesheet  -done

16\. shaed-onboarding-service-ui

17\. prepare a UAT Env for the Onboarding service -done


changed the dev db to shaed-onboarding-service-demo and for this i updated in the cloud run and also DB flags Cron.







IDP Name: Shaed Microsoft 2026 in Shaed Azure portal



ClientID: a692deb1-6313-4a07-9df7-fe35b23602f5

Secret value: <REDACTED>











GitHub secret: <REDACTED>




Secret Id: 1b3f1bea-9f9f-46ef-be5a-27502f0a9e4c

