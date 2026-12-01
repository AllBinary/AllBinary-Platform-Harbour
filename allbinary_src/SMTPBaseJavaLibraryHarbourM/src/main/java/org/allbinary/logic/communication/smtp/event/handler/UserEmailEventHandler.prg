// Generated Code Do Not Modify
// package org.allbinary.logic.communication.smtp.event.handler
#include "hbclass.ch"

CREATE CLASS UserEmailEventHandler INHERIT JObject
   VAR f_emailVector
   VAR f_emailInfo
   VAR f_userEmailEventNameData
   METHOD initFields_UserEmailEventHandler()
   METHOD jinit_UserEmailEventHandler_0()
   METHOD receiveEmailInfo_2(l_userEmailEventNameData, l_emailInfo)
   METHOD addListener_1_BasicArrayList(l_vector)
   MESSAGE addListener_1_UserEmailEventList_7bfb198a1f METHOD jm1(l_emailEventListenerInterface)
   METHOD removeListener_1(l_emailEventListenerInterface)
   METHOD fireEmailEvent_0()
   METHOD addListener_1(a1)
ENDCLASS

CREATE CLASS UserEmailEventHandler_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION UserEmailEventHandler_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := UserEmailEventHandler_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS UserEmailEventHandler_jstatics
   RETURN Self

METHOD initFields_UserEmailEventHandler() CLASS UserEmailEventHandler
   UserEmailEventHandler_jcls()
   RETURN Self

    
METHOD jinit_UserEmailEventHandler_0() CLASS UserEmailEventHandler
   ::JObject:jinit_JObject_0()
   ::initFields_UserEmailEventHandler()
        Self:f_emailVector := BasicArrayListD():jinit_BasicArrayListD_0()
   RETURN Self

    
METHOD receiveEmailInfo_2(l_userEmailEventNameData, l_emailInfo) CLASS UserEmailEventHandler
        Self:f_userEmailEventNameData := l_userEmailEventNameData
        Self:f_emailInfo := l_emailInfo
        ::fireEmailEvent_0()
    RETURN NIL

    
METHOD addListener_1_BasicArrayList(l_vector) CLASS UserEmailEventHandler
   LOCAL l_size, l_index, jvforN68331, l_userEmailEventListenerInterface
        l_size := l_vector:size_0()
        l_index := 0
        jvforN68331 := .T.
        DO WHILE IIF( jvforN68331, ( jvforN68331 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_userEmailEventListenerInterface := l_vector:get_1( l_index )
            ::addListener_1( l_userEmailEventListenerInterface )
        ENDDO
    RETURN NIL

    
METHOD jm1(l_emailEventListenerInterface) CLASS UserEmailEventHandler
        Self:f_emailVector:add_1( l_emailEventListenerInterface )
    RETURN NIL

    
METHOD removeListener_1(l_emailEventListenerInterface) CLASS UserEmailEventHandler
        Self:f_emailVector:remove_1( l_emailEventListenerInterface )
    RETURN NIL

    
METHOD fireEmailEvent_0() CLASS UserEmailEventHandler
   LOCAL l_emailEvent, l_size, l_index, jvforN68835, l_emailEventListenerInterface
        l_emailEvent := EmailEvent():jinit_EmailEvent_4( Self, Self:f_userEmailEventNameData, Self:f_emailInfo, 0 )
        l_size := Self:f_emailVector:size_0()
        l_index := 0
        jvforN68835 := .T.
        DO WHILE IIF( jvforN68835, ( jvforN68835 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_emailEventListenerInterface := Self:f_emailVector:get_1( l_index )
            l_emailEventListenerInterface:onEmailSendRequest_1( l_emailEvent )
        ENDDO
    RETURN NIL


METHOD addListener_1(a1) CLASS UserEmailEventHandler
    IF JR_IsA(a1, "BasicArrayList")
        RETURN ::addListener_1_BasicArrayList(a1)
    ENDIF
    IF JR_IsA(a1, "UserEmailEventListenerInterface")
        RETURN ::addListener_1_UserEmailEventList_7bfb198a1f(a1)
    ENDIF
    RETURN ::addListener_1_BasicArrayList(a1)


