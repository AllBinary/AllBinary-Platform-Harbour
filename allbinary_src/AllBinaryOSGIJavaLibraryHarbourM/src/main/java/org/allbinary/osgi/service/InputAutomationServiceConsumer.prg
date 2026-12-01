// Generated Code Do Not Modify
// package org.allbinary.osgi.service
#include "hbclass.ch"

CREATE CLASS InputAutomationServiceConsumer INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_osgiServiceUtil
   VAR f_registryName
   VAR f_bundleContext
   VAR f_osgiServiceVisitorInterface
   MESSAGE initFields_InputAutomationServiceConsumer METHOD jm1()
   MESSAGE jinit_InputAutomationServiceConsumer_3 METHOD jm2(l_registryName, l_bundleContext, l_osgiServiceVisitorInterface)
   METHOD process_0()
   METHOD getServiceReferences_0()
   METHOD getBundleContext_0()
   METHOD setBundleContext_1(l_aBundleContext)
   METHOD getRegistryName_0()
   METHOD setRegistryName_1(l_registryName)
   METHOD getOsgiServiceVisitorInterface_0()
   METHOD setOsgiServiceVisitorInterface_1(l_osgiServiceVisitorInterface)
ENDCLASS

CREATE CLASS InputAutomationServiceConsumer_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION InputAutomationServiceConsumer_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InputAutomationServiceConsumer_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InputAutomationServiceConsumer_jstatics
   RETURN Self

METHOD jm1() CLASS InputAutomationServiceConsumer
   InputAutomationServiceConsumer_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
    ::f_osgiServiceUtil := OSGIServiceUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jm2(l_registryName, l_bundleContext, l_osgiServiceVisitorInterface) CLASS InputAutomationServiceConsumer
   ::JObject:jinit_JObject_0()
   ::initFields_InputAutomationServiceConsumer()
        ::setRegistryName_1( l_registryName )
        ::setBundleContext_1( l_bundleContext )
        ::setOsgiServiceVisitorInterface_1( l_osgiServiceVisitorInterface )
   RETURN Self

    
METHOD process_0() CLASS InputAutomationServiceConsumer
   LOCAL l_vector, l_size, l_osgiServiceInterface, l_index, jvforN68749
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStrings:f_PROCESS )
        l_vector := Self:f_osgiServiceUtil:getServicesObjectVector_2( ::getBundleContext_0(), ::getServiceReferences_0() )
        Self:f_logUtil:putF_3( ( ( e"Processing " + JR_Str( l_vector:size_0() ) ) + e" Services" ), Self, Self:f_commonStrings:f_PROCESS )
        l_size := l_vector:size_0()
        l_osgiServiceInterface := NIL
        l_index := 0
        jvforN68749 := .T.
        DO WHILE IIF( jvforN68749, ( jvforN68749 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_osgiServiceInterface := l_vector:get_1( l_index )
            IF ( ! ::getOsgiServiceVisitorInterface_0():visit_1( l_osgiServiceInterface ) )
                Break( JR_Throwable( Exception():jinit_Exception_1( ( e"Unable to process service: " + JR_Str( l_osgiServiceInterface ) ) ) ) )
            ENDIF
        ENDDO
    RETURN NIL

    
METHOD getServiceReferences_0() CLASS InputAutomationServiceConsumer
        RETURN ::getBundleContext_0():getServiceReferences_2( ::getRegistryName_0(), NIL )

    
METHOD getBundleContext_0() CLASS InputAutomationServiceConsumer
        RETURN Self:f_bundleContext

    
METHOD setBundleContext_1(l_aBundleContext) CLASS InputAutomationServiceConsumer
        Self:f_bundleContext := l_aBundleContext
    RETURN NIL

    
METHOD getRegistryName_0() CLASS InputAutomationServiceConsumer
        RETURN Self:f_registryName

    
METHOD setRegistryName_1(l_registryName) CLASS InputAutomationServiceConsumer
        Self:f_registryName := l_registryName
    RETURN NIL

    
METHOD getOsgiServiceVisitorInterface_0() CLASS InputAutomationServiceConsumer
        RETURN Self:f_osgiServiceVisitorInterface

    
METHOD setOsgiServiceVisitorInterface_1(l_osgiServiceVisitorInterface) CLASS InputAutomationServiceConsumer
        Self:f_osgiServiceVisitorInterface := l_osgiServiceVisitorInterface
    RETURN NIL



