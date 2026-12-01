// Generated Code Do Not Modify
// package org.allbinary.logic.visual.transform.generator
#include "hbclass.ch"

CREATE CLASS TransformGeneratorUtil INHERIT JObject
   VAR f_logUtil
   METHOD initFields_TransformGeneratorUtil()
   METHOD jinit_TransformGeneratorUtil_0()
   MESSAGE generate_3_AbeClientInformationI_85d681194b METHOD jm1(l_abeClientInformation, l_transformInfoInterface, l_ownerTransformInfoInterface)
   MESSAGE generate_3_AbeClientInformationI_6a81ff4940 METHOD jm2(l_abeClientInformation, l_transformInfoDomNode, l_ownerTransformInfoInterface)
   METHOD generate_3(a1, a2, a3)
ENDCLASS

CREATE CLASS TransformGeneratorUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION TransformGeneratorUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TransformGeneratorUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TransformGeneratorUtil_jstatics
    ::f_instance := TransformGeneratorUtil():jinit_TransformGeneratorUtil_0()
   RETURN Self

METHOD initFields_TransformGeneratorUtil() CLASS TransformGeneratorUtil
   TransformGeneratorUtil_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD getInstance_0() CLASS TransformGeneratorUtil_jstatics
        RETURN TransformGeneratorUtil_jcls():f_instance

    
METHOD jinit_TransformGeneratorUtil_0() CLASS TransformGeneratorUtil
   ::JObject:jinit_JObject_0()
   ::initFields_TransformGeneratorUtil()
   RETURN Self

    
METHOD jm1(l_abeClientInformation, l_transformInfoInterface, l_ownerTransformInfoInterface) CLASS TransformGeneratorUtil
   LOCAL l_componentInterface, l_result, l_httpTransformInfoInterface, l_inputOutputTypeData, jvcN70874, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_VIEW )
                Self:f_logUtil:putF_3( ( e"Generating View: " + l_transformInfoInterface:getName_0() ), Self, e"generate()" )
            ENDIF
            l_componentInterface := TransformFactory_jcls():getInstance_0():getInstance_3( l_abeClientInformation, l_transformInfoInterface:getName_0(), l_ownerTransformInfoInterface )
            l_result := l_componentInterface:view_0()
            l_httpTransformInfoInterface := l_componentInterface:getTransformInfoInterface_0()
            l_inputOutputTypeData := InputOutputTypeData_jcls():getInstance_0()
            IF ( l_result:indexOf_1( e"<HTML>" ) >= 0 )
                l_httpTransformInfoInterface:getPropertiesHashMap_0():put_2( l_inputOutputTypeData:f_NAME, l_inputOutputTypeData:f_DEFAULT )
            ELSE
                l_httpTransformInfoInterface:getPropertiesHashMap_0():put_2( l_inputOutputTypeData:f_NAME, l_inputOutputTypeData:f_DEFAULT_FRAGMENT )
            ENDIF
            StoreFileGenerator():jinit_StoreFileGenerator_1( l_componentInterface:getTransformInfoInterface_0() ):process_1( l_result )
        RECOVER USING jvcN70874
            IF ValType( jvcN70874 ) != "C"
                jvcN70874 := JR_Caught( jvcN70874 )
                IF JR_InstanceOf( jvcN70874, "Exception" )
                l_e := jvcN70874
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( e"Failed to generate a view", Self, e"generate()", l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN70874 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD jm2(l_abeClientInformation, l_transformInfoDomNode, l_ownerTransformInfoInterface) CLASS TransformGeneratorUtil
        ::generate_3( l_abeClientInformation, l_transformInfoDomNode:getTransformInfoInterface_0(), l_ownerTransformInfoInterface )
    RETURN NIL


METHOD generate_3(a1, a2, a3) CLASS TransformGeneratorUtil
    IF JR_IsA(a1, "AbeClientInformationInterface") .AND. JR_IsA(a2, "TransformInfoInterface") .AND. JR_IsA(a3, "TransformInfoInterface")
        RETURN ::generate_3_AbeClientInformationI_85d681194b(a1, a2, a3)
    ENDIF
    IF JR_IsA(a1, "AbeClientInformationInterface") .AND. JR_IsA(a2, "TransformInfoDomNode") .AND. JR_IsA(a3, "TransformInfoInterface")
        RETURN ::generate_3_AbeClientInformationI_6a81ff4940(a1, a2, a3)
    ENDIF
    RETURN ::generate_3_AbeClientInformationI_85d681194b(a1, a2, a3)


