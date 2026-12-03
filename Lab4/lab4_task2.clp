(deftemplate cloud
   (slot id (type SYMBOL))
   (slot altitude (type INTEGER))
   (slot appearance (type SYMBOL) (allowed-values heaps sheets wispy))
   (slot precipitation (type SYMBOL) (allowed-values yes no))
   (slot color (type SYMBOL) (allowed-values white dark-gray))
   (slot tier (type SYMBOL) (allowed-values unknown low middle high) (default unknown)))


(deffacts cloud-observations
   (cloud (id C1) (altitude 1200) (appearance sheets) (precipitation no) (color white))
   (cloud (id C2) (altitude 3500) (appearance sheets) (precipitation yes) (color dark-gray))
   (cloud (id C3) (altitude 4000) (appearance heaps) (precipitation no) (color white))
   (cloud (id C4) (altitude 8200) (appearance wispy) (precipitation no) (color white))
   (cloud (id C5) (altitude 2500) (appearance heaps) (precipitation yes) (color dark-gray)))


(deffunction classify-tier (?h)
   (if (<= ?h 1800) then
      (return low)
   else
      (if (<= ?h 6000) then
         (return middle)
      else
         (return high))))

(deffunction weather-alert (?prec ?col)
   (if (and (eq ?prec yes) (eq ?col dark-gray)) then
      (return "HIGH RISK: precipitation expected")
   else
      (return "LOW RISK: no precipitation")))

(deffunction report-cloud (?id ?cloud-type ?tier ?alert $?features)
   (printout t ?id " [" ?tier " tier] -> " ?cloud-type
               " | Features (" (length$ ?features) "): " ?features
               " | " ?alert crlf))


(defrule assign-cloud-tier
   (declare (salience 20))
   ?c <- (cloud (altitude ?h) (tier unknown))
   =>
   (modify ?c (tier (classify-tier ?h))))


(defrule id-low-sheets
   (cloud (id ?id) (tier low) (appearance sheets) (precipitation ?p&no) (color ?col))
   =>
   (report-cloud ?id "Stratus or Stratocumulus" low (weather-alert ?p ?col) smooth-flat-sheets no-rain))

(defrule id-altostratus
   (cloud (id ?id) (tier middle) (appearance sheets) (precipitation ?p&no) (color ?col))
   =>
   (report-cloud ?id "Altostratus" middle (weather-alert ?p ?col) smooth-flat-sheets no-rain))

(defrule id-nimbostratus
   (cloud (id ?id) (tier middle) (appearance sheets) (precipitation ?p&yes) (color ?col&dark-gray))
   =>
   (report-cloud ?id "Nimbostratus" middle (weather-alert ?p ?col) smooth-sheets dark-gray precipitation))

(defrule id-altocumulus
   (cloud (id ?id) (tier middle) (appearance heaps) (precipitation ?p&no) (color ?col))
   =>
   (report-cloud ?id "Altocumulus (Vyso-clouds)" middle (weather-alert ?p ?col) large-rounded-heaps no-rain))

(defrule id-cirrus
   (cloud (id ?id) (tier high) (appearance wispy) (precipitation ?p&no) (color ?col))
   =>
   (report-cloud ?id "Cirrus" high (weather-alert ?p ?col) wispy-tufts-of-hair no-rain))

(defrule id-high-sheets
   (cloud (id ?id) (tier high) (appearance sheets) (precipitation ?p&no) (color ?col))
   =>
   (report-cloud ?id "Cirrostratus or Stratocumulus" high (weather-alert ?p ?col) smooth-flat-sheets no-rain))

(defrule id-cumulus
   (cloud (id ?id) (tier ?t&~unknown) (appearance heaps) (precipitation ?p&no) (color ?col))
   =>
   (report-cloud ?id "Cumulus" ?t (weather-alert ?p ?col) vertical-development large-rounded-heaps))

(defrule id-cumulonimbus
   (cloud (id ?id) (tier ?t&~unknown) (appearance heaps) (precipitation ?p&yes) (color ?col&dark-gray))
   =>
   (report-cloud ?id "Cumulonimbus" ?t (weather-alert ?p ?col) vertical-development large-rounded-heaps dark-gray precipitation))