import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(const PortfolioApp());
}

class PortfolioApp extends StatelessWidget {
  const PortfolioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sanjay C - Accountant',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        fontFamily: 'Inter',
      ),
      home: const PortfolioHomePage(),
    );
  }
}

class PortfolioHomePage extends StatefulWidget {
  const PortfolioHomePage({super.key});

  @override
  State<PortfolioHomePage> createState() => _PortfolioHomePageState();
}

class _PortfolioHomePageState extends State<PortfolioHomePage> {
  final ScrollController _scrollController = ScrollController();
  int _currentIndex = 0;

  void _launchURL(String url) async {
    if (await canLaunchUrl(Uri.parse(url))) {
      await launchUrl(Uri.parse(url));
    }
  }

  void _sendEmail() async {
    final Uri emailLaunchUri = Uri(
      scheme: 'mailto',
      path: 'sanjaycsanju78@gmail.com',
    );
    if (await canLaunchUrl(emailLaunchUri)) {
      await launchUrl(emailLaunchUri);
    }
  }

  void _callPhone() async {
    final Uri phoneLaunchUri = Uri(
      scheme: 'tel',
      path: '+919656125668',
    );
    if (await canLaunchUrl(phoneLaunchUri)) {
      await launchUrl(phoneLaunchUri);
    }
  }

