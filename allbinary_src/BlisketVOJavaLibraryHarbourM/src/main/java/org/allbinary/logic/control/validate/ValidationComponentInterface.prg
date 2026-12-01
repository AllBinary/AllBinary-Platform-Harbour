// Generated Code Do Not Modify
// package org.allbinary.logic.control.validate
#include "hbclass.ch"

CREATE CLASS ValidationComponentInterface INHERIT JObject
   METHOD jifaces()
   MESSAGE jinit_ValidationComponentInterface_0 METHOD jm1()
ENDCLASS

CREATE CLASS ValidationComponentInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ValidationComponentInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ValidationComponentInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ValidationComponentInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS ValidationComponentInterface
   RETURN " TransformInterface ValidationInterface " + ::JObject:jifaces()

METHOD jm1() CLASS ValidationComponentInterface
   RETURN Self



