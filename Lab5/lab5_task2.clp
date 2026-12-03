(deftemplate father-of (slot father) (slot child))
(deftemplate mother-of (slot mother) (slot child))
(deftemplate male (slot person))
(deftemplate female (slot person))
(deftemplate wife-of (slot wife) (slot husband))
(deftemplate husband-of (slot husband) (slot wife))

(deftemplate parent-of (slot parent) (slot child))
(deftemplate grandparent (slot grandparent) (slot grandchild))
(deftemplate grandfather (slot grandfather) (slot grandchild))
(deftemplate grandmother (slot grandmother) (slot grandchild))
(deftemplate brother (slot brother) (slot sibling))
(deftemplate sister (slot sister) (slot sibling))
(deftemplate uncle (slot uncle) (slot nibling))
(deftemplate aunt (slot aunt) (slot nibling))
(deftemplate cousin (slot cousin1) (slot cousin2))
(deftemplate ancestor (slot ancestor) (slot descendant))



(deffacts family-tree
   (male (person John))
   (female (person Mary))
   (husband-of (husband John) (wife Mary))
   (wife-of (wife Mary) (husband John))

   (male (person Tom))
   (female (person Ann))
   (male (person Bob))
   (father-of (father John) (child Tom))
   (mother-of (mother Mary) (child Tom))
   (father-of (father John) (child Ann))
   (mother-of (mother Mary) (child Ann))
   (father-of (father John) (child Bob))
   (mother-of (mother Mary) (child Bob))

   (female (person Kate))
   (wife-of (wife Kate) (husband Tom))
   (husband-of (husband Tom) (wife Kate))

   (male (person Sam))
   (husband-of (husband Sam) (wife Ann))
   (wife-of (wife Ann) (husband Sam))

   (female (person Alice))
   (father-of (father Tom) (child Alice))
   (mother-of (mother Kate) (child Alice))

   (male (person Mike))
   (father-of (father Sam) (child Mike))
   (mother-of (mother Ann) (child Mike)))



(defrule derive-parent-from-father
   (declare (salience 100))
   (father-of (father ?p) (child ?c))
   =>
   (assert (parent-of (parent ?p) (child ?c))))

(defrule derive-parent-from-mother
   (declare (salience 100))
   (mother-of (mother ?p) (child ?c))
   =>
   (assert (parent-of (parent ?p) (child ?c))))


(defrule derive-grandparent
   (declare (salience 80))
   (parent-of (parent ?gp) (child ?p))
   (parent-of (parent ?p) (child ?gc))
   =>
   (assert (grandparent (grandparent ?gp) (grandchild ?gc))))


(defrule derive-grandfather
   (declare (salience 70))
   (grandparent (grandparent ?gp) (grandchild ?gc))
   (male (person ?gp))
   =>
   (assert (grandfather (grandfather ?gp) (grandchild ?gc))))

(defrule derive-grandmother
   (declare (salience 70))
   (grandparent (grandparent ?gp) (grandchild ?gc))
   (female (person ?gp))
   =>
   (assert (grandmother (grandmother ?gp) (grandchild ?gc))))


(defrule derive-brother
   (declare (salience 70))
   (father-of (father ?f) (child ?b))
   (father-of (father ?f) (child ?s&~?b))
   (male (person ?b))
   =>
   (assert (brother (brother ?b) (sibling ?s))))

(defrule derive-sister
   (declare (salience 70))
   (father-of (father ?f) (child ?sis))
   (father-of (father ?f) (child ?s&~?sis))
   (female (person ?sis))
   =>
   (assert (sister (sister ?sis) (sibling ?s))))


(defrule derive-uncle-blood
   (declare (salience 60))
   (brother (brother ?u) (sibling ?p))
   (parent-of (parent ?p) (child ?c))
   =>
   (assert (uncle (uncle ?u) (nibling ?c))))

(defrule derive-uncle-marriage
   (declare (salience 60))
   (sister (sister ?a) (sibling ?p))
   (husband-of (husband ?u) (wife ?a))
   (parent-of (parent ?p) (child ?c))
   =>
   (assert (uncle (uncle ?u) (nibling ?c))))

(defrule derive-aunt-blood
   (declare (salience 60))
   (sister (sister ?a) (sibling ?p))
   (parent-of (parent ?p) (child ?c))
   =>
   (assert (aunt (aunt ?a) (nibling ?c))))

(defrule derive-aunt-marriage
   (declare (salience 60))
   (brother (brother ?u) (sibling ?p))
   (wife-of (wife ?a) (husband ?u))
   (parent-of (parent ?p) (child ?c))
   =>
   (assert (aunt (aunt ?a) (nibling ?c))))


(defrule derive-cousin
   (declare (salience 50))
   (parent-of (parent ?p1) (child ?c1))
   (parent-of (parent ?p2&~?p1) (child ?c2))
   (or (brother (brother ?p1) (sibling ?p2))
       (sister (sister ?p1) (sibling ?p2)))
   =>
   (assert (cousin (cousin1 ?c1) (cousin2 ?c2))))


(defrule derive-ancestor-direct
   (declare (salience 40))
   (parent-of (parent ?a) (child ?d))
   =>
   (assert (ancestor (ancestor ?a) (descendant ?d))))

(defrule derive-ancestor-recursive
   (declare (salience 40))
   (ancestor (ancestor ?a) (descendant ?mid))
   (parent-of (parent ?mid) (child ?d))
   =>
   (assert (ancestor (ancestor ?a) (descendant ?d))))



(defrule print-results
   (declare (salience 10))
   =>
   (printout t "Родинні зв'язки:" crlf))

(defrule show-grandparents
   (declare (salience 5))
   (grandfather (grandfather ?gf) (grandchild ?gc))
   (grandmother (grandmother ?gm) (grandchild ?gc))
   =>
   (printout t "Grandparents of " ?gc ": grandfather " ?gf ", grandmother " ?gm crlf))

(defrule show-siblings
   (declare (salience 4))
   (brother (brother ?b) (sibling ?s))
   =>
   (printout t ?b " is brother of " ?s crlf))

(defrule show-sisters
   (declare (salience 4))
   (sister (sister ?sis) (sibling ?s))
   =>
   (printout t ?sis " is sister of " ?s crlf))

(defrule show-uncles
   (declare (salience 3))
   (uncle (uncle ?u) (nibling ?c))
   =>
   (printout t ?u " is uncle of " ?c crlf))

(defrule show-aunts
   (declare (salience 3))
   (aunt (aunt ?a) (nibling ?c))
   =>
   (printout t ?a " is aunt of " ?c crlf))

(defrule show-cousins
   (declare (salience 2))
   (cousin (cousin1 ?c1) (cousin2 ?c2))
   =>
   (printout t ?c1 " and " ?c2 " are cousins" crlf))

(defrule show-ancestors-third-gen
   (declare (salience 1))
   (ancestor (ancestor ?a) (descendant ?d&Alice|Mike))
   =>
   (printout t ?a " is ancestor of " ?d crlf))