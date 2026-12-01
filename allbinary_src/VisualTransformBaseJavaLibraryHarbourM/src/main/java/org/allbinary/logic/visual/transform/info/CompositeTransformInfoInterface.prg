// Generated Code Do Not Modify
// package org.allbinary.logic.visual.transform.info
#include "hbclass.ch"

CREATE CLASS CompositeTransformInfoInterface INHERIT JObject
   MESSAGE jinit_CompositeTransformInfoInterface_0 METHOD jm1()
   METHOD getTransformInfoInterface_0()
ENDCLASS

CREATE CLASS CompositeTransformInfoInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CompositeTransformInfoInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CompositeTransformInfoInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CompositeTransformInfoInterface_jstatics
   RETURN Self

METHOD jm1() CLASS CompositeTransformInfoInterface
   RETURN Self

    
METHOD getTransformInfoInterface_0() CLASS CompositeTransformInfoInterface
   Break( JR_AbstractMethod( "getTransformInfoInterface" ) )
   RETURN NIL



