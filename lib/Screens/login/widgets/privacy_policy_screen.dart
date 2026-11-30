import 'package:flutter/material.dart';

class PrivacyPolicyScreen extends StatelessWidget {
  const PrivacyPolicyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        title: const Text(
          'Privacy Policy',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black87,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(),

            const SizedBox(height: 24),

            _buildSection(
              'Privacy Policy',
              'This Privacy Policy describes how JPC Steel may collect, '
                  'use, store and protect personal and transactional information '
                  'made available through the portal by sellers, buyers, '
                  'financiers and authorised users.',
            ),

            _buildSection(
              'Scope',
              'Portal usage, onboarding information, communications, '
                  'system logs and transaction-supporting records.\n\n'
                  'By accessing or using JPC Steel, users acknowledge that '
                  'information submitted through the portal may be processed '
                  'for onboarding, authentication, invoice financing workflows, '
                  'compliance management, audit readiness and lawful reporting '
                  'requirements.',
            ),

            _buildSection(
              'Information collected',
              'JPC Steel may collect information provided during registration, '
                  'login, onboarding, transaction initiation and support interactions. '
                  'This may include organisation details, user names, official contact '
                  'details, authentication-related inputs, billing and banking '
                  'references, invoice-related data, system-generated timestamps '
                  'and device or browser logs required for platform operations.',
            ),

            _buildSection(
              'Purpose of use',
              'Information may be used to establish and manage user access, '
                  'validate participant identity, facilitate invoice-related '
                  'workflows, support discounting and settlement processes, '
                  'respond to service requests, maintain platform security, '
                  'detect misuse, generate internal records and comply with '
                  'applicable legal, regulatory, contractual and audit obligations.',
            ),

            _buildResponsibilities(),

            _buildSection(
              'Updates to this policy',
              'JPC Steel may revise this Privacy Policy from time to time '
                  'to reflect operational, legal, regulatory or platform changes. '
                  'Continued use of the portal after such updates may be treated '
                  'as acceptance of the revised terms.',
            ),

            const SizedBox(height: 24),

            _buildFooter(),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE5E7EB)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.shield_outlined,
            size: 36,
            color: Colors.blue.shade700,
          ),
          const SizedBox(height: 12),
          const Text(
            'Privacy & Data Protection',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Please read our Privacy Policy to understand how '
                'information is handled within the JPC Steel portal.',
            style: TextStyle(
              fontSize: 14,
              color: Colors.black54,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSection(String title, String content) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w700,
              color: Color(0xFF1F2937),
            ),
          ),
          const SizedBox(height: 10),
          Text(
            content,
            style: const TextStyle(
              fontSize: 14,
              color: Color(0xFF4B5563),
              height: 1.7,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildResponsibilities() {
    final responsibilities = [
      'Users should provide accurate and current information while using the portal.',
      'Users are responsible for maintaining the confidentiality of credentials, OTPs and internal access controls.',
      'Users should promptly notify JPC Steel of any suspected unauthorised access, security issue or data discrepancy.',
    ];

    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'User responsibilities',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.w700,
              color: Color(0xFF1F2937),
            ),
          ),
          const SizedBox(height: 12),
          ...responsibilities.map(
                (item) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(
                    Icons.check_circle_outline,
                    size: 20,
                    color: Colors.blue,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      item,
                      style: const TextStyle(
                        fontSize: 14,
                        color: Color(0xFF4B5563),
                        height: 1.6,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFooter() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFFEFF6FF),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'JPC Steel',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Color(0xFF1D4ED8),
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'A modern digital environment for invoice acceptance, '
                'competitive discounting and transparent settlement '
                'across Sellers, Buyers and Financiers.',
            style: TextStyle(
              fontSize: 14,
              height: 1.6,
              color: Color(0xFF374151),
            ),
          ),
        ],
      ),
    );
  }
}