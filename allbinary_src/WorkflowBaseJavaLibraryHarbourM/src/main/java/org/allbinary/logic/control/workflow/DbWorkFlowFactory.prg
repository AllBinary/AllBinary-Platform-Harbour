// Generated Code Do Not Modify
// package org.allbinary.logic.control.workflow
#include "hbclass.ch"

CREATE CLASS DbWorkFlowFactory INHERIT JObject
   VAR f_logUtil
   METHOD initFields_DbWorkFlowFactory()
   METHOD jinit_DbWorkFlowFactory_0()
   METHOD getInstance_2(l_abeClientInformation, l_hashMap)
ENDCLASS

CREATE CLASS DbWorkFlowFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION DbWorkFlowFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DbWorkFlowFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DbWorkFlowFactory_jstatics
    ::f_instance := DbWorkFlowFactory():jinit_DbWorkFlowFactory_0()
   RETURN Self

METHOD initFields_DbWorkFlowFactory() CLASS DbWorkFlowFactory
   DbWorkFlowFactory_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD getInstance_0() CLASS DbWorkFlowFactory_jstatics
        RETURN DbWorkFlowFactory_jcls():f_instance

    
METHOD jinit_DbWorkFlowFactory_0() CLASS DbWorkFlowFactory
   ::JObject:jinit_JObject_0()
   ::initFields_DbWorkFlowFactory()
   RETURN Self

    
METHOD getInstance_2(l_abeClientInformation, l_hashMap) CLASS DbWorkFlowFactory
   LOCAL l_className, l_params, l_classes, l_anyType, jvrv, jvx := "", jvcN69675, l_e, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_className := l_hashMap:get_1( DynamicObjectData_jcls():f_NAME )
            l_params := JR_NewArray( 1, NIL )
            l_classes := JR_NewArray( 1, NIL )
            l_classes[ 1 ] := JR_GetClass( l_hashMap )
            l_params[ 1 ] := l_hashMap
            l_anyType := AbeFactory_jcls():getInstance_0():getInstance_4( l_abeClientInformation, l_className, l_classes, l_params )
            jvrv := WorkFlowWrapper():jinit_WorkFlowWrapper_1( l_anyType )
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN69675
            IF ValType( jvcN69675 ) != "C"
                jvcN69675 := JR_Caught( jvcN69675 )
                IF JR_InstanceOf( jvcN69675, "LicensingException" )
                l_e := jvcN69675
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERFACTORYERROR )
                l_commonStrings := CommonStrings_jcls():getInstance_0()
                Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, e"getInstance(HashMap)", l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSEIF JR_InstanceOf( jvcN69675, "Exception" )
                l_e := jvcN69675
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_TAGHELPERFACTORYERROR )
                l_commonStrings := CommonStrings_jcls():getInstance_0()
                Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, e"getInstance(HashMap)", l_e )
            ENDIF
            Break( JR_Throwable( l_e ) )
                ELSE
                    Break( jvcN69675 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



