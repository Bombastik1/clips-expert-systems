(deftemplate person
   (multislot name)
   (slot age (type INTEGER))
   (slot sex (allowed-values male female)))

(deffacts people
   (person (name Ivan Petrenko) (age 20) (sex male))
   (person (name Olena Kovalenko) (age 22) (sex female))
   (person (name Taras Shevchenko) (age 25) (sex male)))