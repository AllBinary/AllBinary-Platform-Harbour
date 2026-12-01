// Generated Code Do Not Modify
// package org.allbinary.game.layer
#include "hbclass.ch"

CREATE CLASS AllBinaryJ2METiledLayer INHERIT AllBinaryTiledLayer
   VAR f_tiledLayerP
   VAR f_debugColor INIT 0
   VAR f_font2
   METHOD initFields_AllBinaryJ2METiledLayer()
   METHOD jinit_AllBinaryJ2METiledLayer_4(l_dataId, l_tiledLayer, l_mapTwoDArray, l_debugColor)
   METHOD paint_1(l_graphics)
   METHOD paintDebug_1(l_graphics)
   METHOD moveDXY_2(l_dx, l_dy)
   METHOD setPosition_3(l_x, l_y, l_z)
   METHOD getTiledLayer_0()
   METHOD getCellWidth_0()
   METHOD getCellHeight_0()
   METHOD getCell_2(l_col, l_row)
   METHOD getColumns_0()
   METHOD getRows_0()
   METHOD setCell_3(l_col, l_row, l_index)
   METHOD getAnimatedTile_1(l_animationTileIndex)
ENDCLASS

CREATE CLASS AllBinaryJ2METiledLayer_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AllBinaryJ2METiledLayer_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AllBinaryJ2METiledLayer_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AllBinaryJ2METiledLayer_jstatics
   RETURN Self

METHOD initFields_AllBinaryJ2METiledLayer() CLASS AllBinaryJ2METiledLayer
   AllBinaryJ2METiledLayer_jcls()
    ::f_font2 := Font_jcls():getFont_3( Font_jcls():f_FACE_SYSTEM, Font_jcls():f_STYLE_PLAIN, 4 )
   RETURN Self

    
METHOD jinit_AllBinaryJ2METiledLayer_4(l_dataId, l_tiledLayer, l_mapTwoDArray, l_debugColor) CLASS AllBinaryJ2METiledLayer
        ::AllBinaryTiledLayer:jinit_AllBinaryTiledLayer_5( l_dataId, l_tiledLayer:getWidth_0(), l_tiledLayer:getHeight_0(), l_tiledLayer:getCellWidth_0(), l_tiledLayer:getCellHeight_0() )
        ::initFields_AllBinaryJ2METiledLayer()
        Self:f_tiledLayerP := l_tiledLayer
        Self:f_debugColor := l_debugColor
        ::setCells_1( l_mapTwoDArray )
   RETURN Self

    
METHOD paint_1(l_graphics) CLASS AllBinaryJ2METiledLayer
        Self:f_tiledLayerP:paint_1( l_graphics )
    RETURN NIL

    
METHOD paintDebug_1(l_graphics) CLASS AllBinaryJ2METiledLayer
   LOCAL l_font, l_x, l_y, l_firstColumn, l_firstRow, l_totalColumns, l_totalRows, l_x0, l_tile, l_tileHeight, l_tileWidth, l_commonSeps, l_stringMaker, l_rowIndex, jvforN70559, l_columnIndex, jvforN70592
        l_font := l_graphics:getFont_0()
        l_graphics:setFont_1( Self:f_font2 )
        l_graphics:setColor_1( Self:f_debugColor )
        l_x := Self:f_tiledLayerP:getX_0()
        l_y := Self:f_tiledLayerP:getY_0()
        l_firstColumn := 0
        l_firstRow := 0
        l_totalColumns := Self:f_tiledLayerP:getColumns_0()
        l_totalRows := Self:f_tiledLayerP:getRows_0()
        l_x0 := l_x
        l_tile := 0
        l_tileHeight := Self:f_tiledLayerP:getCellHeight_0()
        l_tileWidth := Self:f_tiledLayerP:getCellWidth_0()
        l_commonSeps := CommonSeps_jcls():getInstance_0()
        l_stringMaker := StringMaker():jinit_StringMaker_0()
        l_rowIndex := l_firstRow
        jvforN70559 := .T.
        DO WHILE IIF( jvforN70559, ( jvforN70559 := .F., .T. ), ( l_rowIndex++, l_y := JR_I32( l_y + l_tileHeight ), .T. ) ) .AND. ( ( l_rowIndex < l_totalRows ) )
            l_x := l_x0
            l_columnIndex := l_firstColumn
            jvforN70592 := .T.
            DO WHILE IIF( jvforN70592, ( jvforN70592 := .F., .T. ), ( l_columnIndex++, l_x := JR_I32( l_x + l_tileWidth ), .T. ) ) .AND. ( ( l_columnIndex < l_totalColumns ) )
                l_tile := Self:f_tiledLayerP:getCell_2( l_columnIndex, l_rowIndex )
                IF ( l_tile < 0 )
                    l_tile := Self:f_tiledLayerP:getAnimatedTile_1( l_tile )
                ENDIF
                IF ( l_tile == 0 )
                    LOOP
                ENDIF
                l_tile--
                l_stringMaker:delete_2( 0, l_stringMaker:length_0() )
                l_graphics:drawString_4( l_stringMaker:appendint_1( l_columnIndex ):append_1( l_commonSeps:f_COMMA ):appendint_1( l_rowIndex ):append_1( l_commonSeps:f_COLON ):appendint_1( l_tile ):toString_0(), JR_I32( l_x + 5 ), JR_I32( l_y + 10 ), 0 )
            ENDDO
        ENDDO
        l_graphics:setFont_1( l_font )
    RETURN NIL

    
METHOD moveDXY_2(l_dx, l_dy) CLASS AllBinaryJ2METiledLayer
        Self:f_tiledLayerP:move_2( l_dx, l_dy )
        ::AllBinaryTiledLayer:moveDXY_2( JR_I32( - ( l_dx ) ), JR_I32( - ( l_dy ) ) )
    RETURN NIL

    
METHOD setPosition_3(l_x, l_y, l_z) CLASS AllBinaryJ2METiledLayer
        Self:f_tiledLayerP:setPosition_2( l_x, l_y )
        ::AllBinaryTiledLayer:setPosition_3( JR_I32( - ( l_x ) ), JR_I32( - ( l_y ) ), l_z )
    RETURN NIL

    
METHOD getTiledLayer_0() CLASS AllBinaryJ2METiledLayer
        RETURN Self:f_tiledLayerP

    
METHOD getCellWidth_0() CLASS AllBinaryJ2METiledLayer
        RETURN Self:f_tiledLayerP:getCellWidth_0()

    
METHOD getCellHeight_0() CLASS AllBinaryJ2METiledLayer
        RETURN Self:f_tiledLayerP:getCellHeight_0()

    
METHOD getCell_2(l_col, l_row) CLASS AllBinaryJ2METiledLayer
        RETURN Self:f_tiledLayerP:getCell_2( l_col, l_row )

    
METHOD getColumns_0() CLASS AllBinaryJ2METiledLayer
        RETURN Self:f_tiledLayerP:getColumns_0()

    
METHOD getRows_0() CLASS AllBinaryJ2METiledLayer
        RETURN Self:f_tiledLayerP:getRows_0()

    
METHOD setCell_3(l_col, l_row, l_index) CLASS AllBinaryJ2METiledLayer
        Self:f_tiledLayerP:setCell_3( l_col, l_row, l_index )
    RETURN NIL

    
METHOD getAnimatedTile_1(l_animationTileIndex) CLASS AllBinaryJ2METiledLayer
        RETURN Self:f_tiledLayerP:getAnimatedTile_1( l_animationTileIndex )



