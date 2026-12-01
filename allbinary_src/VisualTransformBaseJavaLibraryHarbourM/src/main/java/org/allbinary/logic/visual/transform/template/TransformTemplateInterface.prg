// Generated Code Do Not Modify
// package org.allbinary.logic.visual.transform.template
#include "hbclass.ch"

CREATE CLASS TransformTemplateInterface INHERIT JObject
   METHOD jinit_TransformTemplateInterface_0()
   METHOD getName_0()
ENDCLASS

CREATE CLASS TransformTemplateInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TransformTemplateInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TransformTemplateInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TransformTemplateInterface_jstatics
   RETURN Self

METHOD jinit_TransformTemplateInterface_0() CLASS TransformTemplateInterface
   RETURN Self

    
METHOD getName_0() CLASS TransformTemplateInterface
   Break( JR_AbstractMethod( "getName" ) )
   RETURN NIL



