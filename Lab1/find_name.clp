(defrule find-by-name
   (person (name Ivan Petrenko) (age ?age) (sex ?sex))
   =>
   (printout t "Found by name: Ivan Petrenko, age " ?age ", sex " ?sex crlf))