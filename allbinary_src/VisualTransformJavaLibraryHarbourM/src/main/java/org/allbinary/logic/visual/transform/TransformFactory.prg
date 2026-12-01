// Generated Code Do Not Modify
// package org.allbinary.logic.visual.transform
#include "hbclass.ch"

CREATE CLASS TransformFactory INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   METHOD initFields_TransformFactory()
   METHOD jinit_TransformFactory_0()
   METHOD getInstance_3_AbeClientInformati_1814635cc5(l_abeClientInformation, l_viewName, l_ownerTransformInfoInterface)
   METHOD getInstance_3_AbeClientInformati_fc96168947(l_abeClientInformation, l_propertiesHashMap, l_pageContext)
   METHOD getInstance_2(l_abeClientInformation, l_transformInfoInterface)
   METHOD getInstance_3(a1, a2, a3)
ENDCLASS

CREATE CLASS TransformFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION TransformFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TransformFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TransformFactory_jstatics
    ::f_instance := TransformFactory():jinit_TransformFactory_0()
   RETURN Self

METHOD initFields_TransformFactory() CLASS TransformFactory
   TransformFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

    
METHOD getInstance_0() CLASS TransformFactory_jstatics
        RETURN TransformFactory_jcls():f_instance

    
METHOD jinit_TransformFactory_0() CLASS TransformFactory
   ::JObject:jinit_JObject_0()
   ::initFields_TransformFactory()
   RETURN Self

    
