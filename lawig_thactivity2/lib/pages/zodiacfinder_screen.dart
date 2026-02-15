import 'package:flutter/material.dart';
import 'package:lawig_thactivity2/widgets/custom_elevated_button.dart';
import 'package:lawig_thactivity2/widgets/custom_text_field.dart';

class ZodiacFinderPage extends StatefulWidget {
    const ZodiacFinderPage({super.key});

    @override
    State<ZodiacFinderPage> createState() => _ZodiacFinderPageState();
}

class _ZodiacFinderPageState extends State<ZodiacFinderPage> {

    //Define TextEditingController
    final TextEditingController _name = TextEditingController();
    final TextEditingController _age = TextEditingController();

    @override
    void dispose() {
        _name.dispose();
        _age.dispose();
        super.dispose();
    }

    final List<String> _months = [
        "January", "February", "March", "April", "May", "June",
        "July", "August", "September", "October", "November", "December"
    ];
    

    String? _selectedMonth; // Stores the month
    String _errorMessage = ""; // Stores error text for the Container

        // --- Logic to Show Zodiac ---
            void _showZodiacDialog() {
        // 1. Validation Logic
        if (_name.text.isEmpty ||
            _age.text.isEmpty ||
            _selectedMonth == null) {
            setState(() {
            _errorMessage =
                "Please fill in all fields (Name, Age, and Month)!";
            });
            return;
        }

        // Clear error if valid
        setState(() {
            _errorMessage = "";
        });

        // 2. Determine Zodiac (Simplified based on month)
        String zodiac = "";
        String traits = "";

        switch (_selectedMonth) {
            case "January":
            zodiac = "Capricorn / Aquarius";
            traits = "Ambitious & Independent";
            break;
            case "February":
            zodiac = "Aquarius / Pisces";
            traits = "Creative & Compassionate";
            break;
            case "March":
            zodiac = "Pisces / Aries";
            traits = "Imaginative & Courageous";
            break;
            case "April":
            zodiac = "Aries / Taurus";
            traits = "Determined & Reliable";
            break;
            case "May":
            zodiac = "Taurus / Gemini";
            traits = "Patient & Adaptable";
            break;
            case "June":
            zodiac = "Gemini / Cancer";
            traits = "Curious & Intuitive";
            break;
            case "July":
            zodiac = "Cancer / Leo";
            traits = "Protective & Charismatic";
            break;
            case "August":
            zodiac = "Leo / Virgo";
            traits = "Confident & Analytical";
            break;
            case "September":
            zodiac = "Virgo / Libra";
            traits = "Practical & Diplomatic";
            break;
            case "October":
            zodiac = "Libra / Scorpio";
            traits = "Fair & Passionate";
            break;
            case "November":
            zodiac = "Scorpio / Sagittarius";
            traits = "Intense & Optimistic";
            break;
            case "December":
            zodiac = "Sagittarius / Capricorn";
            traits = "Adventurous & Disciplined";
            break;
        }

        // 3. Show Alert Dialog
        showDialog(
            context: context,
            builder: (context) {
            return AlertDialog(
                title: Text("Hello, ${_name.text}!"),
                content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                    const Icon(
                    Icons.auto_awesome,
                    color: Colors.amber,
                    size: 50,
                    ),
                    const SizedBox(height: 10),
                    Text(
                    "Age: ${_age.text}",
                    style: const TextStyle(
                        fontWeight: FontWeight.bold,
                    ),
                    ),
                    const Divider(),
                    Text("Your Month: $_selectedMonth"),
                    const SizedBox(height: 10),
                    Text(
                    "Zodiac: $zodiac",
                    style: const TextStyle(
                        fontSize: 18,
                        color:  Color.fromARGB(255, 156, 11, 0),
                        fontWeight: FontWeight.bold,
                    ),
                    ),
                    Text(
                    "Traits: $traits",
                    style: const TextStyle(
                        fontStyle: FontStyle.italic,
                    ),
                    ),
                ],
                ),
                actions: [
                TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: const Text("Awesome!"),
                ),
                ],
            );
            },
        );
        }

        // --- Logic to Clear Data ---
        void _clearData() {
        setState(() {
            _name.clear();
            _age.clear();
            _selectedMonth = null;
            _errorMessage = "";
        });
        }

    //UI Composition for the ZodiacFinderage
    @override
    Widget build(BuildContext context) {
        return Scaffold(
            appBar: AppBar(
                title: Center(
                    child: Text('Zodiac Finder',
                    style: TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                    ),),
                ),
                backgroundColor: const Color.fromARGB(255, 155, 0, 52),
                foregroundColor: Colors.white,
            ),
            body: Center(
                child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 30,),
                    child: Column(
                        children: [
                            CircleAvatar(
                                backgroundImage: AssetImage('assets/images/zodiac_logo.png'),
                                radius: 60,),
                            SizedBox(height: 20,),
                            Text('What is Your Zodiac?',
                            style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 25,
                                ),
                            ),
                            Text('Discover your Cosmic Personality!',
                            style: TextStyle(
                                color: const Color.fromARGB(255, 88, 88, 88),
                                fontSize: 15,
                                ),
                            ),
                            SizedBox(height: 15,),
                            Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 40.0),
                                child: Divider(
                                    thickness: 3,
                                    color: const Color.fromARGB(255, 201, 196, 196),
                                ),
                            ),
                            SizedBox(height: 15,),
                            if (_errorMessage.isNotEmpty)
                                    Padding(
                                        padding: const EdgeInsets.symmetric(horizontal: 40),
                                        child: Container(
                                        width: double.infinity,
                                        padding: const EdgeInsets.all(12),
                                        margin: const EdgeInsets.only(bottom: 20),
                                        decoration: BoxDecoration(
                                            color: Colors.red.shade100,
                                            borderRadius: BorderRadius.circular(8),
                                            border: Border.all(color: Colors.red),
                                        ),
                                        child: Row(
                                            children: [
                                            const Icon(Icons.error_outline, color: Colors.red),
                                            const SizedBox(width: 10),
                                            Expanded(
                                                child: Text(
                                                _errorMessage,
                                                style: const TextStyle(
                                                    color: Colors.red,
                                                    fontWeight: FontWeight.bold,
                                                ),
                                                ),
                                            ),
                                            ],
                                        ),
                                        ),
                                    ),

                            CustomTextField(
                                controller: _name, 
                                textInputType: TextInputType.text, 
                                label: 'Full Name', 
                                icon: Icons.person,
                                ),

                            CustomTextField(
                                controller: _age, 
                                textInputType: TextInputType.number, 
                                label: 'Age', 
                                icon: Icons.cake),

                            Padding(
                                padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 8.0),
                                    child: DropdownButtonFormField<String>(
                                        decoration: InputDecoration(
                                            labelText: "Birth Month",
                                            prefixIcon: Icon(
                                                Icons.calendar_month,
                                                color: const Color.fromARGB(255, 156, 11, 0),
                                            ),
                                            prefixIconColor: Theme.of(context).colorScheme.primary,
                                            border: OutlineInputBorder(
                                                borderRadius: BorderRadius.circular(10,), 
                                            ),
                                        ),
                                            initialValue: _selectedMonth,
                                                items: _months.map((month) {
                                                    return DropdownMenuItem(
                                                        value: month,
                                                        child: Text(month),
                                                        );
                                                    }).toList(),
                                                onChanged: (value) {
                                                setState(() {
                                                _selectedMonth = value;
                                });
                                },
                                ),
                                ),
                                SizedBox(height: 20,),
                                    Row(
                                    children: [
                                        Expanded(
                                        child: MyButton(
                                            text: 'Find Zodiac', 
                                            onPressed: _showZodiacDialog, 
                                            color: const Color.fromARGB(255, 131, 0, 39)),
                                        ),
                                    ],
                                ),
                                
                                SizedBox(height: 10,),
                                        Row(
                                        children: [
                                            Expanded(
                                            child: MyButton(
                                                text: 'Clear', 
                                                onPressed: _clearData, 
                                                color: const Color.fromARGB(255, 163, 161, 161)),
                                            ),
                                        ],
                                    ),
                        ],
                    ),
                ),
            ),
                    bottomNavigationBar: Container(
                        margin: const EdgeInsets.only(bottom: 15),
                        child: const Text(
                            "Version 1.0.0 | Developed by Myreniee",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                                color: Colors.grey,
                            ),
                        ),
                        ),

                );
    }
}