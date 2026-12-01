// Generated Code Do Not Modify
// package org.allbinary.game.behavior.topview.placement
#include "hbclass.ch"

CREATE CLASS PropsTileMapPlacementVisitor INHERIT TileMapPlacementVisitor
   VAR f_logUtil
   VAR f_randomFactory
   MESSAGE initFields_PropsTileMapPlacementVisitor METHOD jm1()
   MESSAGE jinit_PropsTileMapPlacementVisitor_0 METHOD jm2()
   METHOD visit_2(l_lastMap, l_mapData)
   METHOD visit2_4(l_mapArray, l_mapData, l_index, l_index2)
ENDCLASS

CREATE CLASS PropsTileMapPlacementVisitor_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION PropsTileMapPlacementVisitor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := PropsTileMapPlacementVisitor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS PropsTileMapPlacementVisitor_jstatics
   RETURN Self

METHOD jm1() CLASS PropsTileMapPlacementVisitor
   PropsTileMapPlacementVisitor_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_randomFactory := MyRandomFactory_jcls():getInstance_0()
   RETURN Self

METHOD jm2() CLASS PropsTileMapPlacementVisitor
   ::TileMapPlacementVisitor:jinit_TileMapPlacementVisitor_0()
   ::initFields_PropsTileMapPlacementVisitor()
   RETURN Self

    
