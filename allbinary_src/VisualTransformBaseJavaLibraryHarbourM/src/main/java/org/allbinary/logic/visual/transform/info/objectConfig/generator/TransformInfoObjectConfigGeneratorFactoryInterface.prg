// Generated Code Do Not Modify
// package org.allbinary.logic.visual.transform.info.objectConfig.generator
#include "hbclass.ch"

CREATE CLASS TransformInfoObjectConfigGenerat_eecd334e8c INHERIT JObject
   MESSAGE jinit_TransformInfoObjectConfigG_a0e9ad1e22 METHOD jm1()
   METHOD getInstance_1(l_transformInfoInterface)
ENDCLASS

CREATE CLASS TransformInfoObjectConfigGenerat_eecd334e8c_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TransformInfoObjectConfigGenerat_eecd334e8c_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TransformInfoObjectConfigGenerat_eecd334e8c_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TransformInfoObjectConfigGenerat_eecd334e8c_jstatics
   RETURN Self

METHOD jm1() CLASS TransformInfoObjectConfigGenerat_eecd334e8c
   RETURN Self

    
METHOD getInstance_1(l_transformInfoInterface) CLASS TransformInfoObjectConfigGenerat_eecd334e8c
   Break( JR_AbstractMethod( "getInstance" ) )
   RETURN NIL



