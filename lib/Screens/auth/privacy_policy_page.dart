import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class PrivacyPolicyPage extends StatelessWidget {
  const PrivacyPolicyPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Terms & Conditions',
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildContent(
              'This privacy policy applies to the Bricksnmix app (hereby referred to as "Application") for mobile devices that was created by Pokak Technologies Pvt Ltd (hereby referred to as "Service Provider") as a Free service. This service is intended for use "AS IS".',
            ),
            //----------1---------------
            _buildTitle('Information Collection and Use'),
            _buildSubTitle('1. Location Information'),
            _buildsubContent(
              'Our application collects and processes user location data to provide location-based services.',
            ),
            //specially
            _buildsubContent(
              'Specifically:',
            ),
            _buildbulletContent(
                "Current Location Access: We collect your current location to identify and display the nearest suppliers. This enables us to provide relevant services and improve your user experience."),
            _buildbulletContent(
                "Background Location Access: For enhanced functionality, we may collect location data even when the app is not in use.This ensures accurate and uninterrupted service delivery, such as identifying nearby suppliers based on your location updates."),
            //purpose
            _buildsubContent(
              'Purpose and Limitations:',
            ),
            _buildbulletContent(
                "Location data is collected solely for the purpose of delivering app features, such as showing suppliers nearest to your location."),
            _buildbulletContent(
                "We do not use location data for any purpose other than those stated above."),
            //Data Privacy
            _buildsubContent(
              'Data Privacy:',
            ),

            _buildbulletContent(
                "Your location data is handled securely and will not be shared with third parties without your explicit consent, except as required by law."),
            _buildbulletContent(
                "You can manage location permissions through your device settings at any time."),
            //----------------------2-----------
            _buildSubTitle('1. Personal Information'),
            _buildsubContent(
              'We collect certain personal information from users to provide and improve our services. The following details explain the types of information we collect, their purposes, and how we handle them securely:',
            ),
            //Information for Advertising:
            _buildsubContent(
              'Information for Advertising:',
            ),

            _buildbulletContent(
                "Email Address and Phone Number: We collect your email address and phone number to send promotional offers, updates, and advertisements related to our services."),
            _buildbulletContent(
                "You can opt out of receiving promotional communications at any time by following the instructions provided in the messages or through your account settings."),
            //Information for Login Credentials:
            _buildsubContent(
              'Information for Login Credentials:',
            ),

            _buildbulletContent(
                "Username, Email Address, Phone Number, and Password: We collect these details to create and manage your user account, enabling secure login and personalized services."),

            //Information for Delivery Services:
            _buildsubContent(
              'Information for Delivery Services:',
            ),

            _buildbulletContent(
                "Home Address: Your home address is collected to facilitate product delivery and ensure accurate service fulfillment."),
            //Data Usage and Privacy:
            _buildsubContent(
              'Data Usage and Privacy:',
            ),

            _buildsubContent(
              'All collected data is used solely for the stated purposes and is not shared with third parties without your explicit consent, except as required by law.',
            ),
            _buildbulletContent(
                "Your personal information is securely stored and processed in compliance with applicable data protection laws."),
            //User Control:
            _buildsubContent("User Control:"),
            _buildbulletContent(
                "You can access, update, or delete your personal information at any time through your account settings."),
            _buildbulletContent(
                "If you have any concerns about your data, you can contact our support team at [support email/contact information]."),

            //Retention of Data:
            _buildsubContent("Retention of Data:"),
            _buildbulletContent(
                "We retain your personal information only as long as necessary for the purposes outlined above or as required by law."),

            //--------------------3------------
            _buildTitle('Third-Party Services'),
            _buildContent(
              'We use third-party services to enhance the functionality of our application. The following explains the third-party service we use and its purpose:',
            ),
            _buildSubTitle('1. Firebase Cloud Messaging (FCM):'),
            _buildbulletContent(
                "Purpose: We use FCM to send push notifications to users. These notifications may include updates about our services, promotional offers, or important announcements."),
            _buildbulletContent(
                "Data Usage: FCM may collect certain non-personal information, such as device identifiers, to deliver notifications effectively."),
            _buildbulletContent(
                "Third-Party Responsibility: Firebase is a service provided by Google, and its use is subject to Google’s Privacy Policy."),
            _buildbulletContent(
                "Data Sharing with Firebase: We share only the necessary data with FCM to deliver notifications. No personal information is shared with Firebase for purposes other than facilitating push notifications."),
            _buildbulletContent(
                "User Control: You can manage your notification preferences through your device settings."),
            _buildContent(
                "Please note that the Application utilizes third-party services that have their own Privacy Policy about handling data. Below are the links to the Privacy Policy of the third-party service providers used by the Application:"),

            _buildLinkContent(
                "Google Play Services", "https://policies.google.com/privacy"),
            _buildLinkContent("Firebase Crashlytics",
                "https://firebase.google.com/support/privacy/"),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildLinkContent(
                  "GooglePlayServices",
                  "https://www.google.com/policies/privacy/",
                ),
                _buildLinkContent(
                  "FirebaseCrashlytics",
                  "https://firebase.google.com/support/privacy/",
                ),
              ],
            ),

            //
            _buildContent(
                "The Service Provider may disclose User Provided and Automatically Collected Information:"),
            _buildbulletContent(
                "as required by law, such as to comply with a subpoena, or similar legal process;"),
            _buildbulletContent(
                "when they believe in good faith that disclosure is necessary to protect their rights, protect your safety or the safety of others, investigate fraud, or respond to a government request;"),
            _buildbulletContent(
                "with their trusted services providers who work on their behalf, do not have an independent use of the information we disclose to them, and have agreed to adhere to the rules set forth in this privacy statement"),
            //--------------------4--------------------

            _buildTitle('Opt-Out Rights'),
            _buildContent(
              'You can stop all collection of information by the Application easily by uninstalling it. You may use the standard uninstall processes as may be available as part of your mobile device or via the mobile application marketplace or network.',
            ),
            //-------------------5---------------------
            _buildTitle('Data Retention Policy'),
            _buildContent(
              'The Service Provider will retain User Provided data for as long as you use the Application and for a reasonable time thereafter. If you\'d like them to delete User Provided Data that you have provided via the Application, please contact them at pokaktech1@gmail.com and they will respond in a reasonable time.',
            ),
            //----------6------------------
            _buildTitle('Children'),
            _buildContent(
              'The Service Provider does not use the Application to knowingly solicit data from or market to children under the age of 13.',
            ),
            _buildContent(
                "The Application does not address anyone under the age of 13. The Service Provider does not knowingly collect personally identifiable information from children under 13 years of age. In the case the Service Provider discover that a child under 13 has provided personal information, the Service Provider will immediately delete this from their servers. If you are a parent or guardian and you are aware that your child has provided us with personal information, please contact the Service Provider (pokaktech1@gmail.com) so that they will be able to take the necessary actions."),
            //--------------7------------
            _buildTitle('Security'),
            _buildContent(
              'The Service Provider is concerned about safeguarding the confidentiality of your information. The Service Provider provides physical, electronic, and procedural safeguards to protect information the Service Provider processes and maintains.',
            ),
            //----------------8--------------
            _buildTitle('Changes'),
            _buildContent(
              'This Privacy Policy may be updated from time to time for any reason. The Service Provider will notify you of any changes to the Privacy Policy by updating this page with the new Privacy Policy. You are advised to consult this Privacy Policy regularly for any changes, as continued use is deemed approval of all changes.',
            ),
            _buildContent("This privacy policy is effective as of 2025-01-14"),
            //---------------9----------------
            _buildTitle("Your Consent"),
            _buildContent(
                "By using the Application, you are consenting to the processing of your information as set forth in this Privacy Policy now and as amended by us."),
            _buildTitle('Contact Us'),
            _buildContent(
              'If you have any questions regarding privacy while using the Application, or have questions about the practices, please contact the Service Provider via email at pokaktech1@gmail.com.',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContent(String content) {
    return Padding(
      padding: const EdgeInsets.only(
        bottom: 10.0,
      ),
      child: Text(
        content,
        textAlign: TextAlign.justify,
        style: const TextStyle(fontSize: 15),
      ),
    );
  }

  Widget _buildTitle(
    String title,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10.0),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 17,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildSubTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 16.0, bottom: 10.0),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _buildsubContent(String content) {
    return Padding(
      padding: const EdgeInsets.only(left: 25, bottom: 8),
      child: Text(
        textAlign: TextAlign.justify,
        content,
        style: const TextStyle(fontSize: 15),
      ),
    );
  }

  Widget _buildbulletContent(String content) {
    return Padding(
      padding: const EdgeInsets.only(right: 10, left: 25, bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('• ', style: TextStyle(fontSize: 18)),
          Expanded(
            child: Text(
              textAlign: TextAlign.justify,
              content,
              style: const TextStyle(fontSize: 15),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLinkContent(String title, String url) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.only(right: 10, left: 25, bottom: 8),
          child: Icon(
            Icons.circle,
            size: 6,
            color: Colors.black,
          ),
        ),
        const SizedBox(width: 8),
        InkWell(
          onTap: () async {
            final Uri uri = Uri.parse(url);
            if (await canLaunchUrl(uri)) {
              await launchUrl(uri, mode: LaunchMode.externalApplication);
            } else {
              debugPrint("Could not launch $url");
            }
          },
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 14,
              color: Colors.blue,
              decoration: TextDecoration.underline,
            ),
          ),
        ),
      ],
    );
  }
}
