import 'package:bdopsApp/shared/const.dart';
import 'package:flutter/material.dart';

class ReUseableCheckboxTile extends StatelessWidget {
  ReUseableCheckboxTile({
    required this.role,
    required this.roleName,
    this.checkBoxCallback,
  });

  final bool? role;
  final String roleName;
  final Function? checkBoxCallback;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.symmetric(vertical: 10.0),
      leading: Checkbox(
        activeColor: Colors.yellow.shade900,
        value: role,
        onChanged: checkBoxCallback as void Function(bool?)?,
      ),
      trailing: Text(
        roleName,
        style: role == true
            ? xSideNavTileText.copyWith(color: Colors.yellow.shade900)
            : xSideNavTileText,
      ),
    );
  }
}
