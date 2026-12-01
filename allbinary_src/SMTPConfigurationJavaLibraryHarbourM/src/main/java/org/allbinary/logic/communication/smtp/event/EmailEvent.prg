// Generated Code Do Not Modify
// package org.allbinary.logic.communication.smtp.event
#include "hbclass.ch"

CREATE CLASS EmailEvent INHERIT EventObject
   VAR f_emailInfo
   VAR f_userEmailEventNameData
   VAR f_attempts INIT 0
   METHOD initFields_EmailEvent()
   METHOD jinit_EmailEvent_4(l_emailEventHandler, l_userEmailEventNameData, l_emailInfo, l_attempts)
   METHOD getEmailInfo_0()
   METHOD getAttempts_0()
   METHOD setAttempts_1(l_attempts)
   METHOD toString_0()
ENDCLASS

CREATE CLASS EmailEvent_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION EmailEvent_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := EmailEvent_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS EmailEvent_jstatics
   RETURN Self

METHOD initFields_EmailEvent() CLASS EmailEvent
   EmailEvent_jcls()
   RETURN Self

    
METHOD jinit_EmailEvent_4(l_emailEventHandler, l_userEmailEventNameData, l_emailInfo, l_attempts) CLASS EmailEvent
        ::EventObject:jinit_EventObject_1( l_emailEventHandler )
        ::initFields_EmailEvent()
        Self:f_userEmailEventNameData := l_userEmailEventNameData
        Self:f_emailInfo := l_emailInfo
   RETURN Self

    
METHOD getEmailInfo_0() CLASS EmailEvent
        RETURN Self:f_emailInfo

    
METHOD getAttempts_0() CLASS EmailEvent
        RETURN Self:f_attempts

    
METHOD setAttempts_1(l_attempts) CLASS EmailEvent
        Self:f_attempts := l_attempts
    RETURN NIL

    
METHOD toString_0() CLASS EmailEvent
   LOCAL l_stringBuffer
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_stringBuffer:append_1( e"EmailEvent Log: \n" )
        l_stringBuffer:append_1( e"Event Name: " )
        l_stringBuffer:append_1( Self:f_userEmailEventNameData:toString_0() )
        l_stringBuffer:append_1( ::getEmailInfo_0():toString_0() )
        l_stringBuffer:append_1( e"\nNumber of Attempts: " )
        l_stringBuffer:appendint_1( ::getAttempts_0() )
        RETURN l_stringBuffer:toString_0()



