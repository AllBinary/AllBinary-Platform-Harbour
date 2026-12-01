// Generated Code Do Not Modify
// package org.allbinary.game.input
#include "hbclass.ch"

CREATE CLASS RTSLayerFormFactory INHERIT JObject
   METHOD initFields_RTSLayerFormFactory()
   METHOD jifaces()
   METHOD jinit_RTSLayerFormFactory_0()
   METHOD getInstance_1(l_rtsLayer)
ENDCLASS

CREATE CLASS RTSLayerFormFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION RTSLayerFormFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RTSLayerFormFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RTSLayerFormFactory_jstatics
   RETURN Self

METHOD initFields_RTSLayerFormFactory() CLASS RTSLayerFormFactory
   RTSLayerFormFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS RTSLayerFormFactory
   RETURN " RTSLayerFormFactoryInterface " + ::JObject:jifaces()

METHOD jinit_RTSLayerFormFactory_0() CLASS RTSLayerFormFactory
   ::JObject:jinit_JObject_0()
   ::initFields_RTSLayerFormFactory()
   RETURN Self

    
METHOD getInstance_1(l_rtsLayer) CLASS RTSLayerFormFactory
        Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )



