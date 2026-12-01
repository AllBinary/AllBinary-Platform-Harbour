// Generated Code Do Not Modify
// package org.allbinary.layer
#include "hbclass.ch"

CREATE CLASS AllBinaryLayerFactoryInterface INHERIT JObject
   MESSAGE jinit_AllBinaryLayerFactoryInterface_0 METHOD jm1()
   METHOD getInstance_0()
ENDCLASS

CREATE CLASS AllBinaryLayerFactoryInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AllBinaryLayerFactoryInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AllBinaryLayerFactoryInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AllBinaryLayerFactoryInterface_jstatics
   RETURN Self

METHOD jm1() CLASS AllBinaryLayerFactoryInterface
   RETURN Self

    
METHOD getInstance_0() CLASS AllBinaryLayerFactoryInterface
   Break( JR_AbstractMethod( "getInstance" ) )
   RETURN NIL



