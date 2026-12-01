// Generated Code Do Not Modify
// package org.allbinary.graphics.displayable
#include "hbclass.ch"

CREATE CLASS ScalableListener INHERIT JObject
   METHOD jinit_ScalableListener_0()
   METHOD getRatio_1(l_ratio)
   METHOD getLeft_1(l_xOffset)
   METHOD getTop_1(l_yOffset)
   METHOD scale_1(l_ratio)
ENDCLASS

CREATE CLASS ScalableListener_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION ScalableListener_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := ScalableListener_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS ScalableListener_jstatics
   RETURN Self

METHOD jinit_ScalableListener_0() CLASS ScalableListener
   RETURN Self

    
METHOD getRatio_1(l_ratio) CLASS ScalableListener
   Break( JR_AbstractMethod( "getRatio" ) )
   RETURN NIL

    
METHOD getLeft_1(l_xOffset) CLASS ScalableListener
   Break( JR_AbstractMethod( "getLeft" ) )
   RETURN NIL

    
METHOD getTop_1(l_yOffset) CLASS ScalableListener
   Break( JR_AbstractMethod( "getTop" ) )
   RETURN NIL

    
METHOD scale_1(l_ratio) CLASS ScalableListener
   Break( JR_AbstractMethod( "scale" ) )
   RETURN NIL



