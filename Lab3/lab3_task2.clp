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



(defrule determine-low-tier
   (declare (salience 20))
   ?c <- (cloud (altitude ?h&:(<= ?h 1800)) (tier unknown))
   =>
   (modify ?c (tier low)))

(defrule determine-middle-tier
   (declare (salience 20))
   ?c <- (cloud (altitude ?h&:(> ?h 1800)&:(<= ?h 6000)) (tier unknown))
   =>
   (modify ?c (tier middle)))

(defrule determine-high-tier
   (declare (salience 20))
   ?c <- (cloud (altitude ?h&:(> ?h 6000)) (tier unknown))
   =>
   (modify ?c (tier high)))



(defrule id-low-sheets
   (cloud (id ?id) (tier low) (appearance sheets) (precipitation no))
   =>
   (printout t "Cloud " ?id ": Stratus or Stratocumulus (lower tier, smooth flat sheets)" crlf))


(defrule id-altostratus
   (cloud (id ?id) (tier middle) (appearance sheets) (precipitation no))
   =>
   (printout t "Cloud " ?id ": Altostratus (middle tier, smooth flat sheets)" crlf))

(defrule id-nimbostratus
   (cloud (id ?id) (tier middle) (appearance sheets) (precipitation yes) (color dark-gray))
   =>
   (printout t "Cloud " ?id ": Nimbostratus (middle tier, smooth sheets, dark-gray, with precipitation)" crlf))

(defrule id-altocumulus
   (cloud (id ?id) (tier middle) (appearance heaps) (precipitation no))
   =>
   (printout t "Cloud " ?id ": Altocumulus / Vyso-clouds (middle tier, large rounded heaps)" crlf))


(defrule id-cirrus
   (cloud (id ?id) (tier high) (appearance wispy) (precipitation no))
   =>
   (printout t "Cloud " ?id ": Cirrus (upper tier, wispy like tufts of hair)" crlf))

(defrule id-high-sheets
   (cloud (id ?id) (tier high) (appearance sheets) (precipitation no))
   =>
   (printout t "Cloud " ?id ": Cirrostratus / Stratocumulus (upper tier, smooth flat sheets)" crlf))


(defrule id-cumulus
   (cloud (id ?id) (tier ~unknown) (appearance heaps) (precipitation no))
   =>
   (printout t "Cloud " ?id ": Cumulus (spans lower to upper tier, large rounded heaps, no precipitation)" crlf))

(defrule id-cumulonimbus
   (cloud (id ?id) (tier ~unknown) (appearance heaps) (precipitation yes) (color dark-gray))
   =>
   (printout t "Cloud " ?id ": Cumulonimbus (spans lower to upper tier, large rounded heaps, dark-gray, with precipitation)" crlf))