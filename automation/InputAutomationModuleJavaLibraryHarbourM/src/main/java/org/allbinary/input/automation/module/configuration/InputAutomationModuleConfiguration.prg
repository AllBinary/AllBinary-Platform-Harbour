// Generated Code Do Not Modify
// package org.allbinary.input.automation.module.configuration
#include "hbclass.ch"

CREATE CLASS InputAutomationModuleConfiguration INHERIT JObject
   VAR f_logUtil
   VAR f_commonStrings
   VAR f_className
   VAR f_name
   VAR f_inputAutomationModuleInterface
   MESSAGE initFields_InputAutomationModule_bfc856e81a METHOD jm1()
   MESSAGE jinit_InputAutomationModuleConfiguration_0 METHOD jm2()
   MESSAGE jinit_InputAutomationModuleConfiguration_2 METHOD jm3(l_abeClientInformation, l_node)
   MESSAGE jinit_InputAutomationModuleConfiguration_3 METHOD jm4(l_abeClientInformation, l_name, l_className)
   MESSAGE jinit_InputAutomationModuleConfiguration_1 METHOD jm5(l_inputAutomationModuleInterface)
   METHOD init_2(l_abeClientInformation, l_node)
   METHOD init_1(l_abeClientInformation)
   METHOD toDomNode_1(l_document)
   METHOD getName_0()
   METHOD setName_1(l_name)
   METHOD getClassName_0()
   METHOD setClassName_1(l_className)
   MESSAGE getInputAutomationModuleInterface_0 METHOD jm6()
   MESSAGE setInputAutomationModuleInterface_1 METHOD jm7(l_inputAutomationModuleInterface)
ENDCLASS

CREATE CLASS InputAutomationModuleConfiguration_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION InputAutomationModuleConfiguration_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := InputAutomationModuleConfiguration_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS InputAutomationModuleConfiguration_jstatics
   RETURN Self

METHOD jm1() CLASS InputAutomationModuleConfiguration
   InputAutomationModuleConfiguration_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

    
METHOD jm2() CLASS InputAutomationModuleConfiguration
   ::JObject:jinit_JObject_0()
   ::initFields_InputAutomationModule_bfc856e81a()
   RETURN Self

    
METHOD jm3(l_abeClientInformation, l_node) CLASS InputAutomationModuleConfiguration
   ::JObject:jinit_JObject_0()
   ::initFields_InputAutomationModule_bfc856e81a()
        ::init_2( l_abeClientInformation, l_node )
   RETURN Self

    
METHOD jm4(l_abeClientInformation, l_name, l_className) CLASS InputAutomationModuleConfiguration
   ::JObject:jinit_JObject_0()
   ::initFields_InputAutomationModule_bfc856e81a()
        ::setName_1( l_name )
        ::setClassName_1( l_className )
        ::init_1( l_abeClientInformation )
   RETURN Self

    
METHOD jm5(l_inputAutomationModuleInterface) CLASS InputAutomationModuleConfiguration
   ::JObject:jinit_JObject_0()
   ::initFields_InputAutomationModule_bfc856e81a()
        ::setInputAutomationModuleInterface_1( l_inputAutomationModuleInterface )
        ::setClassName_1( JR_GetClass( Self:f_inputAutomationModuleInterface ):getName_0() )
   RETURN Self

    
METHOD init_2(l_abeClientInformation, l_node) CLASS InputAutomationModuleConfiguration
   LOCAL l_nodeList, l_classNameNode
        l_nodeList := l_node:getChildNodes_0()
        IF ( l_nodeList != NIL )
            l_classNameNode := DomSearchHelper_jcls():getNode_2( DynamicObjectData_jcls():f_NAME, l_nodeList )
            IF ( l_classNameNode != NIL )
                ::setClassName_1( DomNodeHelper_jcls():getTextNodeValue_1( l_classNameNode ) )
                ::init_1( l_abeClientInformation )
            ELSE
                Self:f_logUtil:putF_3( e"Class Node Null", Self, Self:f_commonStrings:f_INIT )
            ENDIF
        ELSE
            Self:f_logUtil:putF_3( ( InputAutomationData_jcls():f_NAME + e" Node Has No Children" ), Self, e"Contructor" )
        ENDIF
    RETURN NIL

    
METHOD init_1(l_abeClientInformation) CLASS InputAutomationModuleConfiguration
   LOCAL jvcN70738, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            Self:f_logUtil:putF_3( ( e"Name: " + ::getName_0() ), Self, Self:f_commonStrings:f_INIT )
            Self:f_logUtil:putF_3( ( e"ClassName: " + ::f_className ), Self, Self:f_commonStrings:f_INIT )
            ::setInputAutomationModuleInterface_1( AbeFactory_jcls():getInstance_0():getInstance_0():getInstance_2( l_abeClientInformation, ::getClassName_0() ) )
        RECOVER USING jvcN70738
            IF ValType( jvcN70738 ) != "C"
                jvcN70738 := JR_Caught( jvcN70738 )
                IF JR_InstanceOf( jvcN70738, "Exception" )
                l_e := jvcN70738
            Self:f_logUtil:put_4( ::f_commonStrings:f_EXCEPTION, Self, Self:f_commonStrings:f_INIT, l_e )
            Break( JR_Throwable( RuntimeException():jinit_RuntimeException_0() ) )
                ELSE
                    Break( jvcN70738 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD toDomNode_1(l_document) CLASS InputAutomationModuleConfiguration
   LOCAL l_node, l_classNameNode
        l_node := l_document:createElement_1( InputAutomationModuleData_jcls():f_NAME )
        l_classNameNode := ModDomHelper_jcls():createTextNode_3( l_document, DynamicObjectData_jcls():f_NAME, ::getClassName_0() )
        l_node:appendChild_1( l_classNameNode )
        RETURN l_node

    
METHOD getName_0() CLASS InputAutomationModuleConfiguration
        RETURN Self:f_name

    
METHOD setName_1(l_name) CLASS InputAutomationModuleConfiguration
        Self:f_logUtil:putF_3( ( e"Name: " + l_name ), Self, e"setName" )
        Self:f_name := l_name
    RETURN NIL

    
METHOD getClassName_0() CLASS InputAutomationModuleConfiguration
        RETURN Self:f_className

    
METHOD setClassName_1(l_className) CLASS InputAutomationModuleConfiguration
        Self:f_logUtil:putF_3( ( e"ClassName : " + l_className ), Self, e"setClassName" )
        Self:f_className := l_className
    RETURN NIL

    
METHOD jm6() CLASS InputAutomationModuleConfiguration
        RETURN Self:f_inputAutomationModuleInterface

    
METHOD jm7(l_inputAutomationModuleInterface) CLASS InputAutomationModuleConfiguration
        Self:f_logUtil:putF_3( ( e"InputAutomationModuleFactoryInterface : " + JR_Str( l_inputAutomationModuleInterface ) ), Self, e"setInputAutomationModuleInterface" )
        Self:f_inputAutomationModuleInterface := l_inputAutomationModuleInterface
        ::setName_1( Self:f_inputAutomationModuleInterface:getName_0() )
    RETURN NIL



