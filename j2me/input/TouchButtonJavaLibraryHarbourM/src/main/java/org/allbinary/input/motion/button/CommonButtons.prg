// Generated Code Do Not Modify
// package org.allbinary.input.motion.button
#include "hbclass.ch"

CREATE CLASS CommonButtons INHERIT JObject
   VAR f_STANDARD_BUTTON_SIZE INIT 0
   VAR f_NORMAL_BUTTON
   VAR f_LARGE_BUTTON
   METHOD initFields_CommonButtons()
   METHOD jinit_CommonButtons_0()
ENDCLASS

CREATE CLASS CommonButtons_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION CommonButtons_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CommonButtons_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CommonButtons_jstatics
    ::f_instance := CommonButtons():jinit_CommonButtons_0()
   RETURN Self

METHOD initFields_CommonButtons() CLASS CommonButtons
   CommonButtons_jcls()
   RETURN Self

    
METHOD getInstance_0() CLASS CommonButtons_jstatics
        RETURN CommonButtons_jcls():f_instance

    
METHOD jinit_CommonButtons_0() CLASS CommonButtons
   LOCAL l_displayInfo, l_commonButtonSize, l_totalColumns, l_totalRows, l_max
   ::JObject:jinit_JObject_0()
   ::initFields_CommonButtons()
        l_displayInfo := DisplayInfoSingleton_jcls():getInstance_0()
        l_commonButtonSize := 128
        DO WHILE ( l_commonButtonSize > 64 )
            l_totalColumns := JR_IDiv( l_displayInfo:getLastWidth_0(), l_commonButtonSize )
            l_totalRows := JR_IDiv( l_displayInfo:getLastHeight_0(), l_commonButtonSize )
            l_max := l_totalColumns
            IF ( l_totalRows > l_max )
                l_max := l_totalRows
            ENDIF
            IF ( l_max > 9 )
                EXIT
            ENDIF
            l_commonButtonSize := hb_bitShift( l_commonButtonSize, - hb_bitAnd( 1, 31 ) )
        ENDDO
        Self:f_STANDARD_BUTTON_SIZE := l_commonButtonSize
        Self:f_NORMAL_BUTTON := Rectangle():jinit_Rectangle_3( PointFactory_jcls():getInstance_0():f_ZERO_ZERO, Self:f_STANDARD_BUTTON_SIZE, Self:f_STANDARD_BUTTON_SIZE )
        Self:f_LARGE_BUTTON := Rectangle():jinit_Rectangle_3( PointFactory_jcls():getInstance_0():f_ZERO_ZERO, JR_I32( hb_bitShift( Self:f_STANDARD_BUTTON_SIZE, hb_bitAnd( 1, 31 ) ) ), JR_I32( hb_bitShift( Self:f_STANDARD_BUTTON_SIZE, hb_bitAnd( 1, 31 ) ) ) )
   RETURN Self



