// Generated Code Do Not Modify
// package org.allbinary.bundle.logic.preloader
#include "hbclass.ch"

CREATE CLASS AllBinaryPreloaderActivator INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   MESSAGE initFields_AllBinaryPreloaderActivator METHOD jm1()
   METHOD jifaces()
   METHOD jinit_AllBinaryPreloaderActivator_0()
   METHOD start_1(l_context)
   METHOD registerAsService_0()
   METHOD stop_1(l_context)
ENDCLASS

CREATE CLASS AllBinaryPreloaderActivator_jstatics
   VAR f_context
   VAR f_CRYPT_REGISTRY_NAME INIT e"bundle.abcs.logic.system.loader.CryptService"
   METHOD jclinit()
   METHOD getBundleContext_0()
ENDCLASS

FUNCTION AllBinaryPreloaderActivator_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AllBinaryPreloaderActivator_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AllBinaryPreloaderActivator_jstatics
   RETURN Self

METHOD jm1() CLASS AllBinaryPreloaderActivator
   AllBinaryPreloaderActivator_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

METHOD jifaces() CLASS AllBinaryPreloaderActivator
   RETURN " BundleActivator " + ::JObject:jifaces()

    
METHOD jinit_AllBinaryPreloaderActivator_0() CLASS AllBinaryPreloaderActivator
   ::JObject:jinit_JObject_0()
   ::initFields_AllBinaryPreloaderActivator()
   RETURN Self

    
METHOD getBundleContext_0() CLASS AllBinaryPreloaderActivator_jstatics
        RETURN AllBinaryPreloaderActivator_jcls():f_context

    
METHOD start_1(l_context) CLASS AllBinaryPreloaderActivator
   LOCAL jvcN69282, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, e"start" )
            AllBinaryPreloaderActivator_jcls():f_context := l_context
            ::registerAsService_0()
        RECOVER USING jvcN69282
            IF ValType( jvcN69282 ) != "C"
                jvcN69282 := JR_Caught( jvcN69282 )
                IF JR_InstanceOf( jvcN69282, "Exception" )
                l_e := jvcN69282
            Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"start", l_e )
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN69282 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD registerAsService_0() CLASS AllBinaryPreloaderActivator
   LOCAL l_properties, l_serviceRegistration, l_serviceReference
        l_properties := StdUtil_jcls():getInstance_0():createHashtable_0()
        l_serviceRegistration := AllBinaryPreloaderActivator_jcls():f_context:registerService_3( AllBinaryPreloaderActivator_jcls():f_CRYPT_REGISTRY_NAME, CryptServiceFactory():jinit_CryptServiceFactory_0(), l_properties )
        l_serviceReference := l_serviceRegistration:getReference_0()
        l_serviceReference := AllBinaryPreloaderActivator_jcls():f_context:getServiceReference_1( AllBinaryPreloaderActivator_jcls():f_CRYPT_REGISTRY_NAME )
        IF ( l_serviceReference == NIL )
            Break( JR_Throwable( Exception():jinit_Exception_1( e"No Such Service Reference" ) ) )
        ENDIF
    RETURN NIL

    
METHOD stop_1(l_context) CLASS AllBinaryPreloaderActivator
        Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, e"stop" )
    RETURN NIL



