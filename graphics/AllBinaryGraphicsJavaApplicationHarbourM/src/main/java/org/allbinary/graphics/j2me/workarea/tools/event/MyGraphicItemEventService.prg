// Generated Code Do Not Modify
// package org.allbinary.graphics.j2me.workarea.tools.event
#include "hbclass.ch"

CREATE CLASS MyGraphicItemEventService INHERIT JObject
   METHOD initFields_MyGraphicItemEventService()
   METHOD jinit_MyGraphicItemEventService_0()
ENDCLASS

CREATE CLASS MyGraphicItemEventService_jstatics
   VAR f_listenerList
   VAR f_DELETE INIT e"delete"
   VAR f_DESELECT INIT e"deselect"
   VAR f_SELECT INIT e"select"
   VAR f_DUPLICATE INIT e"duplicate"
   VAR f_ROTATE INIT e"rotate"
   METHOD jclinit()
   METHOD addListener_1(l_listener)
   METHOD removeListener_1(l_listener)
   METHOD fire_1(l_evt)
ENDCLASS

FUNCTION MyGraphicItemEventService_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MyGraphicItemEventService_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MyGraphicItemEventService_jstatics
    ::f_listenerList := EventListenerList():jinit_EventListenerList_0()
   RETURN Self

METHOD initFields_MyGraphicItemEventService() CLASS MyGraphicItemEventService
   MyGraphicItemEventService_jcls()
   RETURN Self

    
METHOD jinit_MyGraphicItemEventService_0() CLASS MyGraphicItemEventService
   ::JObject:jinit_JObject_0()
   ::initFields_MyGraphicItemEventService()
   RETURN Self

    
METHOD addListener_1(l_listener) CLASS MyGraphicItemEventService_jstatics
        MyGraphicItemEventService_jcls():f_listenerList:add_2( ( JR_GetClass( l_listener ) ), l_listener )
    RETURN NIL

    
METHOD removeListener_1(l_listener) CLASS MyGraphicItemEventService_jstatics
        MyGraphicItemEventService_jcls():f_listenerList:remove_2( ( JR_GetClass( l_listener ) ), l_listener )
    RETURN NIL

    
METHOD fire_1(l_evt) CLASS MyGraphicItemEventService_jstatics
   LOCAL l_listeners, l_i, jvforN67179
        l_listeners := MyGraphicItemEventService_jcls():f_listenerList:getListenerList_0()
        l_i := 0
        jvforN67179 := .T.
        DO WHILE IIF( jvforN67179, ( jvforN67179 := .F., .T. ), ( l_i := JR_I32( l_i + 2 ), .T. ) ) .AND. ( ( l_i < Len( l_listeners ) ) )
            IF ( JR_Eq( l_listeners[ l_i + 1 ], JR_GetClass( l_listeners[ JR_I32( l_i + 1 ) + 1 ] ) ) )
                IF ( l_evt:getCommand_0():compareTo_1( MyGraphicItemEventService_jcls():f_SELECT ) == 0 )
                    (l_listeners[ JR_I32( l_i + 1 ) + 1 ]):highlight_1( l_evt )
                ELSEIF ( l_evt:getCommand_0():compareTo_1( MyGraphicItemEventService_jcls():f_DESELECT ) == 0 )
                    (l_listeners[ JR_I32( l_i + 1 ) + 1 ]):deselect_1( l_evt )
                ELSEIF ( l_evt:getCommand_0():compareTo_1( MyGraphicItemEventService_jcls():f_DELETE ) == 0 )
                    (l_listeners[ JR_I32( l_i + 1 ) + 1 ]):delete_1( l_evt )
                ELSEIF ( l_evt:getCommand_0():compareTo_1( MyGraphicItemEventService_jcls():f_DUPLICATE ) == 0 )
                    (l_listeners[ JR_I32( l_i + 1 ) + 1 ]):duplicate_1( l_evt )
                ELSEIF ( l_evt:getCommand_0():compareTo_1( MyGraphicItemEventService_jcls():f_ROTATE ) == 0 )
                    (l_listeners[ JR_I32( l_i + 1 ) + 1 ]):rotate_1( l_evt )
                ENDIF
            ENDIF
        ENDDO
    RETURN NIL



