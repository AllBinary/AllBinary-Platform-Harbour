// Generated Code Do Not Modify
// package org.allbinary.game.layer
#include "hbclass.ch"

CREATE CLASS TileLayerItem INHERIT ABCustomItem
   VAR f_tiledLayer
   METHOD initFields_TileLayerItem()
   METHOD jifaces()
   METHOD jinit_TileLayerItem_6(l_label, l_tiledLayer, l_layout, l_altText, l_backgroundBasicColor, l_foregroundBasicColor)
   METHOD setOwner_1_Screen(l_owner)
   METHOD getMinimumWidth_0()
   METHOD getMinimumHeight_0()
   METHOD getMinContentHeight_0()
   METHOD getMinContentWidth_0()
   METHOD getPrefContentHeight_1(l_width)
   METHOD getPrefContentWidth_1(l_height)
   METHOD paintXY_3(l_graphics, l_x, l_y)
   METHOD paintUnselected_3(l_graphics, l_x, l_y)
   METHOD getLabel_0()
   METHOD setOwner_1_Displayable(a1)
   METHOD setOwner_1(a1)
ENDCLASS

CREATE CLASS TileLayerItem_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TileLayerItem_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TileLayerItem_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TileLayerItem_jstatics
   RETURN Self

METHOD initFields_TileLayerItem() CLASS TileLayerItem
   TileLayerItem_jcls()
   RETURN Self

METHOD jifaces() CLASS TileLayerItem
   RETURN " ABCustomItemInterface " + ::ABCustomItem:jifaces()

    
METHOD jinit_TileLayerItem_6(l_label, l_tiledLayer, l_layout, l_altText, l_backgroundBasicColor, l_foregroundBasicColor) CLASS TileLayerItem
        ::ABCustomItem:jinit_ABCustomItem_3( l_label, l_backgroundBasicColor, l_foregroundBasicColor )
        ::initFields_TileLayerItem()
        Self:f_tiledLayer := l_tiledLayer
   RETURN Self

    
METHOD setOwner_1_Screen(l_owner) CLASS TileLayerItem
    RETURN NIL

    
METHOD getMinimumWidth_0() CLASS TileLayerItem
        RETURN Self:f_tiledLayer:getWidth_0()

    
METHOD getMinimumHeight_0() CLASS TileLayerItem
        RETURN Self:f_tiledLayer:getHeight_0()

    
METHOD getMinContentHeight_0() CLASS TileLayerItem
        RETURN Self:f_tiledLayer:getHeight_0()

    
METHOD getMinContentWidth_0() CLASS TileLayerItem
        RETURN Self:f_tiledLayer:getWidth_0()

    
METHOD getPrefContentHeight_1(l_width) CLASS TileLayerItem
        RETURN Self:f_tiledLayer:getHeight_0()

    
METHOD getPrefContentWidth_1(l_height) CLASS TileLayerItem
        RETURN Self:f_tiledLayer:getWidth_0()

    
METHOD paintXY_3(l_graphics, l_x, l_y) CLASS TileLayerItem
        Self:f_tiledLayer:setPosition_3( l_x, l_y, Self:f_tiledLayer:getZP_0() )
        Self:f_tiledLayer:paint_1( l_graphics )
    RETURN NIL

    
METHOD paintUnselected_3(l_graphics, l_x, l_y) CLASS TileLayerItem
    RETURN NIL

    
METHOD getLabel_0() CLASS TileLayerItem
        RETURN ::ABCustomItem:getLabel_0()


METHOD setOwner_1_Displayable(a1) CLASS TileLayerItem
    RETURN __objSendMsg( ::ABCustomItem, "setOwner_1_Displayable", a1 )

METHOD setOwner_1(a1) CLASS TileLayerItem
    IF JR_IsA(a1, "Screen")
        RETURN ::setOwner_1_Screen(a1)
    ENDIF
    IF JR_IsA(a1, "Displayable")
        RETURN ::setOwner_1_Displayable(a1)
    ENDIF
    RETURN ::setOwner_1_Screen(a1)


