// Generated Code Do Not Modify
// package org.allbinary.game.ag.layer.weapon.mine
#include "hbclass.ch"

CREATE CLASS MineLayerFactory INHERIT JObject
   VAR f_viewPositionFactoryInterface
   METHOD initFields_MineLayerFactory()
   METHOD jifaces()
   METHOD jinit_MineLayerFactory_1(l_viewPositionFactoryInterface)
   METHOD getInstance_0()
ENDCLASS

CREATE CLASS MineLayerFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MineLayerFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MineLayerFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MineLayerFactory_jstatics
   RETURN Self

METHOD initFields_MineLayerFactory() CLASS MineLayerFactory
   MineLayerFactory_jcls()
   RETURN Self

METHOD jifaces() CLASS MineLayerFactory
   RETURN " AllBinaryLayerFactoryInterface " + ::JObject:jifaces()

    
METHOD jinit_MineLayerFactory_1(l_viewPositionFactoryInterface) CLASS MineLayerFactory
   ::JObject:jinit_JObject_0()
   ::initFields_MineLayerFactory()
        Self:f_viewPositionFactoryInterface := l_viewPositionFactoryInterface
   RETURN Self

    
METHOD getInstance_0() CLASS MineLayerFactory
        RETURN MineLayer():jinit_MineLayer_1( Self:f_viewPositionFactoryInterface:getInstance_0() )



