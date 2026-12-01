// Generated Code Do Not Modify
// package org.allbinary.game.layer.behavior
#include "hbclass.ch"

CREATE CLASS GameLayerBehavior INHERIT JObject
   METHOD initFields_GameLayerBehavior()
   METHOD jinit_GameLayerBehavior_0()
ENDCLASS

CREATE CLASS GameLayerBehavior_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GameLayerBehavior_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameLayerBehavior_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameLayerBehavior_jstatics
   RETURN Self

METHOD initFields_GameLayerBehavior() CLASS GameLayerBehavior
   GameLayerBehavior_jcls()
   RETURN Self

METHOD jinit_GameLayerBehavior_0() CLASS GameLayerBehavior
   ::JObject:jinit_JObject_0()
   ::initFields_GameLayerBehavior()
   RETURN Self



