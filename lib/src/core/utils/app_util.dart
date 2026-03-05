import 'package:poke/src/core/constants/app_icons.dart';
import 'package:poke/src/core/extensions/context_extension.dart';
import 'package:poke/src/core/constants/colors_enum.dart';
import 'package:flutter/material.dart';

abstract class AppUtil {
  static bool? toBool(Object? value) {
    try {
      if (value is bool) return value;
      if (value is String) return value.trim().toLowerCase() == "true";
      if (value is int) return value == 1;
      if (value is double) return value == 1;

      return null;
    } catch (_) {
      return null;
    }
  }
  
  static Map<String, dynamic> pokeType(BuildContext context, dynamic type) {
    return switch ("$type") {
      "normal" => <String, dynamic>{
        "name": context.l10n.type_normal,
        "background": AppColors.typeNormal,
        "color": AppColors.typeNormalText,
        "icon": AppIcon.normal,
      },
      "fighting" => <String, dynamic>{
        "name": context.l10n.type_fighting,
        "background": AppColors.typeFighting,
        "color": AppColors.typeFightingText,
        "icon": AppIcon.fighting,
      },
      "flying" => <String, dynamic>{
        "name": context.l10n.type_flying,
        "background": AppColors.typeFlying,
        "color": AppColors.typeFlyingText,
        "icon": AppIcon.flying,
      },
      "poison" => <String, dynamic>{
        "name": context.l10n.type_poison,
        "background": AppColors.typePoison,
        "color": AppColors.typePoisonText,
        "icon": AppIcon.poison,
      },
      "ground" => <String, dynamic>{
        "name": context.l10n.type_ground,
        "background": AppColors.typeGround,
        "color": AppColors.typeGroundText,
        "icon": AppIcon.ground,
      },
      "rock" => <String, dynamic>{
        "name": context.l10n.type_rock,
        "background": AppColors.typeRock,
        "color": AppColors.typeRockText,
        "icon": AppIcon.rock,
      },
      "bug" => <String, dynamic>{
        "name": context.l10n.type_bug,
        "background": AppColors.typeBug,
        "color": AppColors.typeBugText,
        "icon": AppIcon.bug,
      },
      "ghost" => <String, dynamic>{
        "name": context.l10n.type_ghost,
        "background": AppColors.typeGhost,
        "color": AppColors.typeGhostText,
        "icon": AppIcon.ghost,
      },
      "steel" => <String, dynamic>{
        "name": context.l10n.type_steel,
        "background": AppColors.typeSteel,
        "color": AppColors.typeSteelText,
        "icon": AppIcon.steel,
      },
      "fire" => <String, dynamic>{
        "name": context.l10n.type_fire,
        "background": AppColors.typeFire,
        "color": AppColors.typeFireText,
        "icon": AppIcon.fire,
      },
      "water" => <String, dynamic>{
        "name": context.l10n.type_water,
        "background": AppColors.typeWater,
        "color": AppColors.typeWaterText,
        "icon": AppIcon.water,
      },
      "grass" => <String, dynamic>{
        "name": context.l10n.type_grass,
        "background": AppColors.typeGrass,
        "color": AppColors.typeGrassText,
        "icon": AppIcon.grass,
      },
      "electric" => <String, dynamic>{
        "name": context.l10n.type_electric,
        "background": AppColors.typeElectric,
        "color": AppColors.typeElectricText,
        "icon": AppIcon.electric,
      },
      "psychic" => <String, dynamic>{
        "name": context.l10n.type_psychic,
        "background": AppColors.typePsychic,
        "color": AppColors.typePsychicText,
        "icon": AppIcon.psychic,
      },
      "ice" => <String, dynamic>{
        "name": context.l10n.type_ice,
        "background": AppColors.typeIce,
        "color": AppColors.typeIceText,
        "icon": AppIcon.ice,
      },
      "dragon" => <String, dynamic>{
        "name": context.l10n.type_dragon,
        "background": AppColors.typeDragon,
        "color": AppColors.typeDragonText,
        "icon": AppIcon.dragon,
      },
      "dark" => <String, dynamic>{
        "name": context.l10n.type_dark,
        "background": AppColors.typeDark,
        "color": AppColors.typeDarkText,
        "icon": AppIcon.dark,
      },
      "fairy" => <String, dynamic>{
        "name": context.l10n.type_fairy,
        "background": AppColors.typeFairy,
        "color": AppColors.typeFairyText,
        "icon": AppIcon.fairy,
      },
      "stellar" => <String, dynamic>{
        "name": context.l10n.type_stellar,
        "background": AppColors.typeStellar,
        "color": AppColors.typeStellarText,
        "icon": AppIcon.diamon_2,
      },
      "unknown" => <String, dynamic>{
        "name": context.l10n.type_unknown,
        "background": AppColors.typeUnknown,
        "color": AppColors.typeUnknownText,
        "icon": AppIcon.diamon_2,
      },
      "shadow" => <String, dynamic>{
        "name": context.l10n.type_shadow,
        "background": AppColors.typeShadow,
        "color": AppColors.typeShadowText,
        "icon": AppIcon.diamon_2,
      },
      _ => <String, dynamic>{
        "name": type,
        "background": AppColors.primary,
        "color": Colors.white,
        "icon": AppIcon.diamon_2,
      },
    };
  }
}
