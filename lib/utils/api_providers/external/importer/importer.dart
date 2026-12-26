
import 'package:fuzzywuzzy/fuzzywuzzy.dart';

import 'package:traewelcross/utils/api_providers/api_models.dart';
import 'package:traewelcross/utils/check_in_info.dart';

abstract class Importer {
  Future<ImportResult> fetchRides(Uri uri);
}

class ImportResult {
  List<CheckInInfo> checkIns;
  Set<ImportErrorTypes> errorsOccured;
  ImportResult({
    required this.checkIns,
    required this.errorsOccured,
  });
}

class ImportHelper {
  static final exp = RegExp(r"[\(\),]");
  static final spaceRepeat = RegExp(r"( )\1{1,}");
  static final spaceRemover = RegExp(r"( )\1{0,}");
  static const replacementMap = {
    "hauptbahnhof": "hbf",
    "münchen hbf gl.5-10": "münchen hbf" 
  };
  static const Map<String, Station> manualMap = {
    "hamburg hbf": .new(id: 3, name: "Hamburg Hbf", latitude: 0, longitude: 0, areas: null, identifiers: null),
    "westerland sylt ": .new(id: 168901147, name: "Westerland(Sylt) ZOB/Bahnhof", latitude: 0, longitude: 0, areas: null, identifiers: null),
    "münchen hbf gl.5-10": .new(id: 2, name: "München Hbf", latitude: 0, longitude: 0, areas: null, identifiers: null),
    "elze han ": .new(id: 168725767, name: "Elze(Leine)", latitude: 0, longitude: 0, areas: null, identifiers: null)
  };
  static final mapPattern = RegExp(replacementMap.keys.map(RegExp.escape).join("|"));
  static List<Station> fuzzySort(List<Station> listToSort, String nameToMatch){
    // Remove special characters from name, remove spaces & go lowercase
    nameToMatch = nameToMatch.replaceAll(exp, " ");
    nameToMatch = nameToMatch.replaceAll(spaceRepeat, " ");
    nameToMatch = nameToMatch.toLowerCase();
    // Apply replacements
    nameToMatch = nameToMatch.replaceAllMapped(mapPattern, (match) => replacementMap[match.group(0)!]!);
    if(manualMap.containsKey(nameToMatch)){
      return [manualMap[nameToMatch]!];
    }
    Map<Station, int> stationScoreMap = {};
    for(Station station in listToSort){
      String name = station.name;
      name = name.replaceAll(exp, " ");
      name = name.replaceAll(spaceRepeat, " ");
      name = name.toLowerCase();
      name = name.replaceAllMapped(mapPattern, (match) => replacementMap[match.group(0)!]!);
      final score = tokenSortRatio(name, nameToMatch);
      stationScoreMap[station] = score;
    }
    final entries = stationScoreMap.entries.toList();
    entries.sort((a,b) => a.value.compareTo(b.value));
    final sorted =  (entries.map<Station>((e) => e.key)).toList().reversed.toList();
    return sorted;
  }
}

enum ImportErrorTypes {
  noStationNameMatch,
  noLineNameMatch,
  unexpectedResponse,
  noLineWithStation,
}

class ParsedLine {
  final String raw;
  final String prefix;
  final String line;
  final String trip;
  const ParsedLine({
    required this.raw,
    required this.prefix,
    required this.line,
    required this.trip,
  });
  bool get hasTrip => trip.isNotEmpty;
  bool get hasLine => line.isNotEmpty;

  @override
  String toString(){
    return "$prefix/$line/$trip ($raw)";
  }
    static final RegExp linePattern = RegExp(
      r'^\s*([A-Za-zÄÖÜäöüß]*)\s*[-_]?(\d*)\s*(?:\(([^)]+)\))?\s*$',
    );
  factory ParsedLine.parseLine(String text) {
    const forbiddenPrefixes = ["STR", "STB", "BUS"];
    final match = linePattern.firstMatch(text);
    if (match == null) {
      final cleaned = text.trim().toUpperCase().replaceAll(RegExp(r"\s+"), " ");
      return ParsedLine(raw: text, prefix: cleaned, line: "", trip: "");
    }
    String prefix = (match.group(1) ?? "").toUpperCase();
    final line = match.group(2) ?? "";
    final trip = (match.group(3) ?? "").trim();
    if (forbiddenPrefixes.contains(prefix)){
      print("forbidden prefix");
      prefix = "";
    }
    return ParsedLine(raw: text, prefix: prefix, line: line, trip: trip);
  }
  (int score, int exactParts)? score(ParsedLine candidate){
    if (this.prefix.isNotEmpty && candidate.prefix.isNotEmpty && this.prefix != candidate.prefix){
      return null;
    }
    int score = 0;
    int exactParts = 0;
    if(this.hasTrip && candidate.hasTrip){
      if(this.trip == candidate.trip){
        score += 120;
        exactParts++;
      } else {
        return null;
      }
    }
    if(this.hasLine && candidate.hasLine){
      if(this.line == candidate.line){
        score += 70;
        exactParts++;
      } else if(this.line.startsWith(candidate.line) || candidate.line.startsWith(this.line)){
        score += 20;
      } else {
        return null;
      }
    } else if(!this.hasLine && !candidate.hasLine){
      score += 15;
    }
    if(this.prefix == candidate.prefix){
      score += 25;
      exactParts++;
    }

    if(this.hasTrip != candidate.hasTrip){
      score -= 10;
    }
    return (score, exactParts);
  }
}

class MatchResult {
  final String candidate;
  final String target;
  final int score;
  MatchResult({
    required this.candidate,
    required this.target,
    required this.score,
  });
  static int _compareScore((int, int) a, (int, int) b){
    final byScore = a.$1.compareTo(b.$1);
    if (byScore != 0) return byScore;
    return a.$2.compareTo(b.$2);
  }
  static List<MatchResult> matchCandidates(List<String> targets, List<String> candidates, {int minScore = 25}){
    final parsedTargets = List.generate(targets.length, (idx) => ParsedLine.parseLine(targets[idx]));
    final parsedCandidates = List.generate(candidates.length, (idx) => ParsedLine.parseLine(candidates[idx]));
    final results = <MatchResult>[];
    for (final cand in parsedCandidates){
      ParsedLine? bestTarget;
      (int, int)? bestScore;
      for (final tgt in parsedTargets){
        final crnt = tgt.score(cand);
        if(crnt == null || crnt.$1 < minScore) continue;
        if(bestScore == null || _compareScore(crnt, bestScore) > 0){
          bestScore = crnt;
          bestTarget = tgt;
        }
      }
      if(bestTarget != null && bestScore != null){
        results.add(MatchResult(candidate: cand.raw, target: bestTarget.raw, score: bestScore.$1));
      }
    }
    return results;
  }
}
