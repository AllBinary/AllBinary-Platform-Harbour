// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS TableInterface INHERIT JObject
   METHOD jifaces()
   METHOD jinit_TableInterface_0()
ENDCLASS

CREATE CLASS TableInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TableInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TableInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TableInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS TableInterface
   RETURN " BasicTableInterface ModifyTableInterface " + ::JObject:jifaces()

METHOD jinit_TableInterface_0() CLASS TableInterface
   RETURN Self



