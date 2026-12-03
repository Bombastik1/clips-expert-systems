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