// Generated Code Do Not Modify
// package org.allbinary.game.behavior.topview.placement
#include "hbclass.ch"

CREATE CLASS AllAnimationsEverywhereTileMapPl_ecdffc38a0 INHERIT TileMapPlacementVisitor
   MESSAGE initFields_AllAnimationsEverywhe_78836c344c METHOD jm1()
   MESSAGE jinit_AllAnimationsEverywhereTil_6be1f50db6 METHOD jm2()
   METHOD visit_2(l_lastMap, l_mapData)
ENDCLASS

CREATE CLASS AllAnimationsEverywhereTileMapPl_ecdffc38a0_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AllAnimationsEverywhereTileMapPl_ecdffc38a0_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AllAnimationsEverywhereTileMapPl_ecdffc38a0_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AllAnimationsEverywhereTileMapPl_ecdffc38a0_jstatics
   RETURN Self

METHOD jm1() CLASS AllAnimationsEverywhereTileMapPl_ecdffc38a0
   AllAnimationsEverywhereTileMapPl_ecdffc38a0_jcls()
   RETURN Self

METHOD jm2() CLASS AllAnimationsEverywhereTileMapPl_ecdffc38a0
   ::TileMapPlacementVisitor:jinit_TileMapPlacementVisitor_0()
   ::initFields_AllAnimationsEverywhe_78836c344c()
   RETURN Self

    
METHOD visit_2(l_lastMap, l_mapData) CLASS AllAnimationsEverywhereTileMapPl_ecdffc38a0
   LOCAL l_size, l_size2, l_index, jvforN67625, l_index2, jvforN67633
        l_size := Len( l_mapData )
        l_size2 := JR_I32( Len( l_mapData[ 1 ] ) - 7 )
        l_index := 0
        jvforN67625 := .T.
        DO WHILE IIF( jvforN67625, ( jvforN67625 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_index2 := 0
            jvforN67633 := .T.
            DO WHILE IIF( jvforN67633, ( jvforN67633 := .F., .T. ), ( l_index2 := JR_I32( l_index2 + 7 ), .T. ) ) .AND. ( ( l_index2 < l_size2 ) )
                l_mapData[ l_index + 1 ][ l_index2 + 1 ] := 1
                l_mapData[ l_index + 1 ][ JR_I32( l_index2 + 1 ) + 1 ] := 17
                l_mapData[ l_index + 1 ][ JR_I32( l_index2 + 2 ) + 1 ] := 33
                l_mapData[ l_index + 1 ][ JR_I32( l_index2 + 3 ) + 1 ] := 49
                l_mapData[ l_index + 1 ][ JR_I32( l_index2 + 4 ) + 1 ] := 65
                l_mapData[ l_index + 1 ][ JR_I32( l_index2 + 5 ) + 1 ] := 81
                l_mapData[ l_index + 1 ][ JR_I32( l_index2 + 6 ) + 1 ] := 97
            ENDDO
        ENDDO
    RETURN NIL



