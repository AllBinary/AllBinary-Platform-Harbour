// Generated Code Do Not Modify
// package org.allbinary.canvas
#include "hbclass.ch"

CREATE CLASS AndroidGameStatistics INHERIT BaseGameStatistics
   VAR f_view
   VAR f_totalOnDraws INIT 0
   VAR f_ANDROID_STRING_ARRAY
   VAR f_TOTAL_ONDRAWS
   VAR f_ONDRAWS_RATE
   METHOD initFields_AndroidGameStatistics()
   METHOD jinit_AndroidGameStatistics_0()
   METHOD initView_1(l_view)
   METHOD process_0()
   METHOD nextOnDraw_0()
   METHOD toStringArray_0()
   METHOD toString_0()
ENDCLASS

CREATE CLASS AndroidGameStatistics_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AndroidGameStatistics_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AndroidGameStatistics_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AndroidGameStatistics_jstatics
   RETURN Self

METHOD initFields_AndroidGameStatistics() CLASS AndroidGameStatistics
   AndroidGameStatistics_jcls()
    ::f_view := BaseViewWrapper_jcls():f_NULL_VIEW_WRAPPER
    ::f_ANDROID_STRING_ARRAY := JR_NewArray( 14, NIL )
    ::f_TOTAL_ONDRAWS := e" Total onDraws: "
    ::f_ONDRAWS_RATE := e" onDraws(/10) Sec: "
   RETURN Self

    
METHOD jinit_AndroidGameStatistics_0() CLASS AndroidGameStatistics
   LOCAL l_stringUtil, l_index, jvforN66955
   ::BaseGameStatistics:jinit_BaseGameStatistics_0()
   ::initFields_AndroidGameStatistics()
        l_stringUtil := StringUtil_jcls():getInstance_0()
        l_index := 0
        jvforN66955 := .T.
        DO WHILE IIF( jvforN66955, ( jvforN66955 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Len( Self:f_ANDROID_STRING_ARRAY ) ) )
            Self:f_ANDROID_STRING_ARRAY[ l_index + 1 ] := l_stringUtil:f_EMPTY_STRING
        ENDDO
   RETURN Self

    
METHOD initView_1(l_view) CLASS AndroidGameStatistics
        ::BaseGameStatistics:init_0()
        Self:f_view := ViewWrapper():jinit_ViewWrapper_1( l_view )
        Self:f_totalOnDraws := 0
    RETURN NIL

    
METHOD process_0() CLASS AndroidGameStatistics
        Self:f_view:postInvalidate_0()
    RETURN NIL

    
METHOD nextOnDraw_0() CLASS AndroidGameStatistics
        Self:f_totalOnDraws++
    RETURN NIL

    
METHOD toStringArray_0() CLASS AndroidGameStatistics
   LOCAL l_stringArray, l_index, jvforN67475, l_totalTime
        l_stringArray := ::BaseGameStatistics:toStringArray_0()
        l_index := 0
        jvforN67475 := .T.
        DO WHILE IIF( jvforN67475, ( jvforN67475 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < Len( l_stringArray ) ) )
            Self:f_ANDROID_STRING_ARRAY[ l_index + 1 ] := l_stringArray[ l_index + 1 ]
        ENDDO
        l_totalTime := ::getTimeDelayHelper_0():getElapsed_1( Self:f_gameTickTimeDelayHelper:f_startTime )
        l_totalTime := (JR_LDiv( l_totalTime, 10000 ))
        Self:f_ANDROID_STRING_ARRAY[ 11 ] := Self:f_TOTAL_ONDRAWS
        Self:f_ANDROID_STRING_ARRAY[ 12 ] := Long_jcls():toString_1( Self:f_totalOnDraws )
        Self:f_ANDROID_STRING_ARRAY[ 13 ] := Self:f_ONDRAWS_RATE
        Self:f_ANDROID_STRING_ARRAY[ 14 ] := Long_jcls():toString_1( JR_LDiv( Self:f_totalOnDraws, l_totalTime ) )
        RETURN Self:f_ANDROID_STRING_ARRAY

    
METHOD toString_0() CLASS AndroidGameStatistics
   LOCAL l_totalTime, l_stringBuffer, l_drawsOverTime
        l_totalTime := ::getTimeDelayHelper_0():getElapsed_1( Self:f_gameTickTimeDelayHelper:f_startTime )
        l_totalTime := (JR_LDiv( l_totalTime, 1000 ))
        IF ( l_totalTime > 0 )
            l_stringBuffer := StringMaker():jinit_StringMaker_0()
            l_stringBuffer:append_1( ::BaseGameStatistics:toStringAt_1( l_totalTime ) )
            IF ( Self:f_totalOnDraws > 0 )
                l_stringBuffer:append_1( Self:f_TOTAL_ONDRAWS )
                l_stringBuffer:append_1( Long_jcls():toString_1( Self:f_totalOnDraws ) )
                l_stringBuffer:append_1( Self:f_ONDRAWS_RATE )
                l_drawsOverTime := Long_jcls():toString_1( JR_LDiv( Self:f_totalOnDraws, l_totalTime ) )
                l_stringBuffer:append_1( l_drawsOverTime )
            ENDIF
            RETURN l_stringBuffer:toString_0()
        ELSE
            RETURN Self:f_NOT
        ENDIF
    RETURN NIL



