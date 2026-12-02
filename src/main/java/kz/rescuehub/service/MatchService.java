package kz.rescuehub.service;
import java.util.*;
public class MatchService { private final MatchScorer scorer=new MatchScorer(); public String explain(int score){return "Совпадение признаков: "+score+" из 100. Это оценка сходства, а не вероятность.";} public List<Integer> sortScores(List<Integer> scores){return scores.stream().sorted(Comparator.reverseOrder()).toList();} public MatchScorer scorer(){return scorer;} }
