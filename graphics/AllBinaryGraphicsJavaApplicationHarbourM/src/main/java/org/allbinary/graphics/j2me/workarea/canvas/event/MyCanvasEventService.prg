// Generated Code Do Not Modify
// package org.allbinary.graphics.j2me.workarea.canvas.event
#include "hbclass.ch"

CREATE CLASS MyCanvasEventService INHERIT JObject
   METHOD initFields_MyCanvasEventService()
   METHOD jinit_MyCanvasEventService_0()
ENDCLASS

CREATE CLASS MyCanvasEventService_jstatics
   VAR f_listenerList
   VAR f_DELETE INIT e"delete"
   VAR f_DUPLICATE INIT e"duplicate"
   VAR f_SELECT INIT e"select"
   VAR f_ROTATE INIT e"rotate"
   VAR f_EXPLODE INIT e"explode"
   VAR f_AUTOEXPLODE INIT e"autoExplode"
   VAR f_CENTER INIT e"center"
   METHOD jclinit()
   METHOD addListener_1(l_listener)
   METHOD removeListener_1(l_listener)
   METHOD fire_1(l_evt)
ENDCLASS

FUNCTION MyCanvasEventService_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MyCanvasEventService_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MyCanvasEventService_jstatics
    ::f_listenerList := EventListenerList():jinit_EventListenerList_0()
   RETURN Self

METHOD initFields_MyCanvasEventService() CLASS MyCanvasEventService
   MyCanvasEventService_jcls()
   RETURN Self

    
METHOD jinit_MyCanvasEventService_0() CLASS MyCanvasEventService
   ::JObject:jinit_JObject_0()
   ::initFields_MyCanvasEventService()
   RETURN Self

    
METHOD addListener_1(l_listener) CLASS MyCanvasEventService_jstatics
        MyCanvasEventService_jcls():f_listenerList:add_2( ( JR_GetClass( l_listener ) ), l_listener )
    RETURN NIL

    
METHOD removeListener_1(l_listener) CLASS MyCanvasEventService_jstatics
        MyCanvasEventService_jcls():f_listenerList:remove_2( ( JR_GetClass( l_listener ) ), l_listener )
    RETURN NIL

    
METHOD fire_1(l_evt) CLASS MyCanvasEventService_jstatics
   LOCAL l_listeners, l_i, jvforN67269
        l_listeners := MyCanvasEventService_jcls():f_listenerList:getListenerList_0()
        l_i := 0
        jvforN67269 := .T.
        DO WHILE IIF( jvforN67269, ( jvforN67269 := .F., .T. ), ( l_i := JR_I32( l_i + 2 ), .T. ) ) .AND. ( ( l_i < Len( l_listeners ) ) )
            IF ( JR_Eq( l_listeners[ l_i + 1 ], JR_GetClass( l_listeners[ JR_I32( l_i + 1 ) + 1 ] ) ) )
                IF ( l_evt:getCommand_0():compareTo_1( MyCanvasEventService_jcls():f_DELETE ) == 0 )
                    (l_listeners[ JR_I32( l_i + 1 ) + 1 ]):delete_1( l_evt )
                ELSEIF ( l_evt:getCommand_0():compareTo_1( MyCanvasEventService_jcls():f_DUPLICATE ) == 0 )
                    (l_listeners[ JR_I32( l_i + 1 ) + 1 ]):duplicate_1( l_evt )
                ELSEIF ( l_evt:getCommand_0():compareTo_1( MyCanvasEventService_jcls():f_SELECT ) == 0 )
                    (l_listeners[ JR_I32( l_i + 1 ) + 1 ]):select_1( l_evt )
                ELSEIF ( l_evt:getCommand_0():compareTo_1( MyCanvasEventService_jcls():f_ROTATE ) == 0 )
                    (l_listeners[ JR_I32( l_i + 1 ) + 1 ]):rotate_1( l_evt )
                ELSEIF ( l_evt:getCommand_0():compareTo_1( MyCanvasEventService_jcls():f_EXPLODE ) == 0 )
                    (l_listeners[ JR_I32( l_i + 1 ) + 1 ]):explode_1( l_evt )
                ELSEIF ( l_evt:getCommand_0():compareTo_1( MyCanvasEventService_jcls():f_AUTOEXPLODE ) == 0 )
                    (l_listeners[ JR_I32( l_i + 1 ) + 1 ]):autoExplode_1( l_evt )
                ELSEIF ( l_evt:getCommand_0():compareTo_1( MyCanvasEventService_jcls():f_CENTER ) == 0 )
                    (l_listeners[ JR_I32( l_i + 1 ) + 1 ]):center_1( l_evt )
                ENDIF
            ENDIF
        ENDDO
    RETURN NIL



