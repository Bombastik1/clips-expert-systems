(deftemplate parentage
   (slot relation (type SYMBOL) (allowed-values father mother parents))
   (slot child (type SYMBOL))
   (multislot parent (type SYMBOL)))

(deftemplate family-role
   (slot person (type SYMBOL))
   (slot role (type SYMBOL) (allowed-values father mother son daughter)))

(deftemplate gender
   (slot person (type SYMBOL))
   (slot sex (type SYMBOL) (allowed-values male female)))

(deffacts family-facts
   (parentage (relation father) (child John) (parent Tom))
   (parentage (relation mother) (child John) (parent Susan))
   (parentage (relation parents) (child John) (parent Tom Susan))
   (family-role (person Tom) (role father))
   (family-role (person Susan) (role mother))
   (family-role (person John) (role son))
   (gender (person Tom) (sex male))
   (gender (person Susan) (sex female))
   (gender (person John) (sex male)))


(defrule line-1-father
   (declare (salience 90))
   (parentage (relation father) (child ?c) (parent ?p))
   =>
   (printout t "The father of " ?c " is " ?p "." crlf))

(defrule line-2-mother
   (declare (salience 80))
   (parentage (relation mother) (child ?c) (parent ?p))
   =>
   (printout t "The mother of " ?c " is " ?p "." crlf))

(defrule line-3-parents
   (declare (salience 70))
   (parentage (relation parents) (child ?c) (parent ?p1 ?p2))
   =>
   (printout t "The parents of " ?c " are " ?p1 " and " ?p2 "." crlf))

(defrule line-4-role-father
   (declare (salience 60))
   (family-role (person ?p) (role father))
   =>
   (printout t ?p " is a father." crlf))

(defrule line-5-role-mother
   (declare (salience 50))
   (family-role (person ?p) (role mother))
   =>
   (printout t ?p " is a mother." crlf))

(defrule line-6-role-son
   (declare (salience 40))
   (family-role (person ?p) (role son))
   =>
   (printout t ?p " is a son." crlf))

(defrule line-7-male-father
   (declare (salience 30))
   (family-role (person ?p) (role father))
   (gender (person ?p) (sex male))
   =>
   (printout t ?p " is a male." crlf))

(defrule line-8-female-mother
   (declare (salience 20))
   (gender (person ?p) (sex female))
   =>
   (printout t ?p " is a female." crlf))

(defrule line-9-male-son
   (declare (salience 10))
   (family-role (person ?p) (role son))
   (gender (person ?p) (sex male))
   =>
   (printout t ?p " is a male." crlf))