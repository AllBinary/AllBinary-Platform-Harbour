// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map
#include "hbclass.ch"

CREATE CLASS BasicGeographicMapCellPositionFactory INHERIT JObject
   VAR f_logUtil
   VAR f_geographicMapCellPositionArray
   VAR f_geographicMapInterface
   VAR f_geographicMapCellPositionFactoryInterface
   VAR f_columns INIT 0
   VAR f_rows INIT 0
   VAR f_tiledLayer
   MESSAGE initFields_BasicGeographicMapCel_6e1170c877 METHOD jm1()
   MESSAGE jinit_BasicGeographicMapCellPosi_6199047d90 METHOD jm2(l_geographicMapInterface)
   METHOD init_0()
   METHOD visit_1(l_geographicMapCelPositionFactor_be0f59c2df)
   METHOD getAt_2(l_i_column, l_i_row)
   METHOD getInstance_1(l_anotherMapGeographicMapCellPosition)
   METHOD createInstance_4(l_i_column, l_i_row, l_width, l_height)
   METHOD getColumns_0()
   METHOD getRows_0()
ENDCLASS

CREATE CLASS BasicGeographicMapCellPositionFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION BasicGeographicMapCellPositionFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicGeographicMapCellPositionFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicGeographicMapCellPositionFactory_jstatics
   RETURN Self

METHOD jm1() CLASS BasicGeographicMapCellPositionFactory
   BasicGeographicMapCellPositionFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jm2(l_geographicMapInterface) CLASS BasicGeographicMapCellPositionFactory
   ::JObject:jinit_JObject_0()
   ::initFields_BasicGeographicMapCel_6e1170c877()
        Self:f_geographicMapInterface := l_geographicMapInterface
        Self:f_geographicMapCellPositionFactoryInterface := Self:f_geographicMapInterface:getGeographicMapCellPositionFact_21535f59ff()
        Self:f_tiledLayer := Self:f_geographicMapInterface:getAllBinaryTiledLayer_0()
        Self:f_columns := Self:f_tiledLayer:getColumns_0()
        Self:f_rows := Self:f_tiledLayer:getRows_0()
        Self:f_geographicMapCellPositionArray := JR_NewArray2( Self:f_rows, Self:f_columns, NIL )
        ::init_0()
   RETURN Self

    
METHOD init_0() CLASS BasicGeographicMapCellPositionFactory
   LOCAL l_tiledLayer, l_columns, l_rows, l_width, l_height, l_column, jvforN70571, l_row, jvforN70579
        l_tiledLayer := Self:f_tiledLayer
        l_columns := ::getColumns_0()
        l_rows := ::getRows_0()
        l_width := l_tiledLayer:getCellWidth_0()
        l_height := l_tiledLayer:getCellHeight_0()
        l_column := 0
        jvforN70571 := .T.
        DO WHILE IIF( jvforN70571, ( jvforN70571 := .F., .T. ), ( l_column++, .T. ) ) .AND. ( ( l_column < l_columns ) )
            l_row := 0
            jvforN70579 := .T.
            DO WHILE IIF( jvforN70579, ( jvforN70579 := .F., .T. ), ( l_row++, .T. ) ) .AND. ( ( l_row < l_rows ) )
                ::createInstance_4( l_column, l_row, l_width, l_height )
            ENDDO
        ENDDO
    RETURN NIL

    
METHOD visit_1(l_geographicMapCelPositionFactor_be0f59c2df) CLASS BasicGeographicMapCellPositionFactory
   LOCAL l_tiledLayer, l_columns, l_rows, l_cellPosition, l_column, jvforN70976, l_row, jvforN70984, jvcN70941, l_e, l_commonSeps
        l_tiledLayer := Self:f_tiledLayer
        l_columns := ::getColumns_0()
        l_rows := ::getRows_0()
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_cellPosition := NIL
            l_column := 0
            jvforN70976 := .T.
            DO WHILE IIF( jvforN70976, ( jvforN70976 := .F., .T. ), ( l_column++, .T. ) ) .AND. ( ( l_column < l_columns ) )
                l_row := 0
                jvforN70984 := .T.
                DO WHILE IIF( jvforN70984, ( jvforN70984 := .F., .T. ), ( l_row++, .T. ) ) .AND. ( ( l_row < l_rows ) )
                    l_cellPosition := ::getAt_2( l_column, l_row )
                    l_geographicMapCelPositionFactor_be0f59c2df:visit_2( l_tiledLayer, l_cellPosition )
                ENDDO
            ENDDO
        RECOVER USING jvcN70941
            IF ValType( jvcN70941 ) != "C"
                jvcN70941 := JR_Caught( jvcN70941 )
                IF JR_InstanceOf( jvcN70941, "Exception" )
                l_e := jvcN70941
            l_commonSeps := CommonSeps_jcls():getInstance_0()
            Self:f_logUtil:put_4( StringMaker():jinit_StringMaker_0():append_1( l_commonSeps:f_BRACKET_OPEN ):appendint_1( l_rows ):append_1( l_commonSeps:f_BRACKET_CLOSE ):append_1( l_commonSeps:f_BRACKET_OPEN ):appendint_1( l_columns ):append_1( l_commonSeps:f_BRACKET_CLOSE ):toString_0(), Self, e"visit", l_e )
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN70941 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD getAt_2(l_i_column, l_i_row) CLASS BasicGeographicMapCellPositionFactory
        RETURN Self:f_geographicMapCellPositionArray[ l_i_row + 1 ][ l_i_column + 1 ]

    
METHOD getInstance_1(l_anotherMapGeographicMapCellPosition) CLASS BasicGeographicMapCellPositionFactory
        RETURN ::getAt_2( l_anotherMapGeographicMapCellPosition:getColumn_0(), l_anotherMapGeographicMapCellPosition:getRow_0() )

    
METHOD createInstance_4(l_i_column, l_i_row, l_width, l_height) CLASS BasicGeographicMapCellPositionFactory
   LOCAL l_cellPositionCanBeNull
        l_cellPositionCanBeNull := Self:f_geographicMapCellPositionArray[ l_i_row + 1 ][ l_i_column + 1 ]
        IF ( l_cellPositionCanBeNull == NIL )
            l_cellPositionCanBeNull := Self:f_geographicMapCellPositionFactoryInterface:getInstance_7( Self:f_geographicMapInterface, l_i_column, l_i_row, Self:f_columns, Self:f_rows, l_width, l_height )
            Self:f_geographicMapCellPositionArray[ l_i_row + 1 ][ l_i_column + 1 ] := l_cellPositionCanBeNull
        ENDIF
        RETURN l_cellPositionCanBeNull

    
METHOD getColumns_0() CLASS BasicGeographicMapCellPositionFactory
        RETURN Self:f_columns

    
METHOD getRows_0() CLASS BasicGeographicMapCellPositionFactory
        RETURN Self:f_rows



