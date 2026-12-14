package util;
import java.time.*;
public final class Validator {
 private Validator(){}
 public static String required(String s,String label){if(s==null||s.trim().isEmpty())throw new IllegalArgumentException(label+" est obligatoire.");return s.trim();}
 public static int positiveInt(String s,String label){try{int n=Integer.parseInt(required(s,label));if(n<=0)throw new NumberFormatException();return n;}catch(NumberFormatException e){throw new IllegalArgumentException(label+" doit être un entier supérieur à zéro.");}}
 public static LocalDate date(String s){try{return LocalDate.parse(required(s,"Date"));}catch(Exception e){throw new IllegalArgumentException("Date invalide. Format attendu : AAAA-MM-JJ.");}}
 public static LocalTime time(String s,String label){try{return LocalTime.parse(required(s,label));}catch(Exception e){throw new IllegalArgumentException(label+" invalide. Format attendu : HH:MM.");}}
 public static String email(String s){String v=required(s,"Email");if(!v.matches("^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,}$"))throw new IllegalArgumentException("Adresse email invalide.");return v;}
}
