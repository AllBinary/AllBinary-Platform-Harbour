// Generated Code Do Not Modify
// package org.allbinary.logic.communication.smtp.event.handler.factory
#include "hbclass.ch"

CREATE CLASS AdminUserEmailEventHandlerSingletons INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_userEmailEventHandlerHashMap
   MESSAGE initFields_AdminUserEmailEventHa_482889200b METHOD jm1()
   MESSAGE jinit_AdminUserEmailEventHandlerSingletons_0 METHOD jm2()
   METHOD getInstance_2(l_abeClientInformation, l_userEmailEventNameData)
ENDCLASS

CREATE CLASS AdminUserEmailEventHandlerSingletons_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION AdminUserEmailEventHandlerSingletons_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AdminUserEmailEventHandlerSingletons_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AdminUserEmailEventHandlerSingletons_jstatics
    ::f_instance := AdminUserEmailEventHandlerSingletons():jinit_AdminUserEmailEventHandlerSingletons_0()
   RETURN Self

METHOD jm1() CLASS AdminUserEmailEventHandlerSingletons
   AdminUserEmailEventHandlerSingletons_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_userEmailEventHandlerHashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
   RETURN Self

    
METHOD getInstance_0() CLASS AdminUserEmailEventHandlerSingletons_jstatics
        RETURN AdminUserEmailEventHandlerSingletons_jcls():f_instance

    
METHOD jm2() CLASS AdminUserEmailEventHandlerSingletons
   ::JObject:jinit_JObject_0()
   ::initFields_AdminUserEmailEventHa_482889200b()
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_EMAILLOGGING )
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStrings:f_CONSTRUCTOR )
        ENDIF
   RETURN Self

    
METHOD getInstance_2(l_abeClientInformation, l_userEmailEventNameData) CLASS AdminUserEmailEventHandlerSingletons
   LOCAL l_userEmailEventHandler, l_userVector, l_newUserEmailEventHandler
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_EMAILLOGGING )
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStrings:f_GET_INSTANCE )
        ENDIF
        l_userEmailEventHandler := Self:f_userEmailEventHandlerHashMap:get_1( l_userEmailEventNameData )
        IF ( l_userEmailEventHandler == NIL )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_EMAILLOGGING )
                Self:f_logUtil:putF_3( e"Creating New Named UserEmailEventHandler", Self, Self:f_commonStrings:f_GET_INSTANCE )
            ENDIF
            l_userVector := UserEntityFactory_jcls():getInstance_0():getAdministrators_0()
            l_newUserEmailEventHandler := EmailEventHandlerUtil_jcls():getInstance_0():getEventHandler_3( l_abeClientInformation, l_userEmailEventNameData, l_userVector )
            Self:f_userEmailEventHandlerHashMap:put_2( l_userEmailEventNameData, l_newUserEmailEventHandler )
            RETURN l_newUserEmailEventHandler
        ELSE
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_EMAILLOGGING )
                Self:f_logUtil:putF_3( e"Returning existing UserEmailEventHandler", Self, Self:f_commonStrings:f_GET_INSTANCE )
            ENDIF
            RETURN l_userEmailEventHandler
        ENDIF
    RETURN NIL



