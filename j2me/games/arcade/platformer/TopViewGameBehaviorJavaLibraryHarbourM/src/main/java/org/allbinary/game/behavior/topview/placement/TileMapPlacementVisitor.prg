// Generated Code Do Not Modify
// package org.allbinary.game.behavior.topview.placement
#include "hbclass.ch"

CREATE CLASS TileMapPlacementVisitor INHERIT JObject
   METHOD initFields_TileMapPlacementVisitor()
   METHOD jinit_TileMapPlacementVisitor_0()
   METHOD visit_2(l_lastMap, l_mapData)
ENDCLASS

CREATE CLASS TileMapPlacementVisitor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TileMapPlacementVisitor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TileMapPlacementVisitor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TileMapPlacementVisitor_jstatics
   RETURN Self

METHOD initFields_TileMapPlacementVisitor() CLASS TileMapPlacementVisitor
   TileMapPlacementVisitor_jcls()
   RETURN Self

METHOD jinit_TileMapPlacementVisitor_0() CLASS TileMapPlacementVisitor
   ::JObject:jinit_JObject_0()
   ::initFields_TileMapPlacementVisitor()
   RETURN Self

    
METHOD visit_2(l_lastMap, l_mapData) CLASS TileMapPlacementVisitor
    RETURN NIL



