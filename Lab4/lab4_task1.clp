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


(deffunction print-single-parent (?rel ?child ?parent)
   (printout t "The " ?rel " of " ?child " is " ?parent "." crlf))

(deffunction print-both-parents (?child $?parents)
   (if (= (length$ ?parents) 2) then
      (printout t "The parents of " ?child " are "
                  (nth$ 1 ?parents) " and " (nth$ 2 ?parents) "." crlf)))

(deffunction print-person-trait (?person ?article ?trait)
   (printout t ?person " is " ?article " " ?trait "." crlf))


(defrule line-1-father
   (declare (salience 90))
   (parentage (relation father) (child ?c) (parent ?p))
   =>
   (print-single-parent father ?c ?p))

(defrule line-2-mother
   (declare (salience 80))
   (parentage (relation mother) (child ?c) (parent ?p))
   =>
   (print-single-parent mother ?c ?p))

(defrule line-3-parents
   (declare (salience 70))
   (parentage (relation parents) (child ?c) (parent $?ps))
   =>
   (print-both-parents ?c ?ps))

(defrule line-4-role-father
   (declare (salience 60))
   (family-role (person ?p) (role father))
   =>
   (print-person-trait ?p "a" father))

(defrule line-5-role-mother
   (declare (salience 50))
   (family-role (person ?p) (role mother))
   =>
   (print-person-trait ?p "a" mother))

(defrule line-6-role-son
   (declare (salience 40))
   (family-role (person ?p) (role son))
   =>
   (print-person-trait ?p "a" son))

(defrule line-7-male-father
   (declare (salience 30))
   (family-role (person ?p) (role father))
   (gender (person ?p) (sex male))
   =>
   (print-person-trait ?p "a" male))

(defrule line-8-female-mother
   (declare (salience 20))
   (gender (person ?p) (sex female))
   =>
   (print-person-trait ?p "a" female))

(defrule line-9-male-son
   (declare (salience 10))
   (family-role (person ?p) (role son))
   (gender (person ?p) (sex male))
   =>
   (print-person-trait ?p "a" male))