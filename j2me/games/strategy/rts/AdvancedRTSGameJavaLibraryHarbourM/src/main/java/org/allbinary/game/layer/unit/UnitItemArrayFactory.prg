// Generated Code Do Not Modify
// package org.allbinary.game.layer.unit
#include "hbclass.ch"

CREATE CLASS UnitItemArrayFactory INHERIT JObject
   VAR f_commonSeps
   VAR f_basicColor
   VAR f_resources
   METHOD initFields_UnitItemArrayFactory()
   METHOD jifaces()
   METHOD jinit_UnitItemArrayFactory_1(l_resources)
   METHOD createFlagItem_2(l_flagResources, l_layerInterfaceFactoryInterface)
   METHOD createNamedFlagItem_3(l_flagResources, l_name, l_layerInterfaceFactoryInterface)
   METHOD getItems_0()
   METHOD getResources_0()
   METHOD indexOf_1(l_basicGameResources)
ENDCLASS

CREATE CLASS UnitItemArrayFactory_jstatics
   VAR f_ITEMS
   METHOD jclinit()
ENDCLASS

FUNCTION UnitItemArrayFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := UnitItemArrayFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS UnitItemArrayFactory_jstatics
    ::f_ITEMS := CustomItemUtil_jcls():getInstance_0():f_CUSTOM_ITEM_ARRAY
   RETURN Self

METHOD initFields_UnitItemArrayFactory() CLASS UnitItemArrayFactory
   UnitItemArrayFactory_jcls()
    ::f_commonSeps := CommonSeps_jcls():getInstance_0()
    ::f_basicColor := BasicColorFactory_jcls():getInstance_0():f_WHITE
   RETURN Self

METHOD jifaces() CLASS UnitItemArrayFactory
   RETURN " ItemArraySingletonFactoryInterface " + ::JObject:jifaces()

    
METHOD jinit_UnitItemArrayFactory_1(l_resources) CLASS UnitItemArrayFactory
   ::JObject:jinit_JObject_0()
   ::initFields_UnitItemArrayFactory()
        Self:f_resources := l_resources
   RETURN Self

    
METHOD createFlagItem_2(l_flagResources, l_layerInterfaceFactoryInterface) CLASS UnitItemArrayFactory
   LOCAL l_name, l_index
        l_name := l_flagResources:f_NAME
        l_index := l_name:indexOf_1( Self:f_commonSeps:f_SPACE )
        IF ( l_index >= 0 )
            l_name := l_name:substring_1( l_index )
        ENDIF
        RETURN ::createNamedFlagItem_3( l_flagResources, l_name, l_layerInterfaceFactoryInterface )

    
METHOD createNamedFlagItem_3(l_flagResources, l_name, l_layerInterfaceFactoryInterface) CLASS UnitItemArrayFactory
   LOCAL l_IMAGE_CACHE, l_image, l_item
        l_IMAGE_CACHE := GameFeatureImageCacheFactory_jcls():getInstance_0()
        l_image := l_IMAGE_CACHE:getWithKey_1( l_flagResources:f_RESOURCE_ICON )
        l_item := LayerInterfaceFactoryImageItem():jinit_LayerInterfaceFactoryImageItem_7( l_name, l_image, LcduiImageItem_jcls():f_LAYOUT_DEFAULT, l_flagResources:f_NAME, Self:f_basicColor, { RTSLayerTextAnimation():jinit_RTSLayerTextAnimation_2( RTSGameStrings_jcls():getInstance_0():f_DRAGGABLE, l_image ) }, l_layerInterfaceFactoryInterface )
        RETURN l_item

    
METHOD getItems_0() CLASS UnitItemArrayFactory
        RETURN UnitItemArrayFactory_jcls():f_ITEMS

    
METHOD getResources_0() CLASS UnitItemArrayFactory
        RETURN Self:f_resources

    
METHOD indexOf_1(l_basicGameResources) CLASS UnitItemArrayFactory
   LOCAL l_index, jvforN78798
        l_index := JR_I32( Len( Self:f_resources ) - 1 )
        jvforN78798 := .T.
        DO WHILE IIF( jvforN78798, ( jvforN78798 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
            IF ( JR_Eq( Self:f_resources[ l_index + 1 ], l_basicGameResources ) )
                RETURN l_index
            ENDIF
        ENDDO
        RETURN JR_I32( - ( 1 ) )



