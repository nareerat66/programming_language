import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/programming_language.dart';
import '../providers/language_provider.dart';

class AddEditLanguageScreen extends StatefulWidget {
  static const routeName = '/add-edit-language';
  const AddEditLanguageScreen({super.key});

  @override
  _AddEditLanguageScreenState createState() => _AddEditLanguageScreenState();
}

class _AddEditLanguageScreenState extends State<AddEditLanguageScreen> {
  final _formKey = GlobalKey<FormState>();
  var _editedLanguage = ProgrammingLanguage(
    id: '',
    name: '',
    creator: '',
    year: DateTime.now().year,
    type: '',
    description: '',
    codeSample: '',
  );

  var _initValues = {
    'name': '',
    'creator': '',
    'year': '',
    'type': '',
    'description': '',
    'codeSample': '',
  };
  var _isInit = true;

  @override
  void didChangeDependencies() {
    if (_isInit) {
      final languageId = ModalRoute.of(context)!.settings.arguments as String?;
      if (languageId != null) {
        _editedLanguage =
            Provider.of<LanguageProvider>(context, listen: false)
                .findById(languageId);
        _initValues = {
          'name': _editedLanguage.name,
          'creator': _editedLanguage.creator,
          'year': _editedLanguage.year.toString(),
          'type': _editedLanguage.type,
          'description': _editedLanguage.description,
          'codeSample': _editedLanguage.codeSample,
        };
      }
    }
    _isInit = false;
    super.didChangeDependencies();
  }

