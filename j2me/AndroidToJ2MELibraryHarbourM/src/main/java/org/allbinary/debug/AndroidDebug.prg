// Generated Code Do Not Modify
// package org.allbinary.debug
#include "hbclass.ch"

CREATE CLASS AndroidDebug INHERIT JObject
   VAR f_startTime INIT 0
   VAR f_running INIT .F.
   VAR f_bufferSize INIT 0
   METHOD initFields_AndroidDebug()
   METHOD jifaces()
   METHOD jinit_AndroidDebug_0()
   METHOD start_0()
   METHOD stop_0()
   METHOD getMaxTime_0()
   METHOD setStartTime_1(l_startTime)
   METHOD getStartTime_0()
   METHOD setRunning_1(l_running)
   METHOD isRunning_0()
ENDCLASS

CREATE CLASS AndroidDebug_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AndroidDebug_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AndroidDebug_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AndroidDebug_jstatics
   RETURN Self

METHOD initFields_AndroidDebug() CLASS AndroidDebug
   AndroidDebug_jcls()
    ::f_startTime := Long_jcls():f_MAX_VALUE
    ::f_running := .F.
    ::f_bufferSize := JR_I32( JR_I32( 32 * 1024 ) * 1024 )
   RETURN Self

METHOD jifaces() CLASS AndroidDebug
   RETURN " DebugInterface " + ::JObject:jifaces()

METHOD jinit_AndroidDebug_0() CLASS AndroidDebug
   ::JObject:jinit_JObject_0()
   ::initFields_AndroidDebug()
   RETURN Self

    
METHOD start_0() CLASS AndroidDebug
        ::setStartTime_1( System_jcls():currentTimeMillis_0() )
        Debug_jcls():startMethodTracing_2( e"trace", Self:f_bufferSize )
        ::setRunning_1( .T. )
    RETURN NIL

    
METHOD stop_0() CLASS AndroidDebug
        Self:f_startTime := Long_jcls():f_MAX_VALUE
        Debug_jcls():stopMethodTracing_0()
        ::setRunning_1( .F. )
    RETURN NIL

    
METHOD getMaxTime_0() CLASS AndroidDebug
        RETURN 120000

    
METHOD setStartTime_1(l_startTime) CLASS AndroidDebug
        Self:f_startTime := l_startTime
    RETURN NIL

    
METHOD getStartTime_0() CLASS AndroidDebug
        RETURN Self:f_startTime

    
METHOD setRunning_1(l_running) CLASS AndroidDebug
        Self:f_running := l_running
    RETURN NIL

    
METHOD isRunning_0() CLASS AndroidDebug
        RETURN Self:f_running



