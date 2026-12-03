(deftemplate machine
   (slot id (type INTEGER))
   (slot product-type (type SYMBOL))
   (slot rate-per-hour (type INTEGER))
   (slot status (type SYMBOL) (allowed-values active maintenance idle)))

(deftemplate shift
   (slot name (type SYMBOL) (allowed-values morning evening night))
   (slot start-time (type STRING))
   (slot end-time (type STRING))
   (slot duration (type INTEGER)))

(deftemplate product
   (slot code (type SYMBOL))
   (slot description (type STRING))
   (slot unit (type SYMBOL)))

(deftemplate operator
   (slot surname (type SYMBOL))
   (slot rank (type INTEGER)))

(deftemplate production-task
   (slot operator (type SYMBOL))
   (slot machine-id (type INTEGER))
   (slot shift-name (type SYMBOL))
   (slot product-code (type SYMBOL)))

(deffacts production-system
   (machine (id 5) (product-type Type-A) (rate-per-hour 10) (status active))
   (shift (name morning) (start-time "08:00") (end-time "16:00") (duration 8))
   (product (code Type-A) (description "Type A part") (unit pcs))
   (operator (surname Ivanov) (rank 5))
   (production-task (operator Ivanov) (machine-id 5) (shift-name morning) (product-code Type-A))

   (machine (id 3) (product-type Type-B) (rate-per-hour 12) (status active))
   (shift (name evening) (start-time "16:00") (end-time "00:00") (duration 8))
   (product (code Type-B) (description "Type B part") (unit pcs))
   (operator (surname Petrenko) (rank 4))
   (production-task (operator Petrenko) (machine-id 3) (shift-name evening) (product-code Type-B)))

(defrule calculate-shift-output
   (production-task (operator ?op) (machine-id ?m-id) (shift-name ?s-name) (product-code ?p-code))
   (machine (id ?m-id) (rate-per-hour ?rate))
   (shift (name ?s-name) (start-time ?start) (end-time ?end) (duration ?hours))
   =>
   (bind ?total (* ?rate ?hours))
   (printout t "Operator " ?op " on machine #" ?m-id " (" ?s-name " shift " ?start "-" ?end
               ") produces " ?total " pcs of " ?p-code crlf))