METHOD getInstance_3_AbeClientInformati_1814635cc5(l_abeClientInformation, l_viewName, l_ownerTransformInfoInterface) CLASS TransformFactory
   LOCAL l_ownerTransformInfoHttpInterface, l_transformInfoEntity, l_transformInfoInterface, l_anyType, jvrv, jvx := "", jvcN73369, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERFACTORY )
                Self:f_logUtil:putF_3( ( e"Creating Transform: " + l_viewName ), Self, Self:f_commonStrings:f_GET_INSTANCE )
            ENDIF
            l_ownerTransformInfoHttpInterface := l_ownerTransformInfoInterface
            l_transformInfoEntity := TransformInfoEntityBuilder_jcls():getInstance_0()
            l_transformInfoInterface := l_transformInfoEntity:get_3( l_viewName, l_ownerTransformInfoHttpInterface:getPropertiesHashMap_0(), l_ownerTransformInfoHttpInterface:getPageContext_0() )
            IF ( l_transformInfoInterface == NIL )
                Break( JR_Throwable( Exception():jinit_Exception_1( ( e"No Such View In DB: " + l_viewName ) ) ) )
            ENDIF
            l_transformInfoInterface:setChild_0()
            l_anyType := TransformInfoObjectFactory_jcls():getInstance_0():getInstance_2( l_abeClientInformation, l_transformInfoInterface )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERFACTORY )
                Self:f_logUtil:putF_3( ( e"Created Transform: " + l_viewName ), Self, Self:f_commonStrings:f_GET_INSTANCE )
            ENDIF
            jvrv := l_anyType
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN73369
            IF ValType( jvcN73369 ) != "C"
                jvcN73369 := JR_Caught( jvcN73369 )
                IF JR_InstanceOf( jvcN73369, "Exception" )
                l_e := jvcN73369
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERFACTORYERROR )
                Self:f_logUtil:put_4( ::f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_GET_INSTANCE, l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN73369 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD getInstance_3_AbeClientInformati_fc96168947(l_abeClientInformation, l_propertiesHashMap, l_pageContext) CLASS TransformFactory
   LOCAL l_transformInfoData, l_transformInfoEntity, l_transformInfoInterface, l_anyType, jvrv, jvx := "", jvcN74300, l_e, l_stringBuffer
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_transformInfoData := TransformInfoData_jcls():getInstance_0()
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERFACTORY )
                Self:f_logUtil:putF_3( ( e"Creating Transform: " + JR_Str( l_propertiesHashMap:get_1( l_transformInfoData:f_NAME ) ) ), Self, Self:f_commonStrings:f_GET_INSTANCE )
            ENDIF
            l_transformInfoEntity := TransformInfoEntityBuilder_jcls():getInstance_0()
            l_transformInfoInterface := l_transformInfoEntity:get_3( l_propertiesHashMap:get_1( l_transformInfoData:f_NAME ), l_propertiesHashMap, l_pageContext )
            IF ( l_transformInfoInterface != NIL )
                l_transformInfoInterface:override_1( l_propertiesHashMap )
            ELSE
                l_transformInfoInterface := TransformInfoHttpFactory_jcls():getInstance_2( l_propertiesHashMap, l_pageContext )
            ENDIF
            l_anyType := TransformInfoObjectFactory_jcls():getInstance_0():getInstance_2( l_abeClientInformation, l_transformInfoInterface )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERFACTORY )
                Self:f_logUtil:putF_3( ( e"Created Transform: " + JR_Str( l_propertiesHashMap:get_1( l_transformInfoData:f_NAME ) ) ), Self, Self:f_commonStrings:f_GET_INSTANCE )
            ENDIF
            jvrv := l_anyType
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN74300
            IF ValType( jvcN74300 ) != "C"
                jvcN74300 := JR_Caught( jvcN74300 )
                IF JR_InstanceOf( jvcN74300, "Exception" )
                l_e := jvcN74300
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERFACTORYERROR )
                l_stringBuffer := StringMaker():jinit_StringMaker_0()
                l_stringBuffer:append_1( e"Failed To Get Instance: " )
                l_stringBuffer:append_1( l_propertiesHashMap:get_1( TransformInfoData_jcls():getInstance_0():f_NAME ) )
                l_stringBuffer:append_1( e"->TransformFactory" )
                Self:f_logUtil:put_4( l_stringBuffer:toString_0(), Self, Self:f_commonStrings:f_GET_INSTANCE, l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN74300 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD getInstance_2(l_abeClientInformation, l_transformInfoInterface) CLASS TransformFactory
   LOCAL l_anyType, jvrv, jvx := "", jvcN75531, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERFACTORY )
                Self:f_logUtil:putF_3( ( e"Creating Transform: " + l_transformInfoInterface:getName_0() ), Self, e"getInstance(TransformInfoInterface)" )
            ENDIF
            l_anyType := TransformInfoObjectFactory_jcls():getInstance_0():getInstance_2( l_abeClientInformation, l_transformInfoInterface )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERFACTORY )
                Self:f_logUtil:putF_3( ( e"Created Transform: " + l_transformInfoInterface:getName_0() ), Self, e"getInstance(TransformInfoInterface)" )
            ENDIF
            jvrv := l_anyType
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN75531
            IF ValType( jvcN75531 ) != "C"
                jvcN75531 := JR_Caught( jvcN75531 )
                IF JR_InstanceOf( jvcN75531, "Exception" )
                l_e := jvcN75531
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERFACTORYERROR )
                Self:f_logUtil:put_4( ::f_commonStrings:f_EXCEPTION, Self, e"getInstance(TransformInfoInterface)", l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN75531 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL


METHOD getInstance_3(a1, a2, a3) CLASS TransformFactory
    IF JR_IsA(a1, "AbeClientInformationInterface") .AND. JR_IsStr(a2) .AND. JR_IsA(a3, "TransformInfoInterface")
        RETURN ::getInstance_3_AbeClientInformati_1814635cc5(a1, a2, a3)
    ENDIF
    IF JR_IsA(a1, "AbeClientInformationInterface") .AND. JR_IsA(a2, "HashMap") .AND. JR_IsA(a3, "PageContext")
        RETURN ::getInstance_3_AbeClientInformati_fc96168947(a1, a2, a3)
    ENDIF
    RETURN ::getInstance_3_AbeClientInformati_1814635cc5(a1, a2, a3)