METHOD visit_2(l_lastMap, l_mapData) CLASS PropsTileMapPlacementVisitor
   LOCAL l_layerIndex, l_tileLayer, l_mapArray, l_size, l_size2, l_index, jvforN70344, l_index2, jvforN70352, l_randomInt
        l_layerIndex := 0
        l_tileLayer := (l_lastMap:getLayer_1( l_layerIndex ))
        l_mapArray := l_tileLayer:getMapArray_0()
        l_size := Len( l_mapData )
        l_size2 := Len( l_mapData[ 1 ] )
        l_index := 0
        jvforN70344 := .T.
        DO WHILE IIF( jvforN70344, ( jvforN70344 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_index2 := 0
            jvforN70352 := .T.
            DO WHILE IIF( jvforN70352, ( jvforN70352 := .F., .T. ), ( l_index2++, .T. ) ) .AND. ( ( l_index2 < l_size2 ) )
                IF ( JR_Eq( l_mapArray[ l_index + 1 ][ l_index2 + 1 ], 14 ) )
                ELSE
                    ::visit2_4( l_mapArray, l_mapData, l_index, l_index2 )
                ENDIF
                IF ( JR_IRem( l_index, 7 ) == 0 )
                    IF ( JR_Eq( l_mapArray[ l_index + 1 ][ l_index2 + 1 ], 19 ) )
                        l_randomInt := Self:f_randomFactory:getAbsoluteNextIntAllowZero_1( 3 )
                        IF ( l_randomInt == 0 )
                            l_mapData[ l_index + 1 ][ l_index2 + 1 ] := 1
                        ELSEIF ( l_randomInt == 1 )
                            l_mapData[ l_index + 1 ][ l_index2 + 1 ] := 81
                        ELSEIF ( l_randomInt == 2 )
                            l_mapData[ l_index + 1 ][ l_index2 + 1 ] := 97
                        ENDIF
                    ELSEIF ( JR_Eq( l_mapArray[ l_index + 1 ][ l_index2 + 1 ], 17 ) )
                        l_randomInt := Self:f_randomFactory:getAbsoluteNextIntAllowZero_1( 3 )
                        IF ( l_randomInt == 0 )
                            l_mapData[ l_index + 1 ][ l_index2 + 1 ] := 17
                        ELSEIF ( l_randomInt == 1 )
                            l_mapData[ l_index + 1 ][ l_index2 + 1 ] := 81
                        ELSEIF ( l_randomInt == 2 )
                            l_mapData[ l_index + 1 ][ l_index2 + 1 ] := 97
                        ENDIF
                    ENDIF
                ENDIF
                IF ( JR_IRem( l_index2, 7 ) == 0 )
                    IF ( JR_Eq( l_mapArray[ l_index + 1 ][ l_index2 + 1 ], 34 ) )
                        l_randomInt := Self:f_randomFactory:getAbsoluteNextIntAllowZero_1( 4 )
                        IF ( l_randomInt == 0 )
                            l_mapData[ l_index + 1 ][ l_index2 + 1 ] := 33
                        ELSEIF ( l_randomInt == 1 )
                            l_mapData[ l_index + 1 ][ l_index2 + 1 ] := 65
                        ELSEIF ( l_randomInt == 2 )
                            l_mapData[ l_index + 1 ][ l_index2 + 1 ] := 81
                        ELSEIF ( l_randomInt == 3 )
                            l_mapData[ l_index + 1 ][ l_index2 + 1 ] := 97
                        ENDIF
                    ENDIF
                ENDIF
            ENDDO
        ENDDO
    RETURN NIL

    
METHOD visit2_4(l_mapArray, l_mapData, l_index, l_index2) CLASS PropsTileMapPlacementVisitor
   LOCAL l_commonStrings, l_countX, l_countY, l_index3, l_index4, jvforN71967, l_index5, jvforN72187, l_index6, jvforN72195, l_x, l_y
        l_commonStrings := CommonStrings_jcls():getInstance_0()
        l_countX := 0
        l_countY := 0
        l_index3 := JR_I32( l_index - 1 )
        l_index4 := JR_I32( l_index2 - 1 )
        jvforN71967 := .T.
        DO WHILE IIF( jvforN71967, ( jvforN71967 := .F., .T. ), ( l_index4--, .T. ) ) .AND. ( ( l_index4 > 0 ) )
            l_index3--
            IF ( ( l_index3 < 0 ) .OR. ( l_index4 < 0 ) )
                RETURN NIL
            ENDIF
            IF ( ( ! JR_Eq( l_mapArray[ l_index3 + 1 ][ l_index4 + 1 ], 14 ) ) .OR. ( ! JR_Eq( l_mapData[ l_index3 + 1 ][ l_index4 + 1 ], 0 ) ) )
                IF ( ( l_countX > 10 ) .AND. ( l_countY > 10 ) )
                    l_index5 := JR_I32( l_index3 + 1 )
                    jvforN72187 := .T.
                    DO WHILE IIF( jvforN72187, ( jvforN72187 := .F., .T. ), ( l_index5++, .T. ) ) .AND. ( ( l_index5 < JR_I32( l_index - 1 ) ) )
                        l_index6 := JR_I32( l_index4 + 1 )
                        jvforN72195 := .T.
                        DO WHILE IIF( jvforN72195, ( jvforN72195 := .F., .T. ), ( l_index6++, .T. ) ) .AND. ( ( l_index6 < JR_I32( l_index2 - 1 ) ) )
                            IF ( ( ! JR_Eq( l_mapArray[ l_index5 + 1 ][ l_index6 + 1 ], 14 ) ) .OR. ( ! JR_Eq( l_mapData[ l_index5 + 1 ][ l_index6 + 1 ], 0 ) ) )
                                RETURN NIL
                            ENDIF
                        ENDDO
                    ENDDO
                    l_x := JR_I32( l_index - (JR_IDiv( l_countX, 2 )) )
                    l_y := JR_I32( l_index2 - (JR_IDiv( l_countY, 2 )) )
                    IF ( ( ( ( l_x >= 0 ) .AND. ( l_y >= 0 ) ) .AND. ( l_x < Len( l_mapData ) ) ) .AND. ( l_y < Len( l_mapData[ 1 ] ) ) )
                    ENDIF
                ENDIF
                RETURN NIL
            ENDIF
            l_countY++
            l_countX++
        ENDDO
    RETURN NIL



