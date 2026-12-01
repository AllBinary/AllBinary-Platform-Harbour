// Generated Code Do Not Modify
// package org.allbinary.game.ag.layer.pickup.life
#include "hbclass.ch"

CREATE CLASS LifeLayerFactory INHERIT JObject
   METHOD initFields_LifeLayerFactory()
   METHOD jifaces()
   METHOD jinit_LifeLayerFactory_0()
   METHOD getInstance_0()
ENDCLASS

CREATE CLASS LifeLayerFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION LifeLayerFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LifeLayerFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LifeLayerFactory_jstatics
   RETURN Self

METHOD initFields_LifeLayerFactory() CLASS LifeLayerFactory
   LifeLayerFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS LifeLayerFactory
   RETURN " AllBinaryLayerFactoryInterface " + ::JObject:jifaces()

METHOD jinit_LifeLayerFactory_0() CLASS LifeLayerFactory
   ::JObject:jinit_JObject_0()
   ::initFields_LifeLayerFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS LifeLayerFactory
        RETURN LifeLayer():jinit_LifeLayer_0()



