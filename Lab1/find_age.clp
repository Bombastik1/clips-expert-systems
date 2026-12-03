(defrule find-by-age
   (person (name $?name) (age 22))
   =>
   (printout t "Found by age 22: " $?name crlf))