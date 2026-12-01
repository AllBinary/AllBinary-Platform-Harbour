// Generated Code Do Not Modify
// package org.allbinary.logic.control.contraints.size
#include "hbclass.ch"

CREATE CLASS SizeConstraintInterface INHERIT JObject
   METHOD jifaces()
   METHOD jinit_SizeConstraintInterface_0()
ENDCLASS

CREATE CLASS SizeConstraintInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SizeConstraintInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SizeConstraintInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SizeConstraintInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS SizeConstraintInterface
   RETURN " MinMaxIntConstraintInterface " + ::JObject:jifaces()

METHOD jinit_SizeConstraintInterface_0() CLASS SizeConstraintInterface
   RETURN Self



