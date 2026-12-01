// Generated Code Do Not Modify
// package org.allbinary.game.ag.layer.pickup.health
#include "hbclass.ch"

CREATE CLASS HealLayerFactory INHERIT JObject
   METHOD initFields_HealLayerFactory()
   METHOD jifaces()
   METHOD jinit_HealLayerFactory_0()
   METHOD getInstance_0()
ENDCLASS

CREATE CLASS HealLayerFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION HealLayerFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := HealLayerFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS HealLayerFactory_jstatics
   RETURN Self

METHOD initFields_HealLayerFactory() CLASS HealLayerFactory
   HealLayerFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS HealLayerFactory
   RETURN " AllBinaryLayerFactoryInterface " + ::JObject:jifaces()

METHOD jinit_HealLayerFactory_0() CLASS HealLayerFactory
   ::JObject:jinit_JObject_0()
   ::initFields_HealLayerFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS HealLayerFactory
        RETURN HealLayer():jinit_HealLayer_0()



