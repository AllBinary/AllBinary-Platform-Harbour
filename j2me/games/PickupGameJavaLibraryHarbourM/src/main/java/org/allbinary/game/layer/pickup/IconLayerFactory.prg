// Generated Code Do Not Modify
// package org.allbinary.game.layer.pickup
#include "hbclass.ch"

CREATE CLASS IconLayerFactory INHERIT JObject
   METHOD initFields_IconLayerFactory()
   METHOD jinit_IconLayerFactory_0()
ENDCLASS

CREATE CLASS IconLayerFactory_jstatics
   METHOD jclinit()
   METHOD getInstance_3(l_animationInterface, l_width, l_height)
ENDCLASS

FUNCTION IconLayerFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := IconLayerFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS IconLayerFactory_jstatics
   RETURN Self

METHOD initFields_IconLayerFactory() CLASS IconLayerFactory
   IconLayerFactory_jcls()
   RETURN Self

METHOD jinit_IconLayerFactory_0() CLASS IconLayerFactory
   ::JObject:jinit_JObject_0()
   ::initFields_IconLayerFactory()
   RETURN Self

    
METHOD getInstance_3(l_animationInterface, l_width, l_height) CLASS IconLayerFactory_jstatics
        RETURN IconLayer():jinit_IconLayer_3( l_animationInterface, l_width, l_height )



