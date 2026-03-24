## The Goal

This repository will contain code and infrastructure for an AWS-backed "cron job" running as a Lambda function triggered by EventBridge events.

Key functionality:

* This will find all EC2 instances tagged with a specific tag key (e.g., "max_hours_uptime") and perform some action if a certain number of hours (set in the value of that key, e.g., "4" for 4 hours) have elapsed since the instance was launched.
* Options for the action performed are:
  * "stop" to stop the instance
  * "terminate" to terminate the instance
  * "notify" to do nothing, instead allowing the notification system to be triggered.
* For all actions, the notification system will be triggered, sending a message to an SNS topic with details about the instance and the action taken.
* The name of the tag key and the action to perform will be determined by Terraform configuration variables. Defaults are "max_hours_uptime" for the tag key and "terminate" for the action.
