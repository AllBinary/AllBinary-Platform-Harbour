// Generated Code Do Not Modify
// package org.allbinary.game.layer.item
#include "hbclass.ch"

CREATE CLASS LayerInterfaceFactoryImageItem INHERIT ABCustomImageItem
   VAR f_animationArray
   VAR f_layerInterfaceFactoryInterface
   MESSAGE initFields_LayerInterfaceFactoryImageItem METHOD jm1()
   MESSAGE jinit_LayerInterfaceFactoryImageItem_7 METHOD jm2(l_label, l_img, l_layout, l_altText, l_basicColor, l_animationArray, l_layerInterfaceFactoryInterface)
   MESSAGE getLayerInterfaceFactoryInterface_0 METHOD jm3()
   METHOD paintXY_3(l_graphics, l_x, l_y)
ENDCLASS

CREATE CLASS LayerInterfaceFactoryImageItem_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION LayerInterfaceFactoryImageItem_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LayerInterfaceFactoryImageItem_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LayerInterfaceFactoryImageItem_jstatics
   RETURN Self

METHOD jm1() CLASS LayerInterfaceFactoryImageItem
   LayerInterfaceFactoryImageItem_jcls()
   RETURN Self

    
METHOD jm2(l_label, l_img, l_layout, l_altText, l_basicColor, l_animationArray, l_layerInterfaceFactoryInterface) CLASS LayerInterfaceFactoryImageItem
        ::ABCustomImageItem:jinit_ABCustomImageItem_6( l_label, l_img, l_layout, l_altText, l_basicColor, 0 )
        ::initFields_LayerInterfaceFactoryImageItem()
        Self:f_animationArray := l_animationArray
        Self:f_layerInterfaceFactoryInterface := l_layerInterfaceFactoryInterface
   RETURN Self

    
METHOD jm3() CLASS LayerInterfaceFactoryImageItem
        RETURN Self:f_layerInterfaceFactoryInterface

    
METHOD paintXY_3(l_graphics, l_x, l_y) CLASS LayerInterfaceFactoryImageItem
   LOCAL l_index
        ::ABCustomImageItem:paintXY_3( l_graphics, l_x, l_y )
        l_index := Len( Self:f_animationArray )
        DO WHILE ( ( ( --l_index ) >= 0 ) )
            Self:f_animationArray[ l_index + 1 ]:paintXY_3( l_graphics, l_x, l_y )
        ENDDO
    RETURN NIL



