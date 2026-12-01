// Generated Code Do Not Modify
// package org.allbinary.media.graphics.geography.map.racetrack
#include "hbclass.ch"

CREATE CLASS RaceTracksPathPrinter INHERIT JObject
   METHOD initFields_RaceTracksPathPrinter()
   METHOD jinit_RaceTracksPathPrinter_0()
   METHOD printPath_1(l_list)
   METHOD printPaths_1(l_list)
ENDCLASS

CREATE CLASS RaceTracksPathPrinter_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION RaceTracksPathPrinter_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := RaceTracksPathPrinter_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS RaceTracksPathPrinter_jstatics
   RETURN Self

METHOD initFields_RaceTracksPathPrinter() CLASS RaceTracksPathPrinter
   RaceTracksPathPrinter_jcls()
   RETURN Self

METHOD jinit_RaceTracksPathPrinter_0() CLASS RaceTracksPathPrinter
   ::JObject:jinit_JObject_0()
   ::initFields_RaceTracksPathPrinter()
   RETURN Self

    
METHOD printPath_1(l_list) CLASS RaceTracksPathPrinter
   LOCAL l_size, l_index, jvforN67057, l_anyType
        l_size := l_list:size_0()
        l_index := 0
        jvforN67057 := .T.
        DO WHILE IIF( jvforN67057, ( jvforN67057 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_anyType := l_list:get_1( l_index )
            PreLogUtil_jcls():put_3( StringMaker():jinit_StringMaker_0():append_1( e"pathList.add(cellPositionFactory.getInstance" ):append_1( l_anyType:toString_0() ):append_1( e");" ):toString_0(), Self, e"printPath" )
        ENDDO
    RETURN NIL

    
METHOD printPaths_1(l_list) CLASS RaceTracksPathPrinter
   LOCAL l_size, l_index, jvforN67388
        l_size := l_list:size_0()
        l_index := 0
        jvforN67388 := .T.
        DO WHILE IIF( jvforN67388, ( jvforN67388 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            System_jcls():f_out:println_1( StringMaker():jinit_StringMaker_0():append_1( e" Path " ):appendint_1( l_index ):append_1( CommonLabels_jcls():getInstance_0():f_COLON_SEP ):toString_0() )
            ::printPath_1( l_list:get_1( l_index ) )
        ENDDO
    RETURN NIL