  Future<void> _saveForm() async {
    final isValid = _formKey.currentState!.validate();
    if (!isValid) {
      return;
    }
    _formKey.currentState!.save();

    final provider = Provider.of<LanguageProvider>(context, listen: false);

    if (_editedLanguage.id.isNotEmpty) {
      await provider.updateLanguage(_editedLanguage);
    } else {
      await provider.addLanguage(_editedLanguage);
    }

    if (mounted) {
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
            _editedLanguage.id.isEmpty ? 'Add Language' : 'Edit Language'),
        backgroundColor: const Color(0xFF6A4747),
        elevation: 0,
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFF6A4747),
              Color(0xFFDBC7C5),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Theme(
            data: Theme.of(context).copyWith(
              //กรอก
              inputDecorationTheme: InputDecorationTheme(
                labelStyle: const TextStyle(color: Colors.white70),
                prefixIconColor: const Color.fromARGB(179, 0, 0, 0),
                hintStyle: const TextStyle(color: Colors.white38),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: Colors.white54),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: Colors.white, width: 2),
                ),
                // Error
                errorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide:
                      const BorderSide(color: Color.fromARGB(255, 0, 0, 0), width: 2),
                ),
                focusedErrorBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide:
                      const BorderSide(color: Color.fromARGB(255, 0, 0, 0), width: 2),
                ),
                errorStyle: const TextStyle(
                    color: Color.fromARGB(255, 0, 0, 0), fontWeight: FontWeight.bold),
              ),
            ),
            child: Form(
              key: _formKey,
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    TextFormField(
                      initialValue: _initValues['name'],
                      style: const TextStyle(color: Colors.white),
                      decoration: const InputDecoration(
                          labelText: 'Language Name',
                          prefixIcon: Icon(Icons.title)),
                      textInputAction: TextInputAction.next,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please provide a name.';
                        }
                        return null;
                      },
                      onSaved: (value) {
                        _editedLanguage = ProgrammingLanguage(
                          id: _editedLanguage.id,
                          name: value!,
                          creator: _editedLanguage.creator,
                          year: _editedLanguage.year,
                          type: _editedLanguage.type,
                          description: _editedLanguage.description,
                          codeSample: _editedLanguage.codeSample,
                        );
                      },
                    ),
                    const SizedBox(height: 10),
                    TextFormField(
                      initialValue: _initValues['creator'],
                      style: const TextStyle(color: Colors.white),
                      decoration: const InputDecoration(
                          labelText: 'Creator',
                          prefixIcon: Icon(Icons.person)),
                      textInputAction: TextInputAction.next,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please provide a creator.';
                        }
                        return null;
                      },
                      onSaved: (value) {
                        _editedLanguage = ProgrammingLanguage(
                          id: _editedLanguage.id,
                          name: _editedLanguage.name,
                          creator: value!,
                          year: _editedLanguage.year,
                          type: _editedLanguage.type,
                          description: _editedLanguage.description,
                          codeSample: _editedLanguage.codeSample,
                        );
                      },
                    ),
                    const SizedBox(height: 10),
                    TextFormField(
                      initialValue: _initValues['year'],
                      style: const TextStyle(color: Colors.white),
                      decoration: const InputDecoration(
                          labelText: 'Year',
                          prefixIcon: Icon(Icons.calendar_today)),
                      textInputAction: TextInputAction.next,
                      keyboardType: TextInputType.number,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter a year.';
                        }
                        if (int.tryParse(value) == null) {
                          return 'Please enter a valid number.';
                        }
                        return null;
                      },
                      onSaved: (value) {
                        _editedLanguage = ProgrammingLanguage(
                          id: _editedLanguage.id,
                          name: _editedLanguage.name,
                          creator: _editedLanguage.creator,
                          year: int.parse(value!),
                          type: _editedLanguage.type,
                          description: _editedLanguage.description,
                          codeSample: _editedLanguage.codeSample,
                        );
                      },
                    ),
                    const SizedBox(height: 10),
                    TextFormField(
                      initialValue: _initValues['type'],
                      style: const TextStyle(color: Colors.white),
                      decoration: const InputDecoration(
                          labelText: 'Language Type',
                          prefixIcon: Icon(Icons.category)),
                      textInputAction: TextInputAction.next,
                      onSaved: (value) {
                        _editedLanguage = ProgrammingLanguage(
                          id: _editedLanguage.id,
                          name: _editedLanguage.name,
                          creator: _editedLanguage.creator,
                          year: _editedLanguage.year,
                          type: value ?? '',
                          description: _editedLanguage.description,
                          codeSample: _editedLanguage.codeSample,
                        );
                      },
                    ),
                    const SizedBox(height: 10),
                    TextFormField(
                      initialValue: _initValues['description'],
                      style: const TextStyle(color: Colors.white),
                      decoration: const InputDecoration(
                          labelText: 'Description',
                          prefixIcon: Icon(Icons.description)),
                      maxLines: 3,
                      keyboardType: TextInputType.multiline,
                      onSaved: (value) {
                        _editedLanguage = ProgrammingLanguage(
                          id: _editedLanguage.id,
                          name: _editedLanguage.name,
                          creator: _editedLanguage.creator,
                          year: _editedLanguage.year,
                          type: _editedLanguage.type,
                          description: value ?? '',
                          codeSample: _editedLanguage.codeSample,
                        );
                      },
                    ),
                    const SizedBox(height: 10),
                    TextFormField(
                      initialValue: _initValues['codeSample'],
                      style: const TextStyle(color: Colors.white),
                      decoration: const InputDecoration(
                          labelText: 'Code Sample',
                          prefixIcon: Icon(Icons.code)),
                      maxLines: 5,
                      keyboardType: TextInputType.multiline,
                      onSaved: (value) {
                        _editedLanguage = ProgrammingLanguage(
                          id: _editedLanguage.id,
                          name: _editedLanguage.name,
                          creator: _editedLanguage.creator,
                          year: _editedLanguage.year,
                          type: _editedLanguage.type,
                          description: _editedLanguage.description,
                          codeSample: value ?? '',
                        );
                      },
                    ),
                    const SizedBox(height: 30),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: _saveForm,
                        icon: const Icon(Icons.save), 
                        label: const Text('Save Language'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                              const Color.fromARGB(255, 237, 233, 232),
                          foregroundColor:
                              Color.fromARGB(255, 61, 34, 34),
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          textStyle: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}