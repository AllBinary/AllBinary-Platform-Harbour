// Generated Code Do Not Modify
// package org.allbinary.logic.control.contraints.price
#include "hbclass.ch"

CREATE CLASS PriceConstraintInterface INHERIT JObject
   METHOD jifaces()
   METHOD jinit_PriceConstraintInterface_0()
ENDCLASS

CREATE CLASS PriceConstraintInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PriceConstraintInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PriceConstraintInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PriceConstraintInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS PriceConstraintInterface
   RETURN " MinMaxDoubleConstraintInterface " + ::JObject:jifaces()

METHOD jinit_PriceConstraintInterface_0() CLASS PriceConstraintInterface
   RETURN Self



