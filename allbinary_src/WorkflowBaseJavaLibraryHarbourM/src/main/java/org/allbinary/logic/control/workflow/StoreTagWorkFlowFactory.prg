// Generated Code Do Not Modify
// package org.allbinary.logic.control.workflow
#include "hbclass.ch"

CREATE CLASS StoreTagWorkFlowFactory INHERIT JObject
   VAR f_logUtil
   METHOD initFields_StoreTagWorkFlowFactory()
   METHOD jinit_StoreTagWorkFlowFactory_0()
   METHOD getInstance_3(l_abeClientInformation, l_propertiesHashMap, l_pageContext)
ENDCLASS

CREATE CLASS StoreTagWorkFlowFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION StoreTagWorkFlowFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := StoreTagWorkFlowFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS StoreTagWorkFlowFactory_jstatics
    ::f_instance := StoreTagWorkFlowFactory():jinit_StoreTagWorkFlowFactory_0()
   RETURN Self

METHOD initFields_StoreTagWorkFlowFactory() CLASS StoreTagWorkFlowFactory
   StoreTagWorkFlowFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD getInstance_0() CLASS StoreTagWorkFlowFactory_jstatics
        RETURN StoreTagWorkFlowFactory_jcls():f_instance

    
METHOD jinit_StoreTagWorkFlowFactory_0() CLASS StoreTagWorkFlowFactory
   ::JObject:jinit_JObject_0()
   ::initFields_StoreTagWorkFlowFactory()
   RETURN Self

    
METHOD getInstance_3(l_abeClientInformation, l_propertiesHashMap, l_pageContext) CLASS StoreTagWorkFlowFactory
   LOCAL l_workFlowClassName, l_stringBuffer, l_commonStrings, l_params, l_classes, jvrv, jvx := "", jvcN69694, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_workFlowClassName := l_propertiesHashMap:get_1( DynamicObjectData_jcls():f_NAME )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERFACTORY )
                l_stringBuffer := StringMaker():jinit_StringMaker_0()
                l_stringBuffer:append_1( e"Creating WorkFlow: " )
                l_stringBuffer:append_1( l_workFlowClassName )
                l_stringBuffer:append_1( e"->" )
                l_stringBuffer:append_1( JR_GetClass( StoreTagWorkFlowFactory_jcls():f_instance ):getName_0() )
                l_commonStrings := CommonStrings_jcls():getInstance_0()
                Self:f_logUtil:putF_3( l_stringBuffer:toString_0(), Self, l_commonStrings:f_GET_INSTANCE )
            ENDIF
            l_params := JR_NewArray( 2, NIL )
            l_classes := JR_NewArray( 2, NIL )
            l_classes[ 1 ] := JR_GetClass( l_propertiesHashMap )
            l_classes[ 2 ] := AbeFactory_jcls():getInstance_0():getClass_2( l_abeClientInformation, e"javax.servlet.jsp.PageContext" )
            l_params[ 1 ] := l_propertiesHashMap
            l_params[ 2 ] := l_pageContext
            jvrv := AbeFactory_jcls():getInstance_0():getInstance_4( l_abeClientInformation, l_workFlowClassName, l_classes, l_params )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN69694
            IF ValType( jvcN69694 ) != "C"
                jvcN69694 := JR_Caught( jvcN69694 )
                IF JR_InstanceOf( jvcN69694, "LicensingException" )
                l_e := jvcN69694
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERFACTORYERROR )
                l_workFlowClassName := l_propertiesHashMap:get_1( DynamicObjectData_jcls():f_NAME )
                l_stringBuffer := StringMaker():jinit_StringMaker_0()
                l_stringBuffer:append_1( e"Error Creating WorkFlow: " )
                l_stringBuffer:append_1( l_workFlowClassName )
                l_stringBuffer:append_1( e"->" )
                l_stringBuffer:append_1( JR_GetClass( StoreTagWorkFlowFactory_jcls():f_instance ):getName_0() )
                l_commonStrings := CommonStrings_jcls():getInstance_0()
                Self:f_logUtil:put_4( l_stringBuffer:toString_0(), Self, l_commonStrings:f_GET_INSTANCE, l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSEIF JR_InstanceOf( jvcN69694, "Exception" )
                l_e := jvcN69694
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERFACTORYERROR )
                l_workFlowClassName := l_propertiesHashMap:get_1( DynamicObjectData_jcls():f_NAME )
                l_stringBuffer := StringMaker():jinit_StringMaker_0()
                l_stringBuffer:append_1( e"Error Creating WorkFlow: " )
                l_stringBuffer:append_1( l_workFlowClassName )
                l_stringBuffer:append_1( e"->" )
                l_stringBuffer:append_1( JR_GetClass( StoreTagWorkFlowFactory_jcls():f_instance ):getName_0() )
                l_commonStrings := CommonStrings_jcls():getInstance_0()
                Self:f_logUtil:put_4( l_stringBuffer:toString_0(), Self, l_commonStrings:f_GET_INSTANCE, l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN69694 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



