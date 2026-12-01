// Generated Code Do Not Modify
// package org.allbinary.game.layer.capital.event
#include "hbclass.ch"

CREATE CLASS CapitalEventHandlerFactory INHERIT JObject
   MESSAGE initFields_CapitalEventHandlerFactory METHOD jm1()
   METHOD jinit_CapitalEventHandlerFactory_0()
ENDCLASS

CREATE CLASS CapitalEventHandlerFactory_jstatics
   VAR f_capitalEventHandlerArray
   METHOD jclinit()
   METHOD getInstance_1(l_groupInterface)
   METHOD removeAll_0()
ENDCLASS

FUNCTION CapitalEventHandlerFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := CapitalEventHandlerFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS CapitalEventHandlerFactory_jstatics
   LOCAL l_index, jvforN67648
    ::f_capitalEventHandlerArray := JR_NewArray( 10, NIL )
        l_index := JR_I32( Len( CapitalEventHandlerFactory_jcls():f_capitalEventHandlerArray ) - 1 )
        jvforN67648 := .T.
        DO WHILE IIF( jvforN67648, ( jvforN67648 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
            CapitalEventHandlerFactory_jcls():f_capitalEventHandlerArray[ l_index + 1 ] := CapitalEventHandler():jinit_CapitalEventHandler_0()
        ENDDO
   RETURN Self

METHOD jm1() CLASS CapitalEventHandlerFactory
   CapitalEventHandlerFactory_jcls()
   RETURN Self

METHOD jinit_CapitalEventHandlerFactory_0() CLASS CapitalEventHandlerFactory
   ::JObject:jinit_JObject_0()
   ::initFields_CapitalEventHandlerFactory()
   RETURN Self

    
    
METHOD getInstance_1(l_groupInterface) CLASS CapitalEventHandlerFactory_jstatics
   LOCAL l_groupId
        l_groupId := l_groupInterface:getGroupId_0()
        RETURN CapitalEventHandlerFactory_jcls():f_capitalEventHandlerArray[ l_groupId + 1 ]

    
METHOD removeAll_0() CLASS CapitalEventHandlerFactory_jstatics
   LOCAL l_index, jvforN67949
        l_index := JR_I32( Len( CapitalEventHandlerFactory_jcls():f_capitalEventHandlerArray ) - 1 )
        jvforN67949 := .T.
        DO WHILE IIF( jvforN67949, ( jvforN67949 := .F., .T. ), ( l_index--, .T. ) ) .AND. ( ( l_index >= 0 ) )
            CapitalEventHandlerFactory_jcls():f_capitalEventHandlerArray[ l_index + 1 ]:removeAllListeners_0()
        ENDDO
    RETURN NIL



