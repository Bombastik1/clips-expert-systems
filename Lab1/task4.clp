(deftemplate person
   (slot name)
   (slot age)
   (slot sex))

(deffacts people
   (person (name Ivan) (age 20) (sex male))
   (person (name Olena) (age 22) (sex female))
   (person (name Taras) (age 25) (sex male)))