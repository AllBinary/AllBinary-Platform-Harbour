// Generated Code Do Not Modify
// package org.allbinary.game.layer
#include "hbclass.ch"

CREATE CLASS AllBinaryTiledLayer INHERIT Layer
   VAR f_cellWidth INIT 0
   VAR f_cellHeight INIT 0
   VAR f_halfWidth INIT 0
   VAR f_halfHeight INIT 0
   VAR f_halfCellWidth INIT 0
   VAR f_halfCellHeight INIT 0
   VAR f_dataId
   METHOD initFields_AllBinaryTiledLayer()
   METHOD jifaces()
   METHOD jinit_AllBinaryTiledLayer_5(l_dataId, l_width, l_height, l_cellWidth, l_cellHeight)
   METHOD setCells_1(l_mapTwoDArray)
   METHOD updateCells_3(l_mapTwoDArray, l_fromTileId, l_toTileId)
   METHOD getName_0()
   METHOD paint_1(l_graphics)
   METHOD paintThreed_1(l_graphics)
   METHOD getX2_0()
   METHOD getY2_0()
   METHOD getZ2_0()
   METHOD getCellWidth_0()
   METHOD getCellHeight_0()
   METHOD getCell_2(l_col, l_row)
   METHOD getColumns_0()
   METHOD getRows_0()
   METHOD setCell_3(l_col, l_row, l_tileIndex)
   METHOD getHalfWidth_0()
   METHOD getHalfHeight_0()
   METHOD getDataId_0()
   METHOD getHalfCellWidth_0()
   METHOD getHalfCellHeight_0()
   METHOD isOnTileLayer_2(l_column, l_row)
   METHOD getAnimatedTile_1(l_animationTileIndex)
ENDCLASS

CREATE CLASS AllBinaryTiledLayer_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AllBinaryTiledLayer_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AllBinaryTiledLayer_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AllBinaryTiledLayer_jstatics
   RETURN Self

METHOD initFields_AllBinaryTiledLayer() CLASS AllBinaryTiledLayer
   AllBinaryTiledLayer_jcls()
   RETURN Self

METHOD jifaces() CLASS AllBinaryTiledLayer
   RETURN " NamedInterface PaintableInterface " + ::Layer:jifaces()

    
METHOD jinit_AllBinaryTiledLayer_5(l_dataId, l_width, l_height, l_cellWidth, l_cellHeight) CLASS AllBinaryTiledLayer
        ::Layer:jinit_Layer_2( 0, 0 )
        ::initFields_AllBinaryTiledLayer()
        Self:f_dataId := l_dataId
        ::setLayerWidth_1( l_width )
        ::setLayerHeight_1( l_height )
        ::Layer:setPosition_3( 0, 0, 0 )
        Self:f_cellWidth := l_cellWidth
        Self:f_cellHeight := l_cellHeight
        Self:f_halfWidth := (hb_bitShift( ::getWidth_0(), - hb_bitAnd( 1, 31 ) ))
        Self:f_halfHeight := (hb_bitShift( ::getHeight_0(), - hb_bitAnd( 1, 31 ) ))
        Self:f_halfCellWidth := (hb_bitShift( l_cellWidth, - hb_bitAnd( 1, 31 ) ))
        Self:f_halfCellHeight := (hb_bitShift( l_cellHeight, - hb_bitAnd( 1, 31 ) ))
   RETURN Self

    
METHOD setCells_1(l_mapTwoDArray) CLASS AllBinaryTiledLayer
   LOCAL l_stringBuffer, l_rows, l_columns, l_col, jvforN70279, l_row, jvforN70287
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( e"Start: r: " )
        l_stringBuffer:appendint_1( Len( l_mapTwoDArray ) )
        l_stringBuffer:append_1( e" c: " )
        l_stringBuffer:appendint_1( Len( l_mapTwoDArray[ 1 ] ) )
        l_stringBuffer:append_1( e" rows: " )
        l_stringBuffer:appendint_1( ::getRows_0() )
        l_stringBuffer:append_1( e" columns: " )
        l_stringBuffer:appendint_1( ::getColumns_0() )
        Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, e"setCells" )
        l_rows := ::getRows_0()
        l_columns := ::getColumns_0()
        l_col := 0
        jvforN70279 := .T.
        DO WHILE IIF( jvforN70279, ( jvforN70279 := .F., .T. ), ( l_col++, .T. ) ) .AND. ( ( l_col < l_columns ) )
            l_row := 0
            jvforN70287 := .T.
            DO WHILE IIF( jvforN70287, ( jvforN70287 := .F., .T. ), ( l_row++, .T. ) ) .AND. ( ( l_row < l_rows ) )
                ::setCell_3( l_col, l_row, l_mapTwoDArray[ l_row + 1 ][ l_col + 1 ] )
            ENDDO
        ENDDO
    RETURN NIL

    
