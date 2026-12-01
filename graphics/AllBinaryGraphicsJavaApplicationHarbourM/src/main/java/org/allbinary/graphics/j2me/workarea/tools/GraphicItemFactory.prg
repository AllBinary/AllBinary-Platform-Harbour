// Generated Code Do Not Modify
// package org.allbinary.graphics.j2me.workarea.tools
#include "hbclass.ch"

CREATE CLASS GraphicItemFactory INHERIT JObject
   VAR f_graphicItems
   VAR f_DEFAULT
   METHOD initFields_GraphicItemFactory()
   METHOD jinit_GraphicItemFactory_0()
   METHOD getInstance_1_String(l_itemName)
   METHOD getInstance_1_BasicArrayList(l_graphicItemNodeList)
   METHOD getInstance_1(a1)
ENDCLASS

CREATE CLASS GraphicItemFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION GraphicItemFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GraphicItemFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GraphicItemFactory_jstatics
    ::f_instance := GraphicItemFactory():jinit_GraphicItemFactory_0()
   RETURN Self

METHOD initFields_GraphicItemFactory() CLASS GraphicItemFactory
   GraphicItemFactory_jcls()
    ::f_DEFAULT := SelectionToolFactory():jinit_SelectionToolFactory_0()
   RETURN Self

    
METHOD getInstance_0() CLASS GraphicItemFactory_jstatics
        RETURN GraphicItemFactory_jcls():f_instance

    
METHOD jinit_GraphicItemFactory_0() CLASS GraphicItemFactory
   ::JObject:jinit_JObject_0()
   ::initFields_GraphicItemFactory()
        Self:f_graphicItems := StdUtil_jcls():getInstance_0():createHashMap_0()
        Self:f_graphicItems:put_2( LinesGraphicItem_jcls():getStaticName_0(), LinesGraphicItemFactory():jinit_LinesGraphicItemFactory_0() )
   RETURN Self

    
METHOD getInstance_1_String(l_itemName) CLASS GraphicItemFactory
   LOCAL l_graphicsItemInterfaceFactoryInterface
        l_graphicsItemInterfaceFactoryInterface := Self:f_graphicItems:get_1( l_itemName )
        IF ( l_graphicsItemInterfaceFactoryInterface == NIL )
            l_graphicsItemInterfaceFactoryInterface := ::f_DEFAULT
        ENDIF
        RETURN l_graphicsItemInterfaceFactoryInterface

    
METHOD getInstance_1_BasicArrayList(l_graphicItemNodeList) CLASS GraphicItemFactory
   LOCAL l_numberOfItems, l_graphicItemHashMap, l_index, jvforN69978, l_graphicItem
        l_numberOfItems := l_graphicItemNodeList:size_0()
        l_graphicItemHashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
        IF LOGGING_jcls():contains_1( LOGGING_jcls():f_MENUEVENT )
        ENDIF
        l_index := 0
        jvforN69978 := .T.
        DO WHILE IIF( jvforN69978, ( jvforN69978 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_numberOfItems ) )
            l_graphicItem := GraphicItemBuilder_jcls():getInstance_1( l_graphicItemNodeList:get_1( l_index ) )
            l_graphicItemHashMap:put_2( l_graphicItem:getTreeNode_0(), l_graphicItem )
        ENDDO
        RETURN l_graphicItemHashMap


METHOD getInstance_1(a1) CLASS GraphicItemFactory
    IF JR_IsStr(a1)
        RETURN ::getInstance_1_String(a1)
    ENDIF
    IF JR_IsA(a1, "BasicArrayList")
        RETURN ::getInstance_1_BasicArrayList(a1)
    ENDIF
    RETURN ::getInstance_1_String(a1)


