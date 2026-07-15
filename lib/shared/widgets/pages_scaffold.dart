import 'package:flutter/material.dart';

class PagesScaffold extends StatelessWidget {
  final String? title;
  final IconData? titleIcon;
  final Color? titleColor;
  final Widget body;  
  
  const PagesScaffold({
    super.key,
    this.title,
    this.titleIcon,
    this.titleColor,
    required this.body,
  });


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children:[
            if (title != null)
              Padding(
                padding: EdgeInsetsGeometry.only(top: 3, bottom: 8.0),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (titleIcon != null) ...[
                      Icon(titleIcon,size:14, color: titleColor ?? Colors.white),
                      SizedBox(width: 5),

                    ],
                    Text(
                      title!,
                      style: TextStyle(
                        fontSize: 14,
                        color: titleColor ?? Colors.white,   
                      ),
                    ) 
                  ],
                ),
              ),
            Expanded(child: body),
          ]
        )
      )
    );
  }
}