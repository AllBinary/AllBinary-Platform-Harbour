// Generated Code Do Not Modify
// package org.allbinary.logic.control.workflow
#include "hbclass.ch"

CREATE CLASS NewWorkFlowFactory INHERIT JObject
   VAR f_logUtil
   METHOD initFields_NewWorkFlowFactory()
   METHOD jinit_NewWorkFlowFactory_0()
   METHOD getInstance_3(l_abeClientInformation, l_hashMap, l_pageContext)
   METHOD getInstance_2(l_abeClientInformation, l_className)
ENDCLASS

CREATE CLASS NewWorkFlowFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION NewWorkFlowFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NewWorkFlowFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NewWorkFlowFactory_jstatics
    ::f_instance := NewWorkFlowFactory():jinit_NewWorkFlowFactory_0()
   RETURN Self

METHOD initFields_NewWorkFlowFactory() CLASS NewWorkFlowFactory
   NewWorkFlowFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD getInstance_0() CLASS NewWorkFlowFactory_jstatics
        RETURN NewWorkFlowFactory_jcls():f_instance

    
METHOD jinit_NewWorkFlowFactory_0() CLASS NewWorkFlowFactory
   ::JObject:jinit_JObject_0()
   ::initFields_NewWorkFlowFactory()
   RETURN Self

    
METHOD getInstance_3(l_abeClientInformation, l_hashMap, l_pageContext) CLASS NewWorkFlowFactory
   LOCAL l_className, l_params, l_classes, l_anyType, jvrv, jvx := "", jvcN69812, l_e, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_className := l_hashMap:get_1( DynamicObjectData_jcls():f_NAME )
            l_params := JR_NewArray( 2, NIL )
            l_classes := JR_NewArray( 2, NIL )
            l_classes[ 1 ] := JR_GetClass( l_hashMap )
            l_classes[ 2 ] := AbeFactory_jcls():getInstance_0():getClass_2( l_abeClientInformation, e"javax.servlet.jsp.PageContext" )
            l_params[ 1 ] := l_hashMap
            l_params[ 2 ] := l_pageContext
            l_anyType := AbeFactory_jcls():getInstance_0():getInstance_4( l_abeClientInformation, l_className, l_classes, l_params )
            jvrv := WorkFlowWrapper():jinit_WorkFlowWrapper_1( l_anyType )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN69812
            IF ValType( jvcN69812 ) != "C"
                jvcN69812 := JR_Caught( jvcN69812 )
                IF JR_InstanceOf( jvcN69812, "LicensingException" )
                l_e := jvcN69812
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERFACTORYERROR )
                l_commonStrings := CommonStrings_jcls():getInstance_0()
                Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, e"getInstance(HashMap)", l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSEIF JR_InstanceOf( jvcN69812, "Exception" )
                l_e := jvcN69812
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERFACTORYERROR )
                l_commonStrings := CommonStrings_jcls():getInstance_0()
                Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, e"getInstance(HashMap)", l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN69812 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD getInstance_2(l_abeClientInformation, l_className) CLASS NewWorkFlowFactory
   LOCAL l_stringUtil, l_anyType, jvrv, jvx := "", jvcN70921, l_e, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_stringUtil := StringUtil_jcls():getInstance_0()
            IF ( ( l_className != NIL ) .AND. ( l_className:compareTo_1( l_stringUtil:f_EMPTY_STRING ) != 0 ) )
                l_anyType := AbeFactory_jcls():getInstance_0():getInstance_4( l_abeClientInformation, l_className, NIL, NIL )
                jvrv := WorkFlowWrapper():jinit_WorkFlowWrapper_1( l_anyType )
                jvx := "r"
                Break( JR_Esc() )
            ELSE
                Break( JR_Throwable( Exception():jinit_Exception_1( e"No WorkFlow ClassName" ) ) )
            ENDIF
        RECOVER USING jvcN70921
            IF ValType( jvcN70921 ) != "C"
                jvcN70921 := JR_Caught( jvcN70921 )
                IF JR_InstanceOf( jvcN70921, "LicensingException" )
                l_e := jvcN70921
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERFACTORYERROR )
                l_commonStrings := CommonStrings_jcls():getInstance_0()
                Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, l_commonStrings:f_GET_INSTANCE, l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSEIF JR_InstanceOf( jvcN70921, "Exception" )
                l_e := jvcN70921
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERFACTORYERROR )
                l_commonStrings := CommonStrings_jcls():getInstance_0()
                Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, l_commonStrings:f_GET_INSTANCE, l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN70921 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



