// Generated Code Do Not Modify
// package org.allbinary.logic.communication.smtp.queue
#include "hbclass.ch"

CREATE CLASS BasicEmailQueue INHERIT BasicQueue
   VAR f_logUtil
   METHOD initFields_BasicEmailQueue()
   METHOD jifaces()
   METHOD jinit_BasicEmailQueue_0()
   METHOD offer_1_EmailInterface(l_emailInterface)
   METHOD remove_1_EmailInterface(l_emailInterface)
   METHOD remove_0()
   METHOD post_1(l_emailInterface)
   METHOD processAllUnsent_0()
   METHOD send_1(l_emailInterface)
   METHOD offer_1_Any(a1)
   METHOD offer_1(a1)
   METHOD remove_1_Any(a1)
   METHOD remove_1(a1)
ENDCLASS

CREATE CLASS BasicEmailQueue_jstatics
   VAR f_instance
   VAR f_basicEmailQueue
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION BasicEmailQueue_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := BasicEmailQueue_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS BasicEmailQueue_jstatics
    ::f_instance := BasicEmailQueue():jinit_BasicEmailQueue_0()
   RETURN Self

METHOD initFields_BasicEmailQueue() CLASS BasicEmailQueue
   BasicEmailQueue_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS BasicEmailQueue
   RETURN " EmailQueueInterface " + ::BasicQueue:jifaces()

    
METHOD jinit_BasicEmailQueue_0() CLASS BasicEmailQueue
   ::BasicQueue:jinit_BasicQueue_0()
   ::initFields_BasicEmailQueue()
   RETURN Self

    
METHOD getInstance_0() CLASS BasicEmailQueue_jstatics
        IF ( BasicEmailQueue_jcls():f_basicEmailQueue == NIL )
            BasicEmailQueue_jcls():f_basicEmailQueue := BasicEmailQueue():jinit_BasicEmailQueue_0()
        ENDIF
        RETURN BasicEmailQueue_jcls():f_basicEmailQueue

    
METHOD offer_1_EmailInterface(l_emailInterface) CLASS BasicEmailQueue
        ::offer_1( l_emailInterface )
        ::post_1( l_emailInterface )
        RETURN .T.

    
METHOD remove_1_EmailInterface(l_emailInterface) CLASS BasicEmailQueue
        ::remove_1( l_emailInterface )
    RETURN NIL

    
METHOD remove_0() CLASS BasicEmailQueue
        RETURN NIL

    
METHOD post_1(l_emailInterface) CLASS BasicEmailQueue
        IF ::send_1( l_emailInterface )
            ::remove_1( l_emailInterface )
            ::processAllUnsent_0()
        ENDIF
    RETURN NIL

    
METHOD processAllUnsent_0() CLASS BasicEmailQueue
   LOCAL l_size, l_index, jvforN69115, l_emailInterface
        l_size := ::f_queueVector:size_0()
        l_index := 0
        jvforN69115 := .T.
        DO WHILE IIF( jvforN69115, ( jvforN69115 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_emailInterface := ::f_queueVector:get_1( l_index )
            IF ::send_1( l_emailInterface )
                ::remove_1( l_emailInterface )
                ::processAllUnsent_0()
            ENDIF
        ENDDO
    RETURN NIL

    
METHOD send_1(l_emailInterface) CLASS BasicEmailQueue
   LOCAL jvrv, jvx := "", jvcN69374, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_EMAILLOGGING )
                Self:f_logUtil:putF_3( ( e"Sending: " + l_emailInterface:log_0() ), Self, e"send" )
            ENDIF
            Transport_jcls():send_1( l_emailInterface:getMimeMessage_0() )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_EMAILLOGGING )
                Self:f_logUtil:putF_3( ( e"Email Send Debug: " + l_emailInterface:getDebugInfo_0() ), Self, e"send" )
            ENDIF
            jvrv := .T.
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN69374
            IF ValType( jvcN69374 ) != "C"
                jvcN69374 := JR_Caught( jvcN69374 )
                IF JR_InstanceOf( jvcN69374, "Exception" )
                l_e := jvcN69374
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_EMAILLOGGING )
                Self:f_logUtil:put_4( ( e"Failed Email Send Debug: " + l_emailInterface:getDebugInfo_0() ), Self, e"send", l_e )
            ENDIF
            RETURN .F.
                ELSE
                    Break( jvcN69374 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL


METHOD offer_1_Any(a1) CLASS BasicEmailQueue
    RETURN __objSendMsg( ::BasicQueue, "offer_1", a1 )

METHOD offer_1(a1) CLASS BasicEmailQueue
    IF JR_IsA(a1, "EmailInterface")
        RETURN ::offer_1_EmailInterface(a1)
    ENDIF
    RETURN ::offer_1_Any(a1)

METHOD remove_1_Any(a1) CLASS BasicEmailQueue
    RETURN __objSendMsg( ::BasicQueue, "remove_1", a1 )

METHOD remove_1(a1) CLASS BasicEmailQueue
    IF JR_IsA(a1, "EmailInterface")
        RETURN ::remove_1_EmailInterface(a1)
    ENDIF
    RETURN ::remove_1_Any(a1)


