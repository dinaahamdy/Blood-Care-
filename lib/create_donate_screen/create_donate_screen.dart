
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

class CreateDonateScreen extends StatefulWidget {
  const CreateDonateScreen({super.key});

  @override
  State<CreateDonateScreen> createState() =>
      _CreateDonateScreenState();
}

class _CreateDonateScreenState extends State<CreateDonateScreen> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _bloodController = TextEditingController();
  final _ageController = TextEditingController();
  final _genderController = TextEditingController();
  final _locationController = TextEditingController();
  final _phoneController = TextEditingController();
  final _emailController = TextEditingController();
  final _aboutController = TextEditingController();

  bool _isEditing = false;
  bool _isLoading = true;
  bool _isSaving = false;
  bool _isWillingToDonate = true;
  bool _hasSavedProfile = false;

  static const Color primaryColor = Color(0xFFD32F2F);

  @override
  void initState() {
    super.initState();
    _loadProfile();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _bloodController.dispose();
    _ageController.dispose();
    _genderController.dispose();
    _locationController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _aboutController.dispose();
    super.dispose();
  }

  Future<void> _loadProfile() async {
    final prefs = await SharedPreferences.getInstance();

    if (!mounted) return;

    setState(() {
      _nameController.text =
          prefs.getString('profile_name') ?? 'Jane Cooper';
      _bloodController.text =
          prefs.getString('profile_blood') ?? 'O+';
      _ageController.text =
          prefs.getString('profile_age') ?? '30';
      _genderController.text =
          prefs.getString('profile_gender') ?? 'Female';
      _locationController.text =
          prefs.getString('profile_location') ?? 'Dhaka, Bangladesh';
      _phoneController.text =
          prefs.getString('profile_phone') ?? '+880 123456789';
      _emailController.text =
          prefs.getString('profile_email') ?? 'jane@example.com';
      _aboutController.text =
          prefs.getString('profile_about') ??
              'I am happy to help others by donating blood.';
      _isWillingToDonate =
          prefs.getBool('profile_donate') ?? true;

      _hasSavedProfile = prefs.getBool('profile_saved') ?? false;
      _isLoading = false;
    });
  }

  void _startEditing() {
    setState(() {
      _isEditing = true;
    });
  }

  Future<void> _saveProfile() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isSaving = true;
    });

    try {
      final prefs = await SharedPreferences.getInstance();

      await prefs.setString('profile_name', _nameController.text.trim());
      await prefs.setString('profile_blood', _bloodController.text.trim());
      await prefs.setString('profile_age', _ageController.text.trim());
      await prefs.setString('profile_gender', _genderController.text.trim());
      await prefs.setString(
        'profile_location',
        _locationController.text.trim(),
      );
      await prefs.setString('profile_phone', _phoneController.text.trim());
      await prefs.setString('profile_email', _emailController.text.trim());
      await prefs.setString('profile_about', _aboutController.text.trim());
      await prefs.setBool('profile_donate', _isWillingToDonate);
      await prefs.setBool('profile_saved', true);

      if (!mounted) return;

      setState(() {
        _isEditing = false;
        _isSaving = false;
        _hasSavedProfile = true;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Changes saved successfully!'),
          backgroundColor: Colors.green,
          behavior: SnackBarBehavior.floating,
        ),
      );
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _isSaving = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Could not save changes. Please try again.'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  Future<void> _cancelEditing() async {
    setState(() {
      _isLoading = true;
    });

    await _loadProfile();

    if (!mounted) return;

    setState(() {
      _isEditing = false;
    });
  }

  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12, top: 22),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: Color(0xFF252525),
        ),
      ),
    );
  }

  Widget _profileField({
    required String label,
    required TextEditingController controller,
    required IconData icon,
    String? hint,
    TextInputType keyboardType = TextInputType.text,
    String? Function(String?)? validator,
  }) {
    if (!_isEditing) {
      return Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.grey.shade50,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade200),
        ),
        child: Row(
          children: [
            Icon(icon, color: primaryColor, size: 21),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: TextStyle(
                      color: Colors.grey.shade600,
                      fontSize: 12,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    controller.text.isEmpty ? 'Not provided' : controller.text,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        validator: validator ??
            (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Please enter $label';
              }
              return null;
            },
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
          prefixIcon: Icon(icon, color: primaryColor),
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.grey.shade300),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(
              color: primaryColor,
              width: 1.5,
            ),
          ),
        ),
      ),
    );
  }

  Widget _aboutField() {
    if (!_isEditing) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.grey.shade50,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade200),
        ),
        child: Text(
          _aboutController.text.isEmpty
              ? 'No description added yet.'
              : _aboutController.text,
          style: const TextStyle(fontSize: 15, height: 1.6),
        ),
      );
    }

    return TextFormField(
      controller: _aboutController,
      maxLines: 4,
      decoration: InputDecoration(
        hintText: 'Tell us something about yourself...',
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }

  Future<void> _openSocial(String url) async {
    final uri = Uri.parse(url);

    try {
      final launched = await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );

      if (!launched && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Could not open this link.')),
        );
      }
    } catch (_) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not open this link.')),
      );
    }
  }

