import 'dart:io';

import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:whats_for_dinner/components/components.dart';
import 'package:whats_for_dinner/core/core.dart';
import 'package:whats_for_dinner/generated/assets.gen.dart';
import 'package:whats_for_dinner/model/recipe_model.dart';
import 'package:whats_for_dinner/resources/resources.dart';
import 'package:whats_for_dinner/utils/common_button.dart';
import 'package:whats_for_dinner/utils/enum.dart';
import 'package:whats_for_dinner/utils/network_image_builder.dart';

part 'recipe_cell.dart';
part 'create_recipe/create_recipe_screen.dart';
part 'create_recipe/create_recipe_provider.dart';