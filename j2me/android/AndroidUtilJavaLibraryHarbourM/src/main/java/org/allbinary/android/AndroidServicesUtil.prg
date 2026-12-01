// Generated Code Do Not Modify
// package org.allbinary.android
#include "hbclass.ch"

CREATE CLASS AndroidServicesUtil INHERIT JObject
   VAR f_logUtil
   VAR f_resourceUtil
   VAR f_SERVICE_LIMIT_MAX INIT 0
   VAR f_IS_SERVICE_RUNNING
   VAR f_SERVICE_NOT_FOUND_RUNNING
   METHOD initFields_AndroidServicesUtil()
   METHOD jinit_AndroidServicesUtil_0()
   METHOD isServiceRunning_1(l_name)
ENDCLASS

CREATE CLASS AndroidServicesUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION AndroidServicesUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AndroidServicesUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AndroidServicesUtil_jstatics
    ::f_instance := AndroidServicesUtil():jinit_AndroidServicesUtil_0()
   RETURN Self

METHOD initFields_AndroidServicesUtil() CLASS AndroidServicesUtil
   AndroidServicesUtil_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_resourceUtil := ResourceUtil_jcls():getInstance_0()
    ::f_SERVICE_LIMIT_MAX := 1000
    ::f_IS_SERVICE_RUNNING := e"isServiceRunning"
    ::f_SERVICE_NOT_FOUND_RUNNING := e"Service not found Running: "
   RETURN Self

METHOD jinit_AndroidServicesUtil_0() CLASS AndroidServicesUtil
   ::JObject:jinit_JObject_0()
   ::initFields_AndroidServicesUtil()
   RETURN Self

    
METHOD getInstance_0() CLASS AndroidServicesUtil_jstatics
        RETURN AndroidServicesUtil_jcls():f_instance

    
METHOD isServiceRunning_1(l_name) CLASS AndroidServicesUtil
   LOCAL l_activityManager, l_runningServicesList, l_runningServiceInfo, l_serviceComponent, l_serviceName, l_size, l_index, jvforN77348
        l_activityManager := Self:f_resourceUtil:getContext_0():getSystemService_1( Context_jcls():f_ACTIVITY_SERVICE )
        l_runningServicesList := l_activityManager:getRunningServices_1( Self:f_SERVICE_LIMIT_MAX )
        l_runningServiceInfo := NIL
        l_serviceComponent := NIL
        l_serviceName := NIL
        l_size := l_runningServicesList:size_0()
        l_index := 0
        jvforN77348 := .T.
        DO WHILE IIF( jvforN77348, ( jvforN77348 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_runningServiceInfo := l_runningServicesList:get_1( l_index )
            l_serviceComponent := l_runningServiceInfo:f_service
            l_serviceName := l_serviceComponent:toString_0()
            IF ( l_serviceName:indexOf_1( l_name ) >= 0 )
                RETURN .T.
            ENDIF
        ENDDO
        Self:f_logUtil:putF_3( ( Self:f_SERVICE_NOT_FOUND_RUNNING + l_name ), Self, Self:f_IS_SERVICE_RUNNING )
        RETURN .F.



