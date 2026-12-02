// Generated Code Do Not Modify
// package org.allbinary.emulator.swt
#include "hbclass.ch"

CREATE CLASS SWTRunnableProcessor INHERIT SWTProcessor
   METHOD initFields_SWTRunnableProcessor()
   METHOD jinit_SWTRunnableProcessor_0()
   METHOD process_1_EclipseDisplay(l_display)
   METHOD process_1_Display(a1)
   METHOD process_1(a1)
ENDCLASS

CREATE CLASS SWTRunnableProcessor_jstatics
   VAR f_instanceR
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION SWTRunnableProcessor_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SWTRunnableProcessor_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SWTRunnableProcessor_jstatics
    ::f_instanceR := SWTRunnableProcessor():jinit_SWTRunnableProcessor_0()
   RETURN Self

METHOD initFields_SWTRunnableProcessor() CLASS SWTRunnableProcessor
   SWTRunnableProcessor_jcls()
   RETURN Self

    
METHOD getInstance_0() CLASS SWTRunnableProcessor_jstatics
        RETURN SWTRunnableProcessor_jcls():f_instanceR

    
METHOD jinit_SWTRunnableProcessor_0() CLASS SWTRunnableProcessor
   ::SWTProcessor:jinit_SWTProcessor_0()
   ::initFields_SWTRunnableProcessor()
   RETURN Self

    
METHOD process_1_EclipseDisplay(l_display) CLASS SWTRunnableProcessor
        Self:f_runnable:run_0()
    RETURN NIL


METHOD process_1_Display(a1) CLASS SWTRunnableProcessor
    RETURN __objSendMsg( ::SWTProcessor, "process_1", a1 )

METHOD process_1(a1) CLASS SWTRunnableProcessor
    IF JR_IsA(a1, "EclipseDisplay")
        RETURN ::process_1_EclipseDisplay(a1)
    ENDIF
    IF JR_IsA(a1, "Display")
        RETURN ::process_1_Display(a1)
    ENDIF
    RETURN ::process_1_EclipseDisplay(a1)