Widget _socialButton(FaIconData icon, String url) {
    return InkWell(
      onTap: () => _openSocial(url),
      borderRadius: BorderRadius.circular(14),
      child: Container(
        width: 48,
        height: 48,
        decoration: BoxDecoration(
          color: primaryColor.withOpacity(0.08),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Center(child: FaIcon(icon, color: primaryColor, size: 22)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(
        body: Center(
          child: CircularProgressIndicator(color: primaryColor),
        ),
      );
    }

    return Scaffold(
      backgroundColor: const Color(0xFFF8F8F8),
      appBar: AppBar(
        title: const Text(
          'Create Donot Blood',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: primaryColor,
        foregroundColor: Colors.white,
        elevation: 0,
      ),
      body: SafeArea(
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              _sectionTitle('Donation Availability'),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(14),
                ),
                child: SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text(
                    'Are you sure Willing  donet blood '
                        'with below information ',

                    style: TextStyle(fontWeight: FontWeight.w100),
                  ),
                  subtitle: Text(
                    _isWillingToDonate
                        ? 'You are available to donate.'
                        : 'You are currently unavailable.',
                  ),
                  value: _isWillingToDonate,
                  activeColor: primaryColor,
                  onChanged: _isEditing
                      ? (value) {
                          setState(() {
                            _isWillingToDonate = value;
                          });
                        }
                      : null,
                ),
              ),

              _sectionTitle('Personal Information'),
              _profileField(
                label: 'Full Name',
                controller: _nameController,
                icon: Icons.person_outline,
              ),
              _profileField(
                label: 'Blood Group',
                controller: _bloodController,
                icon: Icons.bloodtype_outlined,
                hint: 'Example: O+',
              ),
              _profileField(
                label: 'Age',
                controller: _ageController,
                icon: Icons.cake_outlined,
                keyboardType: TextInputType.number,
                validator: (value) {
                  final age = int.tryParse(value?.trim() ?? '');
                  if (age == null || age < 18 || age > 100) {
                    return 'Enter a valid age (18–100)';
                  }
                  return null;
                },
              ),
              _profileField(
                label: 'Gender',
                controller: _genderController,
                icon: Icons.wc_outlined,
              ),
              _profileField(
                label: 'Location',
                controller: _locationController,
                icon: Icons.location_on_outlined,
              ),

              _sectionTitle('Contact Information'),
              _profileField(
                label: 'Phone Number',
                controller: _phoneController,
                icon: Icons.phone_outlined,
                keyboardType: TextInputType.phone,
              ),
              _profileField(
                label: 'Email Address',
                controller: _emailController,
                icon: Icons.email_outlined,
                keyboardType: TextInputType.emailAddress,
                validator: (value) {
                  final email = value?.trim() ?? '';
                  if (!RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$')
                      .hasMatch(email)) {
                    return 'Enter a valid email address';
                  }
                  return null;
                },
              ),

              _sectionTitle('About You'),
              _aboutField(),

              _sectionTitle('Connect With Me'),
              Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
              _socialButton(
              FontAwesomeIcons.facebookF,
              'https://www.facebook.com/',
              ),
              _socialButton(
              FontAwesomeIcons.twitter,
              'https://x.com/',
              ),
              _socialButton(
              FontAwesomeIcons.telegram,
              'https://telegram.org/',
              ),
              _socialButton(

              FontAwesomeIcons.linkedinIn,
              'https://www.linkedin.com/',
              ),
              ],
              ),

              const SizedBox(height: 28),

            ],
          ),
        ),
      ),
    );
  }
}