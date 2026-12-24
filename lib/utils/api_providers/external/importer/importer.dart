
import 'package:traewelcross/utils/check_in_info.dart';

abstract class Importer {
  Future<List<CheckInInfo>> fetchRides(Uri uri);
}

enum ImportErrorTypes {
  noStationNameMatch,
  noLineNameMatch,
  unexpectedResponse,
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
    static final RegExp linePattern = RegExp(
      r'^\s*([A-Za-zÄÖÜäöüß]*)\s*[-_]?(\d*)\s*(?:\(([^)]+)\))?\s*$',
    );
  factory ParsedLine.parseLine(String text) {
    final match = linePattern.firstMatch(text);
    if (match == null) {
      final cleaned = text.trim().toUpperCase().replaceAll(RegExp(r"\s+"), " ");
      return ParsedLine(raw: text, prefix: cleaned, line: "", trip: "");
    }
    final prefix = (match.group(1) ?? "").toUpperCase();
    final line = match.group(2) ?? "";
    final trip = (match.group(3) ?? "").trim();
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
