import 'package:json_annotation/json_annotation.dart';

import "package:traewelcross/enums/alert_types.dart";
import "package:traewelcross/enums/mastodon_visibility.dart";
import 'package:traewelcross/enums/depart_types.dart';
import 'package:traewelcross/enums/trip_type.dart';
import 'package:traewelcross/enums/trip_visibility.dart';
import 'package:traewelcross/utils/check_in_info.dart';

/// The models have been split into multiple files for easier editing.
/// Please refer to the comments below what should contain what
part "models/user_models.dart"; // Everything that is related to (the) user(s)/profiles
part "models/status_models.dart"; // Everything that is related to checking in and status
part "models/general_models.dart"; // Everything that is not Träwelling specific, but needed anyway
part "models/statistics_models.dart"; // Everything that is used by statistics
part "models/misc_models.dart"; // Everything that doesn't fit into one of the categories above

part "api_models.g.dart";