  void _scrollToSection(int index) {
    final sectionHeights = [0.0, 600.0, 1200.0, 1800.0, 2400.0];
    _scrollController.animateTo(
      sectionHeights[index],
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        controller: _scrollController,
        child: Column(
          children: [
            // Header Section
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Colors.blue.shade900,
                    Colors.blue.shade700,
                    Colors.blue.shade500,
                  ],
                ),
              ),
              child: SafeArea(
                child: Column(
                  children: [
                    // Navigation
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'SANJAY.C',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        // Mobile Menu
                        if (MediaQuery.of(context).size.width < 768)
                          IconButton(
                            onPressed: () {
                              showModalBottomSheet(
                                context: context,
                                backgroundColor: Colors.transparent,
                                builder: (context) => _buildMobileMenu(),
                              );
                            },
                            icon: Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.2),
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(
                                    color: Colors.white.withOpacity(0.3)),
                              ),
                              child: const Icon(Icons.menu,
                                  color: Colors.white, size: 24),
                            ),
                          )
                        else
                          Row(
                            children: [
                              _buildNavItem('Home', 0),
                              _buildNavItem('About', 1),
                              _buildNavItem('Experience', 2),
                              _buildNavItem('Skills', 3),
                              _buildNavItem('Contact', 4),
                            ],
                          ),
                      ],
                    ),
                    const SizedBox(height: 60),
                    // Hero Section
                    Column(
                      children: [
                        Container(
                          width: 120,
                          height: 120,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: Colors.white, width: 3),
                            color: Colors.grey.shade300,
                          ),
                          child: ClipOval(
                            child: Image.asset(
                              'assets/images/profile.jpeg',
                              fit: BoxFit.cover,
                              width: 120,
                              height: 120,
                              errorBuilder: (context, error, stackTrace) {
                                return const Icon(
                                  Icons.person,
                                  size: 60,
                                  color: Colors.blue,
                                );
                              },
                            ),
                          ),
                        ),
                        const SizedBox(height: 30),
                        const Text(
                          'SANJAY.C',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 36,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 10),
                        const Text(
                          'Professional Accountant',
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 20,
                          ),
                        ),
                        const SizedBox(height: 20),
                        const Text(
                          'Dedicated and detail-oriented Accountant with proven experience in handling various accounting tasks. Adept at maintaining accuracy in financial transactions and ensuring adherence to accounting principles.',
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 16,
                            height: 1.6,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 30),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            ElevatedButton(
                              onPressed: () {
                                _scrollToSection(1);
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.white,
                                foregroundColor: Colors.blue.shade700,
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 30, vertical: 15),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(25),
                                ),
                              ),
                              child: const Text(
                                'View My Work',
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            const SizedBox(width: 20),
                            OutlinedButton(
                              onPressed: _sendEmail,
                              style: OutlinedButton.styleFrom(
                                foregroundColor: Colors.white,
                                side: const BorderSide(color: Colors.white),
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 30, vertical: 15),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(25),
                                ),
                              ),
                              child: const Text('Contact Me'),
                            ),
                          ],
                        ),
                        const SizedBox(height: 50),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            // About Section
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 80),
              width: double.infinity,
              child: Column(
                children: [
                  const Text(
                    'About Me',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Container(
                    width: 60,
                    height: 4,
                    color: Colors.blue,
                  ),
                  const SizedBox(height: 40),
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 1000),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (MediaQuery.of(context).size.width > 768)
                          Expanded(
                            flex: 1,
                            child: Container(
                              margin: const EdgeInsets.only(right: 40),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    'Personal Info',
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 20),
                                  _buildInfoItem('Phone', '+919656125668'),
                                  _buildInfoItem(
                                      'Email', 'sanjaycsanju78@gmail.com'),
                                  _buildInfoItem('Address',
                                      'Cherukara House, Melattur Po, Athani, Malappuram, Kerala, India - 679326'),
                                  _buildInfoItem('Passport', 'V6884411'),
                                  const SizedBox(height: 30),
                                  const Text(
                                    'Languages',
                                    style: TextStyle(
                                      fontSize: 20,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 15),
                                  _buildLanguageItem('English'),
                                  _buildLanguageItem('Malayalam'),
                                  _buildLanguageItem('Hindi'),
                                  _buildLanguageItem('Tamil'),
                                ],
                              ),
                            ),
                          ),
                        Expanded(
                          flex: 2,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Professional Summary',
                                style: TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 20),
                              const Text(
                                'Dedicated and detail-oriented Accountant with proven experience in handling various accounting tasks. Adept at maintaining accuracy in financial transactions, preparing reports, and ensuring adherence to accounting principles. Seeking to contribute to a dynamic financial team in a challenging role to support efficient financial operations and foster long-term success.',
                                style: TextStyle(
                                  fontSize: 16,
                                  height: 1.6,
                                  color: Colors.grey,
                                ),
                              ),
                              const SizedBox(height: 30),
                              // Education
                              const Text(
                                'Education',
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 15),
                              _buildEducationItem(
                                'B.COM Co-operation',
                                'University of Calicut',
                                '2020',
                              ),
                              _buildEducationItem(
                                'Plus Two',
                                'Higher Secondary Examination Kerala',
                                '2017',
                              ),
                              const SizedBox(height: 30),
                              // Training
                              const Text(
                                'Training & Certifications',
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 15),
                              Wrap(
                                spacing: 10,
                                runSpacing: 10,
                                children: [
                                  _buildTrainingChip(
                                      'PGDPA - Practical Accounting'),
                                  _buildTrainingChip('Manual Accounting'),
                                  _buildTrainingChip(
                                      'Tally Prime & Tally ERP 9'),
                                  _buildTrainingChip(
                                      'Online/Offline Bank Transactions'),
                                  _buildTrainingChip('Microsoft Office Suite'),
                                  _buildTrainingChip('ShareSoft'),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            // Experience Section
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 80),
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.grey.shade50,
              ),
              child: Column(
                children: [
                  const Text(
                    'Professional Experience',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Container(
                    width: 60,
                    height: 4,
                    color: Colors.blue,
                  ),
                  const SizedBox(height: 50),
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 800),
                    child: Container(
                      padding: const EdgeInsets.all(30),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(15),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.1),
                            blurRadius: 20,
                            offset: const Offset(0, 10),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                width: 50,
                                height: 50,
                                decoration: BoxDecoration(
                                  color: Colors.blue.shade50,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: const Icon(
                                  Icons.work,
                                  color: Colors.blue,
                                ),
                              ),
                              const SizedBox(width: 20),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      'Accountant',
                                      style: TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Text(
                                      'New PA Enterprises (FMCG), Perinthalmanna • 03/2022 - Present',
                                      style: TextStyle(
                                        color: Colors.grey.shade600,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 30),
                          const Text(
                            'Key Responsibilities:',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 15),
                          Column(
                            children: [
                              _buildResponsibilityItem(
                                  'Post and process journal entries to ensure accurate recording of business transactions'),
                              _buildResponsibilityItem(
                                  'Update accounts receivable, issue invoices, and manage accounts payable with reconciliations'),
                              _buildResponsibilityItem(
                                  'Prepare balance sheet, income statements, and other financial statements according to guidelines'),
                              _buildResponsibilityItem(
                                  'Review expenses and financial documents as assigned'),
                              _buildResponsibilityItem(
                                  'Update financial data in databases to ensure accuracy and accessibility'),
                              _buildResponsibilityItem(
                                  'Prepare and submit weekly/monthly reports for timely decision-making'),
                              _buildResponsibilityItem(
                                  'Assist senior accountants in monthly/yearly closings'),
                              _buildResponsibilityItem(
                                  'Handle all types of bank transactions'),
                              _buildResponsibilityItem(
                                  'Manage staff files and payroll preparation'),
                              _buildResponsibilityItem(
                                  'Maintain purchase & sales including stock register'),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Skills Section
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 80),
              width: double.infinity,
              child: Column(
                children: [
                  const Text(
                    'Skills & Expertise',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Container(
                    width: 60,
                    height: 4,
                    color: Colors.blue,
                  ),
                  const SizedBox(height: 50),
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 1000),
                    child: Wrap(
                      spacing: 20,
                      runSpacing: 20,
                      children: [
                        _buildSkillCard(
                          'Accounting Software',
                          'Tally Prime, Tally ERP 9',
                          Icons.account_balance,
                        ),
                        _buildSkillCard(
                          'Microsoft Office',
                          'Excel, Word, PowerPoint',
                          Icons.computer,
                        ),
                        _buildSkillCard(
                          'Bookkeeping',
                          'Financial record maintenance',
                          Icons.book,
                        ),
                        _buildSkillCard(
                          'Bank Transactions',
                          'Online & offline banking',
                          Icons.payment,
                        ),
                        _buildSkillCard(
                          'Payroll Management',
                          'Staff files and salary processing',
                          Icons.people,
                        ),
                        _buildSkillCard(
                          'Financial Reporting',
                          'Balance sheets, Income statements',
                          Icons.bar_chart,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 40),
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 800),
                    child: Container(
                      padding: const EdgeInsets.all(30),
                      decoration: BoxDecoration(
                        color: Colors.blue.shade50,
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Column(
                        children: [
                          const Text(
                            'Personal Skills',
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 20),
                          Wrap(
                            spacing: 15,
                            runSpacing: 15,
                            alignment: WrapAlignment.center,
                            children: [
                              _buildPersonalSkillChip(
                                  'Excellent Attention to Detail'),
                              _buildPersonalSkillChip('Time Management'),
                              _buildPersonalSkillChip('Leadership'),
                              _buildPersonalSkillChip('Team Player'),
                              _buildPersonalSkillChip('Self Motivated'),
                              _buildPersonalSkillChip('Adaptable'),
                              _buildPersonalSkillChip('Good Listener'),
                              _buildPersonalSkillChip(
                                  'Excellent Communication'),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Contact Section
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 80),
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Colors.blue.shade900,
                    Colors.blue.shade700,
                    Colors.blue.shade500,
                  ],
                ),
              ),
              child: Column(
                children: [
                  const Text(
                    'Get In Touch',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Container(
                    width: 60,
                    height: 4,
                    color: Colors.white,
                  ),
                  const SizedBox(height: 50),
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 600),
                    child: Column(
                      children: [
                        ContactCard(
                          icon: Icons.phone,
                          title: 'Phone',
                          subtitle: '+919656125668',
                          onTap: _callPhone,
                        ),
                        const SizedBox(height: 20),
                        ContactCard(
                          icon: Icons.email,
                          title: 'Email',
                          subtitle: 'sanjaycsanju78@gmail.com',
                          onTap: _sendEmail,
                        ),
                        const SizedBox(height: 20),
                        ContactCard(
                          icon: Icons.location_on,
                          title: 'Address',
                          subtitle:
                              'Cherukara House, Melattur Po, Athani, Malappuram, Kerala, India - 679326',
                          onTap: () {},
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 40),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Instagram link
                      IconButton(
                        onPressed: () {
                          _launchURL(
                              'https://www.instagram.com/_.sanju.__._?igsh=NXhtOGswNzRxNThu');
                        },
                        icon: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          // child: const Icon(
                          //   Icons.camera_alt,
                          //   color: Colors.pink,
                          // ),
                          child: Image.asset(
                            'assets/images/instagram.png',
                            width: 24,
                            height: 24,
                            errorBuilder: (context, error, stackTrace) {
                              return const Icon(
                                Icons.camera_alt,
                                color: Colors.pink,
                              );
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  const Text(
                    '© 2024 Sanjay C. All rights reserved.',
                    style: TextStyle(
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMobileMenu() {
    return Container(
      height: 350, // Fixed height to prevent overflow
      decoration: BoxDecoration(
        color: Colors.blue.shade900,
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(25),
          topRight: Radius.circular(25),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 20,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: Column(
        children: [
          // Drag handle
          Container(
            margin: const EdgeInsets.only(top: 10, bottom: 10),
            width: 40,
            height: 5,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.5),
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          // Menu title
          const Text(
            'Navigation Menu',
            style: TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 20),
          // Menu items
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              children: [
                _buildMobileNavItem('Home', Icons.home, 0),
                const SizedBox(height: 10),
                _buildMobileNavItem('About', Icons.person, 1),
                const SizedBox(height: 10),
                _buildMobileNavItem('Experience', Icons.work, 2),
                const SizedBox(height: 10),
                _buildMobileNavItem('Skills', Icons.star, 3),
                const SizedBox(height: 10),
                _buildMobileNavItem('Contact', Icons.contact_mail, 4),
              ],
            ),
          ),
          const SizedBox(height: 20),
          // Close button
          Container(
            margin: const EdgeInsets.only(bottom: 20, left: 20, right: 20),
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.white,
                foregroundColor: Colors.blue.shade700,
                padding: const EdgeInsets.symmetric(vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
              child: const Text(
                'Close Menu',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMobileNavItem(String title, IconData icon, int index) {
    return Container(
      decoration: BoxDecoration(
        color: _currentIndex == index
            ? Colors.white.withOpacity(0.2)
            : Colors.transparent,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Colors.white.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: ListTile(
        onTap: () {
          setState(() {
            _currentIndex = index;
          });
          _scrollToSection(index);
          Navigator.pop(context); // Close the menu after selection
        },
        leading: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: _currentIndex == index
                ? Colors.white
                : Colors.white.withOpacity(0.1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(
            icon,
            color: _currentIndex == index ? Colors.blue.shade700 : Colors.white,
            size: 20,
          ),
        ),
        title: Text(
          title,
          style: TextStyle(
            color: Colors.white,
            fontSize: 16,
            fontWeight:
                _currentIndex == index ? FontWeight.bold : FontWeight.normal,
          ),
        ),
        trailing: _currentIndex == index
            ? Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
              )
            : null,
      ),
    );
  }

  Widget _buildNavItem(String title, int index) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: TextButton(
        onPressed: () {
          setState(() {
            _currentIndex = index;
          });
          _scrollToSection(index);
        },
        style: TextButton.styleFrom(
          foregroundColor: Colors.white,
        ),
        child: Text(
          title,
          style: TextStyle(
            fontWeight:
                _currentIndex == index ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ),
    );
  }

  Widget _buildInfoItem(String title, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.grey,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            value,
            style: const TextStyle(
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLanguageItem(String language) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              color: Colors.blue,
              borderRadius: BorderRadius.circular(4),
            ),
          ),
          const SizedBox(width: 10),
          Text(language),
        ],
      ),
    );
  }

  Widget _buildEducationItem(String degree, String institution, String year) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: Colors.blue.shade50,
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Icon(
              Icons.school,
              color: Colors.blue,
            ),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  degree,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                Text(
                  institution,
                  style: TextStyle(
                    color: Colors.grey.shade600,
                  ),
                ),
              ],
            ),
          ),
          Text(
            year,
            style: TextStyle(
              color: Colors.grey.shade600,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTrainingChip(String training) {
    return Chip(
      label: Text(training),
      backgroundColor: Colors.blue.shade50,
      labelStyle: const TextStyle(color: Colors.blue),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
    );
  }

  Widget _buildResponsibilityItem(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(top: 6, right: 10),
            width: 6,
            height: 6,
            decoration: BoxDecoration(
              color: Colors.blue,
              borderRadius: BorderRadius.circular(3),
            ),
          ),
          Expanded(
            child: Text(
              text,
              style: TextStyle(
                fontSize: 14,
                height: 1.4,
                color: Colors.grey.shade700,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSkillCard(String title, String subtitle, IconData icon) {
    return Container(
      width: MediaQuery.of(context).size.width > 768 ? 300 : double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: Colors.blue.shade50,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, color: Colors.blue),
          ),
          const SizedBox(height: 15),
          Text(
            title,
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 10),
          Text(
            subtitle,
            style: TextStyle(
              color: Colors.grey.shade600,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildPersonalSkillChip(String skill) {
    return Chip(
      label: Text(skill),
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
    );
  }
}

class ContactCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const ContactCard({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      child: ListTile(
        leading: Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: Colors.blue.shade50,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: Colors.blue),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Text(subtitle),
        onTap: onTap,
      ),
    );
  }
}
