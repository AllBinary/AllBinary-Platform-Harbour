// Generated Code Do Not Modify
// package org.allbinary.logic.visual.transform.info.objectConfig.generator
#include "hbclass.ch"

CREATE CLASS TransformInfoObjectConfigGeneratorInterface INHERIT JObject
   MESSAGE jinit_TransformInfoObjectConfigG_6a34c5e608 METHOD jm1()
   METHOD process_1(l_input)
ENDCLASS

CREATE CLASS TransformInfoObjectConfigGeneratorInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TransformInfoObjectConfigGeneratorInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TransformInfoObjectConfigGeneratorInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TransformInfoObjectConfigGeneratorInterface_jstatics
   RETURN Self

METHOD jm1() CLASS TransformInfoObjectConfigGeneratorInterface
   RETURN Self

    
METHOD process_1(l_input) CLASS TransformInfoObjectConfigGeneratorInterface
   Break( JR_AbstractMethod( "process" ) )
   RETURN NIL



