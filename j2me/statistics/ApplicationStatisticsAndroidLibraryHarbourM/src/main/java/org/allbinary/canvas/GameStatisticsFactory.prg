// Generated Code Do Not Modify
// package org.allbinary.canvas
#include "hbclass.ch"

CREATE CLASS GameStatisticsFactory INHERIT AndroidGameStatistics
   VAR f_stringBuffer
   METHOD initFields_GameStatisticsFactory()
   METHOD jinit_GameStatisticsFactory_0()
   METHOD add_1(l_string)
   METHOD toString_0()
ENDCLASS

CREATE CLASS GameStatisticsFactory_jstatics
   VAR f_SINGLETON
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION GameStatisticsFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GameStatisticsFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GameStatisticsFactory_jstatics
    ::f_SINGLETON := GameStatisticsFactory():jinit_GameStatisticsFactory_0()
   RETURN Self

METHOD initFields_GameStatisticsFactory() CLASS GameStatisticsFactory
   GameStatisticsFactory_jcls()
    ::f_stringBuffer := StringMaker():jinit_StringMaker_0()
   RETURN Self

METHOD jinit_GameStatisticsFactory_0() CLASS GameStatisticsFactory
   ::AndroidGameStatistics:jinit_AndroidGameStatistics_0()
   ::initFields_GameStatisticsFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS GameStatisticsFactory_jstatics
        RETURN GameStatisticsFactory_jcls():f_SINGLETON

    
METHOD add_1(l_string) CLASS GameStatisticsFactory
        IF ( Self:f_stringBuffer:length_0() > 12000 )
            Self:f_stringBuffer:delete_2( 0, Self:f_stringBuffer:length_0() )
            Self:f_stringBuffer:append_1( e"Old Stats Cleared" )
        ENDIF
        Self:f_stringBuffer:append_1( l_string )
    RETURN NIL

    
METHOD toString_0() CLASS GameStatisticsFactory
        RETURN StringMaker():jinit_StringMaker_0():append_1( ::AndroidGameStatistics:toString_0() ):append_1( Self:f_stringBuffer:toString_0() ):toString_0()



