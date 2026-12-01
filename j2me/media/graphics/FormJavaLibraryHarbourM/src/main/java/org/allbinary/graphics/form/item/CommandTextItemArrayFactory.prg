// Generated Code Do Not Modify
// package org.allbinary.graphics.form.item
#include "hbclass.ch"

CREATE CLASS CommandTextItemArrayFactory INHERIT JObject
   VAR f_list
   VAR f_visitorInterface
   MESSAGE initFields_CommandTextItemArrayFactory METHOD jm1()
   METHOD jinit_CommandTextItemArrayFactory_1(l_visitorInterface)
   METHOD getInstance_3(l_vector, l_backgroundBasicColor, l_foregroundBasicColor)
ENDCLASS

CREATE CLASS CommandTextItemArrayFactory_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION CommandTextItemArrayFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CommandTextItemArrayFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CommandTextItemArrayFactory_jstatics
   RETURN Self

METHOD jm1() CLASS CommandTextItemArrayFactory
   CommandTextItemArrayFactory_jcls()
    ::f_list := BasicArrayListD():jinit_BasicArrayListD_0()
   RETURN Self

    
METHOD jinit_CommandTextItemArrayFactory_1(l_visitorInterface) CLASS CommandTextItemArrayFactory
   ::JObject:jinit_JObject_0()
   ::initFields_CommandTextItemArrayFactory()
        Self:f_visitorInterface := l_visitorInterface
   RETURN Self

    
METHOD getInstance_3(l_vector, l_backgroundBasicColor, l_foregroundBasicColor) CLASS CommandTextItemArrayFactory
   LOCAL l_vectorUtil, l_size, l_textItem, l_priorityLimit, l_displayInfo, l_isLargeEnoughDisplayForBigMenu, l_command, l_index, jvforN73687, l_aBoolean, l_textItemArray, l_size2, jvforN74222
        l_vectorUtil := VectorUtil_jcls():getInstance_0()
        l_size := l_vectorUtil:getSize_1( l_vector )
        Self:f_list:clear_0()
        l_textItem := NIL
        l_priorityLimit := 7
        l_displayInfo := DisplayInfoSingleton_jcls():getInstance_0()
        l_isLargeEnoughDisplayForBigMenu := ( (( l_displayInfo:isPortrait_0() .AND. ( l_displayInfo:getLastHeight_0() >= ScreenInfo_jcls():getInstance_0():f_MEDIUM_WIDTH ) )) .OR. (( ( ! l_displayInfo:isPortrait_0() ) .AND. ( l_displayInfo:getLastWidth_0() >= ScreenInfo_jcls():getInstance_0():f_MEDIUM_WIDTH ) )) )
        IF ( ( ! l_isLargeEnoughDisplayForBigMenu ) .AND. ( l_size > 3 ) )
            l_priorityLimit := 3
        ENDIF
        l_command := NIL
        l_index := 0
        jvforN73687 := .T.
        DO WHILE IIF( jvforN73687, ( jvforN73687 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_command := l_vectorUtil:elementAt_2( l_vector, l_index )
            IF ( l_command:getPriority_0() < l_priorityLimit )
                l_aBoolean := Self:f_visitorInterface:visit_1( l_command )
                IF l_aBoolean:booleanValue_0()
                    l_textItem := CommandTextItem():jinit_CommandTextItem_5( l_command, LcduiImageItem_jcls():f_LAYOUT_DEFAULT, StringUtil_jcls():getInstance_0():f_EMPTY_STRING, l_backgroundBasicColor, l_foregroundBasicColor )
                    Self:f_list:add_1( l_textItem )
                ENDIF
            ENDIF
        ENDDO
        l_textItemArray := JR_NewArray( Self:f_list:size_0(), NIL )
        l_size2 := Len( l_textItemArray )
        l_index := 0
        jvforN74222 := .T.
        DO WHILE IIF( jvforN74222, ( jvforN74222 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size2 ) )
            l_textItemArray[ l_index + 1 ] := Self:f_list:f_objectArray[ l_index + 1 ]
        ENDDO
        RETURN l_textItemArray



