import 'package:flutter/material.dart';

import 'widget/mandatory_field.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  static const Color _brand = Color(0xFF755EB8);
  static const Color _submit = Color(0xFF755EB8);
  static const Color _sheet = Color(0xFFF9F9FA);
  static const Color _fieldBorder = Color(0xFFE6E6EC);
  static const Color _titleDark = Color(0xFF1B1B2A);
  static const Color _labelGrey = Color(0xFF6E7180);
  static const Color _valueGrey = Color(0xFF8A8D9B);
  static const Color _required = Color(0xFFE5484D);
  static const Color _green = Color(0xFF27AE60);

  static const String starbuck ='assets/images/starbuck.png';
  static const String reciept ='assets/images/reciept.png';



  final _formKey = GlobalKey<FormState>();
  final TextEditingController _memo =
      TextEditingController(text: 'Team festive outing lunch');

  String? _category = 'Team Travel';
  String? _location = 'Dubai';

  bool _detailsExpanded = true;
  bool _attempted = false;

  static const _categories = <String>[
    'Team Travel',
    'Client Meeting',
    'Office Supplies',
    'Meals & Entertainment',
  ];
  static const _locations = <String>['Dubai', 'Mumbai', 'Singapore', 'London'];

  bool get _allFilled =>
      _memo.text.trim().isNotEmpty && _category != null && _location != null;

  @override
  void dispose() {
    _memo.dispose();
    super.dispose();
  }

  void _onSubmit() {
    setState(() => _attempted = true);
    if (_formKey.currentState!.validate() && _allFilled) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Expense submitted')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Column(
        children: [
          _buildDarkHeader(context),
          Expanded(
            child: Container(
              decoration: const BoxDecoration(
                color: _sheet,
                borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
              ),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    Expanded(
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.symmetric(vertical: 20, horizontal:  16),
                        child: _buildForm(),
                      ),
                    ),
                    _buildSubmitBar(),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
  Widget _buildDarkHeader(BuildContext context) {
    const textPrim = Color(0xFFFCFCFC);
    const textTert = Color(0xFF9D9FB0);

    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFF1B1726), Color(0xFF000000)],
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
          child: Column(
            children: [
              Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.maybePop(context),
                    child: const Icon(Icons.arrow_back, color: Colors.white),
                  ),
                  const Spacer(),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                    decoration: BoxDecoration(
                      color: Color(0xff30294666),
                      borderRadius: BorderRadius.circular(100),
                    ),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.check_circle_outline,
                            size: 12, color: _brand),
                        SizedBox(width: 4),
                        Text('Ready for Submission',
                            style: TextStyle(color: _brand, fontSize: 10,fontWeight: .w400)),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Container(
                    height: 32,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: Color(0xFF00704A),
                    ),
                    child:Image.asset(starbuck),
                  ),
                  const SizedBox(width: 12),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Starbucks',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                            color: textPrim,
                          )),
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          const Text('28 Sep',
                              style:
                                  TextStyle(fontSize: 11, color: textTert)),
                          Container(
                            margin:
                                const EdgeInsets.symmetric(horizontal: 4),
                            height: 2,
                            width: 2,
                            decoration: const BoxDecoration(
                                shape: BoxShape.circle, color: textTert),
                          ),
                          const Text('12:59 PM',
                              style:
                                  TextStyle(fontSize: 11, color: textTert)),
                        ],
                      ),
                    ],
                  ),
                  const Spacer(),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text('Đ 805.50',
                          style: const TextStyle(
                            color: textPrim,
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          )),
                      const SizedBox(height: 6),
                      const Text('INR 2,334.76',
                          style: TextStyle(color: textTert, fontSize: 11)),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 28),
              _buildVerifiedCard(),
              const SizedBox(height: 16),
              _buildAddMoreButton(),
              const SizedBox(height: 4),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildVerifiedCard() {
    return Container(
      padding: const EdgeInsets.all(1),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: const LinearGradient(
          colors: [Color(0xFF403C47), Color(0xFF4C4B4F), Color(0xFF757587)],
        ),
      ),
      child: Container(
        padding: const EdgeInsets.all(6),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          color: const Color(0xFF30294666),
        ),
        child: Row(
          children: [
            Container(
              height: 60,
              width: 60,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(6),
              ),
              child:Image.asset(reciept),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Row(
                    children: [
                      Icon(Icons.check_circle, size: 14, color: _green),
                      SizedBox(width: 4),
                      Text('Receipt auto-verified',
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              )),
                    ],
                  ),
                  SizedBox(height: 6),
                  Text('Date and amount matched',
                      style:
                          TextStyle(color: Color(0xFFB7B9C7), fontSize: 11)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAddMoreButton() {
    return GestureDetector(
      onTap: () {},
      child: Container(
        width: double.infinity,
        height: 48,
        padding: const .all(6),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: const Color(0xFFAFAFAF),width: 0.33),
        ),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: .circular(8),
gradient: const LinearGradient(colors: [
  Color(0xff302946),
  Color(0xff564A7E),
  Color(0xff302946),
])

          ),
          child: const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.add, color: Colors.white, size: 14),
              SizedBox(width: 8),
              Text('Add More',
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w400)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildForm() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: _fieldBorder),
          ),
          child: Row(
            children: [
              const Text('Expense Type',
                  style: TextStyle(color: _labelGrey, fontSize: 15)),
              const Spacer(),
              const Icon(Icons.credit_card, size: 18, color: _titleDark),
              const SizedBox(width: 6),
              const Text('Cash',
                  style: TextStyle(
                      color: _titleDark,
                      fontSize: 15,
                      fontWeight: FontWeight.w600)),
            ],
          ),
        ),
        const SizedBox(height: 20),

        _fieldLabel('Memo'),
        const SizedBox(height: 8),
        _memoField(),
        const SizedBox(height: 22),

        _fieldLabel('Category'),
        const SizedBox(height: 8),
        _dropdownField(
          value: _category,
          items: _categories,
          hint: 'Select category',
          onChanged: (v) => setState(() => _category = v),
        ),
        const SizedBox(height: 22),

        _fieldLabel('Location'),
        const SizedBox(height: 8),
        _dropdownField(
          value: _location,
          items: _locations,
          hint: 'Select location',
          onChanged: (v) => setState(() => _location = v),
        ),
        const SizedBox(height: 24),

        _expenseDetailsCard(),
        const SizedBox(height: 20),
        _taxDetailsCard(),
        const SizedBox(height: 8),
      ],
    );
  }

  Widget _fieldLabel(String text) {
    return RichText(
      text: TextSpan(
        text: text,
        style: const TextStyle(
            color: _labelGrey, fontSize: 11, fontWeight: FontWeight.w500),
        children: const [
          TextSpan(text: '  *', style: TextStyle(color: _required)),
        ],
      ),
    );
  }

  Widget _memoField() {
    return TextFormField(
      controller: _memo,
      onChanged: (_) => setState(() {}),
      validator: (v) =>
          (v == null || v.trim().isEmpty) ? 'Memo is required' : null,
      style: const TextStyle(
          color: _titleDark, fontSize: 16, fontWeight: FontWeight.w500),
      decoration: InputDecoration(
        filled: true,
        fillColor: Colors.white,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        suffixIcon: _memo.text.trim().isNotEmpty
            ? Container(
                margin: const EdgeInsets.only(right: 12),
                child: const Icon(Icons.check_circle_outline,
                    color: _brand, size: 22),
              )
            : null,
        suffixIconConstraints:
            const BoxConstraints(minWidth: 0, minHeight: 0),
        border: _border(_fieldBorder),
        enabledBorder: _border(_fieldBorder),
        focusedBorder: _border(_brand),
        errorBorder: _border(_required),
        focusedErrorBorder: _border(_required),
      ),
    );
  }

  Widget _dropdownField({
    required String? value,
    required List<String> items,
    required String hint,
    required ValueChanged<String?> onChanged,
  }) {
    return DropdownButtonFormField<String>(
      initialValue: value,
      isExpanded: true,
      icon: const Icon(Icons.keyboard_arrow_down, color: _labelGrey),
      hint: Text(hint, style: const TextStyle(color: _valueGrey)),
      validator: (v) => v == null ? 'This field is required' : null,
      style: const TextStyle(
          color: _titleDark, fontSize: 16, fontWeight: FontWeight.w500),
      decoration: InputDecoration(
        filled: true,
        fillColor: Colors.white,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        border: _border(_fieldBorder),
        enabledBorder: _border(_fieldBorder),
        focusedBorder: _border(_brand),
        errorBorder: _border(_required),
        focusedErrorBorder: _border(_required),
      ),
      items: [
        for (final item in items)
          DropdownMenuItem(value: item, child: Text(item)),
      ],
      onChanged: onChanged,
    );
  }

  OutlineInputBorder _border(Color color) => OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      );

  Widget _expenseDetailsCard() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          InkWell(
            onTap: () => setState(() => _detailsExpanded = !_detailsExpanded),
            borderRadius: BorderRadius.circular(14),
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Row(
                children: [
                  const Text('Expense Details',
                      style: TextStyle(
                          color: Color(0xff0B103A),
                          fontSize: 12,
                          fontWeight: FontWeight.w500)),
                  const Spacer(),
                  Icon(
                    _detailsExpanded
                        ? Icons.keyboard_arrow_up
                        : Icons.keyboard_arrow_down,
                    color: _titleDark,
                  ),
                ],
              ),
            ),
          ),
          if (_detailsExpanded) ...[
            const Divider(height: 1, color: _fieldBorder),
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 10, 18, 14),
              child: Column(
                children: const [
                  _DetailRow(label: 'Bill date', value: '28 March 2024'),
                  _DetailRow(label: 'Expenses type', value: 'Cash'),
                  _DetailRow(
                      label: 'Funding wallet', value: 'Primary Wallet'),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _taxDetailsCard() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(18),
            child: Row(
              children: [
                const Text('Tax Details From Receipt',
                    style: TextStyle(
                        color: Color(0xff0B103A),
                        fontSize: 12,
                        fontWeight: FontWeight.w500)),
                const Spacer(),
                GestureDetector(
                  onTap: () {
                    //TODO:
                  },
                  child: const Text('Edit',
                      style: TextStyle(
                          color: _brand,
                          fontSize: 11,
                          fontWeight: FontWeight.w500)),
                ),
              ],
            ),
          ),
          const Divider(height: 0.75, color: Color(0xffF6F4FA)),
          const Padding(
            padding: EdgeInsets.all( 14),
            child: Column(
              children: [
                _DetailRow(label: 'VAT', value: '34.35'),
                _DetailRow(label: 'Invoice number', value: 'DCF248T2'),
              ],
            ),
          ),
        ],
      ),
    );
  }
  Widget _buildSubmitBar() {
    return Stack(
      clipBehavior: Clip.none,
      alignment: Alignment.topCenter,
      children: [

        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
          height: 92,
          decoration: const BoxDecoration(
            color: Colors.white,
            border: Border(top: BorderSide(color: Color(0xffE2E2E2),width: 0.33))

          ),
          child: ElevatedButton(
            onPressed: _onSubmit,
            style: ElevatedButton.styleFrom(
              backgroundColor: _submit,
              disabledBackgroundColor: _submit.withValues(alpha: 0.5),
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
            ),
            child: const Text('Submit',
                style: TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.w600)),
          ),
        ),

        const Positioned(
          top: -16,
          child: MandatoryFieldsBanner(),
        ),
      ],
    );
  }
}

class _DetailRow extends StatelessWidget {
  final String label;
  final String value;
  const _DetailRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 9),
      child: Row(
        children: [
          Text(label,
              style: const TextStyle(
                  color: Color(0xff6D7089), fontSize: 12)),
          const Spacer(),
          Text(value,
              style: const TextStyle(
                  color: Color(0xff3C4061),
                  fontSize: 12,
                  fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }
}
