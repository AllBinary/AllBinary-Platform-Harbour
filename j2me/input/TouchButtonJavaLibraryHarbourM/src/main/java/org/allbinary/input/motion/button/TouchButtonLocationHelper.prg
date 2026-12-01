// Generated Code Do Not Modify
// package org.allbinary.input.motion.button
#include "hbclass.ch"

CREATE CLASS TouchButtonLocationHelper INHERIT JObject
   VAR f_totalColumns INIT 0
   VAR f_totalRows INIT 0
   VAR f_columnsRemainder INIT 0
   VAR f_rowsRemainder INIT 0
   VAR f_columnsRemainderHalf INIT 0
   VAR f_rowsRemainderHalf INIT 0
   METHOD initFields_TouchButtonLocationHelper()
   METHOD jinit_TouchButtonLocationHelper_0()
   METHOD getTotalColumns_0()
   METHOD getTotalRows_0()
   METHOD getColumnsRemainder_0()
   METHOD getRowsRemainder_0()
   METHOD getColumnsRemainderHalf_0()
   METHOD getRowsRemainderHalf_0()
   METHOD toString_0()
ENDCLASS

CREATE CLASS TouchButtonLocationHelper_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TouchButtonLocationHelper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TouchButtonLocationHelper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TouchButtonLocationHelper_jstatics
   RETURN Self

METHOD initFields_TouchButtonLocationHelper() CLASS TouchButtonLocationHelper
   TouchButtonLocationHelper_jcls()
   RETURN Self

    
METHOD jinit_TouchButtonLocationHelper_0() CLASS TouchButtonLocationHelper
   LOCAL l_buttonSize, l_displayInfo
   ::JObject:jinit_JObject_0()
   ::initFields_TouchButtonLocationHelper()
        l_buttonSize := CommonButtons_jcls():getInstance_0():f_STANDARD_BUTTON_SIZE
        l_displayInfo := DisplayInfoSingleton_jcls():getInstance_0()
        Self:f_totalColumns := Math_jcls():round_1( JR_F32( JR_FDiv( JR_F32( l_displayInfo:getLastWidth_0() ), JR_F32( l_buttonSize ) ) ) )
        Self:f_totalRows := Math_jcls():round_1( JR_F32( JR_FDiv( JR_F32( l_displayInfo:getLastHeight_0() ), JR_F32( l_buttonSize ) ) ) )
        Self:f_columnsRemainder := JR_IRem( l_displayInfo:getLastWidth_0(), l_buttonSize )
        Self:f_columnsRemainderHalf := (hb_bitShift( Self:f_columnsRemainder, - hb_bitAnd( 1, 31 ) ))
        Self:f_rowsRemainder := JR_IRem( l_displayInfo:getLastHeight_0(), l_buttonSize )
        Self:f_rowsRemainderHalf := (hb_bitShift( Self:f_rowsRemainder, - hb_bitAnd( 1, 31 ) ))
   RETURN Self

    
METHOD getTotalColumns_0() CLASS TouchButtonLocationHelper
        RETURN Self:f_totalColumns

    
METHOD getTotalRows_0() CLASS TouchButtonLocationHelper
        RETURN Self:f_totalRows

    
METHOD getColumnsRemainder_0() CLASS TouchButtonLocationHelper
        RETURN Self:f_columnsRemainder

    
METHOD getRowsRemainder_0() CLASS TouchButtonLocationHelper
        RETURN Self:f_rowsRemainder

    
METHOD getColumnsRemainderHalf_0() CLASS TouchButtonLocationHelper
        RETURN Self:f_columnsRemainderHalf

    
METHOD getRowsRemainderHalf_0() CLASS TouchButtonLocationHelper
        RETURN Self:f_rowsRemainderHalf

    
METHOD toString_0() CLASS TouchButtonLocationHelper
   LOCAL l_stringBuffer
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( e"totalColumns: " )
        l_stringBuffer:appendint_1( Self:f_totalColumns )
        l_stringBuffer:append_1( e" totalRows: " )
        l_stringBuffer:appendint_1( Self:f_totalRows )
        l_stringBuffer:append_1( e" columnsRemainder: " )
        l_stringBuffer:appendint_1( Self:f_columnsRemainder )
        l_stringBuffer:append_1( e" rowsRemainder: " )
        l_stringBuffer:appendint_1( Self:f_rowsRemainder )
        l_stringBuffer:append_1( e" columnsRemainderHalf: " )
        l_stringBuffer:appendint_1( Self:f_columnsRemainderHalf )
        l_stringBuffer:append_1( e" rowsRemainderHalf: " )
        l_stringBuffer:appendint_1( Self:f_rowsRemainderHalf )
        RETURN l_stringBuffer:toString_0()



