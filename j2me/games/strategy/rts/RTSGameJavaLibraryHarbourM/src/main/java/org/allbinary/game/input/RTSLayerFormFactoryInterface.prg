// Generated Code Do Not Modify
// package org.allbinary.game.input
#include "hbclass.ch"

CREATE CLASS RTSLayerFormFactoryInterface INHERIT JObject
   MESSAGE jinit_RTSLayerFormFactoryInterface_0 METHOD jm1()
   METHOD getInstance_1(l_rtsLayer)
ENDCLASS

CREATE CLASS RTSLayerFormFactoryInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION RTSLayerFormFactoryInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RTSLayerFormFactoryInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RTSLayerFormFactoryInterface_jstatics
   RETURN Self

METHOD jm1() CLASS RTSLayerFormFactoryInterface
   RETURN Self

    
METHOD getInstance_1(l_rtsLayer) CLASS RTSLayerFormFactoryInterface
   Break( JR_AbstractMethod( "getInstance" ) )
   RETURN NIL



