// Generated Code Do Not Modify
// package org.allbinary.graphics.color
#include "hbclass.ch"

CREATE CLASS SmallBasicColorCacheFactory INHERIT JObject
   VAR f_SIZE INIT 0
   VAR f_INDEX_TO_COLOR
   VAR f_BASIC_COLOR_ARRAY
   VAR f_colorIndex INIT 0
   MESSAGE initFields_SmallBasicColorCacheFactory METHOD jm1()
   METHOD jinit_SmallBasicColorCacheFactory_0()
   METHOD add_1(l_basicDefaultColor)
   METHOD getAndOrCreate_1(l_colorAsInt)
ENDCLASS

CREATE CLASS SmallBasicColorCacheFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION SmallBasicColorCacheFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SmallBasicColorCacheFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SmallBasicColorCacheFactory_jstatics
    ::f_instance := SmallBasicColorCacheFactory():jinit_SmallBasicColorCacheFactory_0()
   RETURN Self

METHOD jm1() CLASS SmallBasicColorCacheFactory
   SmallBasicColorCacheFactory_jcls()
    ::f_SIZE := 255
    ::f_INDEX_TO_COLOR := JR_NewArray( Self:f_SIZE, 0 )
    ::f_BASIC_COLOR_ARRAY := JR_NewArray( Self:f_SIZE, NIL )
    ::f_colorIndex := 0
   RETURN Self

    
METHOD getInstance_0() CLASS SmallBasicColorCacheFactory_jstatics
        RETURN SmallBasicColorCacheFactory_jcls():f_instance

    
METHOD jinit_SmallBasicColorCacheFactory_0() CLASS SmallBasicColorCacheFactory
   ::JObject:jinit_JObject_0()
   ::initFields_SmallBasicColorCacheFactory()
   RETURN Self

    
METHOD add_1(l_basicDefaultColor) CLASS SmallBasicColorCacheFactory
        Self:f_BASIC_COLOR_ARRAY[ Self:f_colorIndex + 1 ] := l_basicDefaultColor
        Self:f_INDEX_TO_COLOR[ Self:f_colorIndex + 1 ] := l_basicDefaultColor:intValue_0()
        Self:f_colorIndex++
    RETURN NIL

    
METHOD getAndOrCreate_1(l_colorAsInt) CLASS SmallBasicColorCacheFactory
   LOCAL l_basicColor, l_index, jvforN66869, l_ALPHA_MASK
        l_basicColor := NIL
        l_index := 0
        jvforN66869 := .T.
        DO WHILE IIF( jvforN66869, ( jvforN66869 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Self:f_SIZE ) )
            IF ( Self:f_INDEX_TO_COLOR[ l_index + 1 ] == l_colorAsInt )
                RETURN Self:f_BASIC_COLOR_ARRAY[ l_index + 1 ]
            ENDIF
        ENDDO
        l_ALPHA_MASK := JR_I32( 0xFF000000 )
        l_basicColor := BasicColorFactory_jcls():getInstance_0():createInstanceAN_3( hb_bitAnd( l_colorAsInt, l_ALPHA_MASK ), hb_bitAnd( l_colorAsInt, 0x00FFFFFF ), StringUtil_jcls():getInstance_0():f_EMPTY_STRING )
        ::add_1( l_basicColor )
        RETURN l_basicColor