METHOD updateCells_3(l_mapTwoDArray, l_fromTileId, l_toTileId) CLASS AllBinaryTiledLayer
   LOCAL l_rows, l_columns, l_col, jvforN70638, l_row, jvforN70646
        l_rows := ::getRows_0()
        l_columns := ::getColumns_0()
        l_col := 0
        jvforN70638 := .T.
        DO WHILE IIF( jvforN70638, ( jvforN70638 := .F., .T. ), ( l_col++, .T. ) ) .AND. ( ( l_col < l_columns ) )
            l_row := 0
            jvforN70646 := .T.
            DO WHILE IIF( jvforN70646, ( jvforN70646 := .F., .T. ), ( l_row++, .T. ) ) .AND. ( ( l_row < l_rows ) )
                IF ( JR_Eq( l_fromTileId, l_mapTwoDArray[ l_row + 1 ][ l_col + 1 ] ) )
                    l_mapTwoDArray[ l_row + 1 ][ l_col + 1 ] := l_toTileId
                    ::setCell_3( l_col, l_row, l_mapTwoDArray[ l_row + 1 ][ l_col + 1 ] )
                ENDIF
            ENDDO
        ENDDO
    RETURN NIL

    
METHOD getName_0() CLASS AllBinaryTiledLayer
        RETURN JR_GetClass( Self ):getName_0()

    
METHOD paint_1(l_graphics) CLASS AllBinaryTiledLayer
    RETURN NIL

    
METHOD paintThreed_1(l_graphics) CLASS AllBinaryTiledLayer
    RETURN NIL

    
METHOD getX2_0() CLASS AllBinaryTiledLayer
        RETURN ( Self:f_x + ::getWidth_0() )

    
METHOD getY2_0() CLASS AllBinaryTiledLayer
        RETURN ( Self:f_y + ::getHeight_0() )

    
METHOD getZ2_0() CLASS AllBinaryTiledLayer
        RETURN JR_D2I( (( Self:f_z + ::getDepth_0() )) )

    
METHOD getCellWidth_0() CLASS AllBinaryTiledLayer
        RETURN Self:f_cellWidth

    
METHOD getCellHeight_0() CLASS AllBinaryTiledLayer
        RETURN Self:f_cellHeight

    
METHOD getCell_2(l_col, l_row) CLASS AllBinaryTiledLayer
        RETURN JR_I32( - ( 1 ) )

    
METHOD getColumns_0() CLASS AllBinaryTiledLayer
        RETURN JR_I32( - ( 1 ) )

    
METHOD getRows_0() CLASS AllBinaryTiledLayer
        RETURN JR_I32( - ( 1 ) )

    
METHOD setCell_3(l_col, l_row, l_tileIndex) CLASS AllBinaryTiledLayer
    RETURN NIL

    
METHOD getHalfWidth_0() CLASS AllBinaryTiledLayer
        RETURN Self:f_halfWidth

    
METHOD getHalfHeight_0() CLASS AllBinaryTiledLayer
        RETURN Self:f_halfHeight

    
METHOD getDataId_0() CLASS AllBinaryTiledLayer
        RETURN Self:f_dataId

    
METHOD getHalfCellWidth_0() CLASS AllBinaryTiledLayer
        RETURN Self:f_halfCellWidth

    
METHOD getHalfCellHeight_0() CLASS AllBinaryTiledLayer
        RETURN Self:f_halfCellHeight

    
METHOD isOnTileLayer_2(l_column, l_row) CLASS AllBinaryTiledLayer
        IF ( ( ( ( ::getColumns_0() > l_column ) .AND. ( ::getRows_0() > l_row ) ) .AND. ( l_row >= 0 ) ) .AND. ( l_column >= 0 ) )
            RETURN .T.
        ELSE
            RETURN .F.
        ENDIF
    RETURN NIL

    
METHOD getAnimatedTile_1(l_animationTileIndex) CLASS AllBinaryTiledLayer
        RETURN l_animationTileIndex



