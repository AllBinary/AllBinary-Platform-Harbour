// Generated Code Do Not Modify
// package org.allbinary.logic.communication.smtp.event.handler.factory
#include "hbclass.ch"

CREATE CLASS UserEmailEventHandlerSingletons INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_userEmailEventHandlerHashMap
   MESSAGE initFields_UserEmailEventHandlerSingletons METHOD jm1()
   MESSAGE jinit_UserEmailEventHandlerSingletons_0 METHOD jm2()
   METHOD getInstance_3(l_abeClientInformation, l_userEmailEventNameData, l_userInterface)
ENDCLASS

CREATE CLASS UserEmailEventHandlerSingletons_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION UserEmailEventHandlerSingletons_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := UserEmailEventHandlerSingletons_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS UserEmailEventHandlerSingletons_jstatics
    ::f_instance := UserEmailEventHandlerSingletons():jinit_UserEmailEventHandlerSingletons_0()
   RETURN Self

METHOD jm1() CLASS UserEmailEventHandlerSingletons
   UserEmailEventHandlerSingletons_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_userEmailEventHandlerHashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
   RETURN Self

    
METHOD getInstance_0() CLASS UserEmailEventHandlerSingletons_jstatics
        RETURN UserEmailEventHandlerSingletons_jcls():f_instance

    
METHOD jm2() CLASS UserEmailEventHandlerSingletons
   ::JObject:jinit_JObject_0()
   ::initFields_UserEmailEventHandlerSingletons()
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_EMAILLOGGING )
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStrings:f_CONSTRUCTOR )
        ENDIF
   RETURN Self

    
METHOD getInstance_3(l_abeClientInformation, l_userEmailEventNameData, l_userInterface) CLASS UserEmailEventHandlerSingletons
   LOCAL l_userEmailEventHandler, l_newUserEmailEventHandler, l_vector
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_EMAILLOGGING )
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStrings:f_GET_INSTANCE )
        ENDIF
        l_userEmailEventHandler := Self:f_userEmailEventHandlerHashMap:get_1( l_userEmailEventNameData )
        IF ( l_userEmailEventHandler == NIL )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_EMAILLOGGING )
                Self:f_logUtil:putF_3( e"Creating New Named UserEmailEventHandler", Self, Self:f_commonStrings:f_GET_INSTANCE )
            ENDIF
            l_newUserEmailEventHandler := UserEmailEventHandler():jinit_UserEmailEventHandler_0()
            l_vector := EmailEventHandlerUtil_jcls():getUserEmailEventListenerVector_3( l_abeClientInformation, l_userEmailEventNameData, l_userInterface )
            l_newUserEmailEventHandler:addListener_1( l_vector )
            l_newUserEmailEventHandler:addListener_1( LogUserEmailEventListenerModule():jinit_LogUserEmailEventListenerModule_0() )
            Self:f_userEmailEventHandlerHashMap:put_2( l_userEmailEventNameData, l_newUserEmailEventHandler )
            RETURN l_newUserEmailEventHandler
        ELSE
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_EMAILLOGGING )
                Self:f_logUtil:putF_3( e"Returning existing UserEmailEventHandler", Self, Self:f_commonStrings:f_GET_INSTANCE )
            ENDIF
            RETURN l_userEmailEventHandler
        ENDIF
    RETURN NIL



