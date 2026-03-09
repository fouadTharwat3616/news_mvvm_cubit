import 'package:flutter/material.dart';
import 'package:news/settings/view/settings_provider.dart';
import 'package:news/shared/app_theme.dart';
import 'package:provider/provider.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';


class SettingsTab extends StatefulWidget {
  const SettingsTab({super.key});

  @override
  State<SettingsTab> createState() => _SettingsTabState();
}

class _SettingsTabState extends State<SettingsTab> {
  List<Language> languages=[Language(langName: 'English', code: 'en'),Language(langName: 'العربية', code: 'ar')];
  @override
  Widget build(BuildContext context) {
    settingsProvider provider= Provider.of<settingsProvider>(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          margin: EdgeInsetsDirectional.only(start: MediaQuery.of(context).size.width*.05,top: MediaQuery.of(context).size.height*.03),
          child: Text(
            AppLocalizations.of(context)!.language,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              fontSize: 20,
              color: AppTheme.navyColor,
              fontWeight: FontWeight.bold
            ),
          ),
        ),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 10,horizontal:15 ),
          margin: const EdgeInsets.symmetric(vertical: 20,horizontal:20 ),
          decoration: BoxDecoration(
            color: AppTheme.whiteColor,
            border: Border.all(color: AppTheme.primaryColor,),
          ),
          child: SizedBox(
            width: MediaQuery.of(context).size.width*.3,
            child: DropdownButtonHideUnderline(
              child: DropdownButton<Language>(
                value: languages.firstWhere((lang) => lang.code==provider.languageCode),
                  items: languages.map(
                  (lang) => DropdownMenuItem(
                    value: lang,
                      child: Text(lang.langName)
                  )
                  ).toList(),
                  onChanged: (selectedLanguage) {
                    if(selectedLanguage != null)
                      {
                        provider.changeLanguage(selectedLanguage.code);
                        setState(() {

                        });
                      }
                  },
                borderRadius: BorderRadius.circular(20),
              ),
            ),
          ),
        )
      ],
    );
  }
}

class Language{
  String langName;
  String code;
  Language({required this.langName,required this.code});
}