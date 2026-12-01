// Generated Code Do Not Modify
// package org.allbinary.graphics.paint
#include "hbclass.ch"

CREATE CLASS InitUpdatePaintableInterface INHERIT JObject
   METHOD jifaces()
   MESSAGE jinit_InitUpdatePaintableInterface_0 METHOD jm1()
ENDCLASS

CREATE CLASS InitUpdatePaintableInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION InitUpdatePaintableInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InitUpdatePaintableInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InitUpdatePaintableInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS InitUpdatePaintableInterface
   RETURN " InitInterface UpdateInterface PaintableInterface " + ::JObject:jifaces()

METHOD jm1() CLASS InitUpdatePaintableInterface
   RETURN Self



