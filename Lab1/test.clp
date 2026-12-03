(deffacts test-facts
   (status ready))

(defrule hello-world
   (status ready)
   =>
   (printout t "CLIPS works! Let's go!" crlf))