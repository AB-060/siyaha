import 'package:flutter/material.dart';

class CtegoreItem extends StatelessWidget {
  final String id, titel, imageUrl;

  CtegoreItem(this.id,this.titel, this.imageUrl);
  void selectCategory(BuildContext ctx){
    Navigator.of(ctx).pushNamed(
      '/category-trips',
      arguments: {
        'id':id,
        'titel':titel
      }
    );
  }
  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () => selectCategory(context),
      borderRadius: BorderRadius.circular(20),
      splashColor: Theme.of(context).primaryColor,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Stack(
          fit: StackFit.expand, // 👈 force tous les enfants à prendre toute la place
          children: [
            Image.network(
              imageUrl,
              fit: BoxFit.cover,
            ),
            Container(
              alignment: Alignment.bottomCenter, // 👈 texte en bas
              padding: EdgeInsets.all(10),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.transparent,
                    Colors.black54,
                  ],
                ),
              ),
              child: Text(
                titel,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}