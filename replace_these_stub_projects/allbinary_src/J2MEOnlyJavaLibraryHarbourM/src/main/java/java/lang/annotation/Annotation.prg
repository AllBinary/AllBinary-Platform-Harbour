// Generated Code Do Not Modify
// package java.lang.annotation
#include "hbclass.ch"

CREATE CLASS Annotation INHERIT JObject
   METHOD jinit_Annotation_0()
   METHOD annotationType_0()
ENDCLASS

CREATE CLASS Annotation_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION Annotation_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := Annotation_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS Annotation_jstatics
   RETURN Self

METHOD jinit_Annotation_0() CLASS Annotation
   RETURN Self

    
METHOD annotationType_0() CLASS Annotation
   Break( JR_AbstractMethod( "annotationType" ) )
   RETURN NIL



