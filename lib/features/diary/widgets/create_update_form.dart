import 'package:diary_app/core/constants/app_colors.dart';
import 'package:diary_app/data/models/diary_entry.dart';
import 'package:diary_app/features/diary/providers/diary_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:reactive_forms/reactive_forms.dart';
import '../../../core/widgets/status_dialogs.dart';
import '../../auth/providers/auth_provider.dart';
import 'form_components/content_text_field.dart';
import 'form_components/date_picker_field.dart';
import 'form_components/save_button.dart';
import 'form_components/title_text_field.dart';

class CreateUpdateForm extends StatefulWidget {
  final DiaryEntry? entry;

  const CreateUpdateForm({super.key, this.entry});

  @override
  State<CreateUpdateForm> createState() => _CreateUpdateFormState();
}

class _CreateUpdateFormState extends State<CreateUpdateForm> {
  late DateTime _selectedDate;
  late FormGroup form;

  @override
  void initState() {
    super.initState();
    final isEditMode = widget.entry != null;
    _selectedDate = isEditMode ? widget.entry!.date : DateTime.now();
    form = FormGroup({
      'title': FormControl<String>(
        value: isEditMode ? widget.entry!.title : null,
        validators: [Validators.required],
      ),
      'content': FormControl<String>(
        value: isEditMode ? widget.entry!.content : null,
        validators: [Validators.required],
      ),
    });
  }

  Future<void> _saveEntry() async {
    if (!form.valid) return;

    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    final diaryProvider = Provider.of<DiaryProvider>(context, listen: false);

    if (authProvider.currentUserId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Error: No user logged in.')),
      );
      return;
    }
    final entryToSave = DiaryEntry(
      id: widget.entry?.id,
      userId: authProvider.currentUserId!,
      title: form.control('title').value as String,
      content: form.control('content').value as String,
      date: _selectedDate,
    );

    await diaryProvider.saveEntry(entryToSave);

    if (!mounted) return;

    await showSuccessDialog(
      context: context,
      title: 'Memory Saved!',
      content: 'Your memory has been saved successfully.',
      onConfirm: () {
        Navigator.of(context).pop();
        Navigator.of(context).pop();
      },
    );
  }

  Future<void> _pickDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: AppColors.primary,
              onPrimary: Colors.white,
              onSurface: Colors.black,
            ),
            textButtonTheme: TextButtonThemeData(
              style: TextButton.styleFrom(foregroundColor: AppColors.primary),
            ),
          ),
          child: child!,
        );
      },
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return ReactiveForm(
      formGroup: form,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const TitleTextField(),
          const SizedBox(height: 15),
          DatePickerField(selectedDate: _selectedDate, onTap: _pickDate),
          const SizedBox(height: 12),
          const Expanded(child: ContentTextField()),
          const SizedBox(height: 18),
          SaveButton(onSave: _saveEntry),
        ],
      ),
    );
  }
}
