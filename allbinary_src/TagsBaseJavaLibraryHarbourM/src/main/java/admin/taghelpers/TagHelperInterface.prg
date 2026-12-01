// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS TagHelperInterface INHERIT JObject
   METHOD jinit_TagHelperInterface_0()
ENDCLASS

CREATE CLASS TagHelperInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TagHelperInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TagHelperInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TagHelperInterface_jstatics
   RETURN Self

METHOD jinit_TagHelperInterface_0() CLASS TagHelperInterface
   RETURN Self



