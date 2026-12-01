// Generated Code Do Not Modify
// package org.allbinary.osgi.service
#include "hbclass.ch"

CREATE CLASS OSGIServiceUtil INHERIT JObject
   VAR f_logUtil
   METHOD initFields_OSGIServiceUtil()
   METHOD jinit_OSGIServiceUtil_0()
   METHOD getServicesObjectVector_2(l_bundleContext, l_serviceReferences)
ENDCLASS

CREATE CLASS OSGIServiceUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION OSGIServiceUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := OSGIServiceUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS OSGIServiceUtil_jstatics
    ::f_instance := OSGIServiceUtil():jinit_OSGIServiceUtil_0()
   RETURN Self

METHOD initFields_OSGIServiceUtil() CLASS OSGIServiceUtil
   OSGIServiceUtil_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD getInstance_0() CLASS OSGIServiceUtil_jstatics
        RETURN OSGIServiceUtil_jcls():f_instance

    
METHOD jinit_OSGIServiceUtil_0() CLASS OSGIServiceUtil
   ::JObject:jinit_JObject_0()
   ::initFields_OSGIServiceUtil()
   RETURN Self

    
METHOD getServicesObjectVector_2(l_bundleContext, l_serviceReferences) CLASS OSGIServiceUtil
   LOCAL l_vector, l_size, l_index, jvforN68822, l_serviceReference, l_osgiServiceInterface
        l_vector := BasicArrayListD():jinit_BasicArrayListD_0()
        IF ( l_serviceReferences != NIL )
            l_size := Len( l_serviceReferences )
            Self:f_logUtil:putF_3( ( e"Service References: " + JR_Str( l_size ) ), Self, e"getServicesObjectVector" )
            l_index := 0
            jvforN68822 := .T.
            DO WHILE IIF( jvforN68822, ( jvforN68822 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
                l_serviceReference := l_serviceReferences[ l_index + 1 ]
                IF ( l_serviceReference != NIL )
                    l_osgiServiceInterface := l_bundleContext:getService_1( l_serviceReference )
                    IF ( l_osgiServiceInterface == NIL )
                        Break( JR_Throwable( Exception():jinit_Exception_1( e"No Service For Reference" ) ) )
                    ENDIF
                    l_vector:add_1( l_osgiServiceInterface )
                ENDIF
            ENDDO
        ENDIF
        RETURN l_vector



