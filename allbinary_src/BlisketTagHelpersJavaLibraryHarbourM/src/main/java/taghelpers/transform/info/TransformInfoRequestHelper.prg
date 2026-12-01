// Generated Code Do Not Modify
// package taghelpers.transform.info
#include "hbclass.ch"

CREATE CLASS TransformInfoRequestHelper INHERIT ModifyTable
   VAR f_logUtil
   VAR f_transformInfoInterface
   MESSAGE initFields_TransformInfoRequestHelper METHOD jm1()
   METHOD jinit_TransformInfoRequestHelper_2(l_propertiesHashMap, l_pageContext)
   METHOD update_0()
   METHOD insert_0()
   METHOD delete_0()
ENDCLASS

CREATE CLASS TransformInfoRequestHelper_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION TransformInfoRequestHelper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := TransformInfoRequestHelper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS TransformInfoRequestHelper_jstatics
   RETURN Self

METHOD jm1() CLASS TransformInfoRequestHelper
   TransformInfoRequestHelper_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_TransformInfoRequestHelper_2(l_propertiesHashMap, l_pageContext) CLASS TransformInfoRequestHelper
   ::ModifyTable:jinit_ModifyTable_0()
   ::initFields_TransformInfoRequestHelper()
        Self:f_transformInfoInterface := TransformInfoHttpStoreNoManipulation():jinit_TransformInfoHttpStoreNoManipulation_2( l_propertiesHashMap, l_pageContext )
   RETURN Self

    
METHOD update_0() CLASS TransformInfoRequestHelper
   LOCAL l_success, l_hashMapData, jvrv, jvx := "", jvcN70762, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := e"Updated Successfully"
            l_hashMapData := Self:f_transformInfoInterface:toHashMap_0()
            TransformInfoEntityBuilder_jcls():getInstance_0():update_1( l_hashMapData )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"update()" )
            ENDIF
            jvrv := l_success
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN70762
            IF ValType( jvcN70762 ) != "C"
                jvcN70762 := JR_Caught( jvcN70762 )
                IF JR_InstanceOf( jvcN70762, "Exception" )
                l_e := jvcN70762
            l_error := e"Failed to update storefronts table"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"update()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN70762 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD insert_0() CLASS TransformInfoRequestHelper
   LOCAL l_success, l_values, jvrv, jvx := "", jvcN71231, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := e"Added TransformInfo Successfully"
            l_values := Self:f_transformInfoInterface:toVector_0()
            TransformInfoEntityBuilder_jcls():getInstance_0():insert_1( l_values )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"insert()" )
            ENDIF
            jvrv := l_success
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71231
            IF ValType( jvcN71231 ) != "C"
                jvcN71231 := JR_Caught( jvcN71231 )
                IF JR_InstanceOf( jvcN71231, "Exception" )
                l_e := jvcN71231
            l_error := e"Failed to add storefronts table"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"insert()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN71231 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD delete_0() CLASS TransformInfoRequestHelper
   LOCAL l_success, jvrv, jvx := "", jvcN71700, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_success := e"Delete Successfully"
            TransformInfoEntityBuilder_jcls():getInstance_0():delete_1( Self:f_transformInfoInterface:getKey_0() )
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"delete()" )
            ENDIF
            jvrv := l_success
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN71700
            IF ValType( jvcN71700 ) != "C"
                jvcN71700 := JR_Caught( jvcN71700 )
                IF JR_InstanceOf( jvcN71700, "Exception" )
                l_e := jvcN71700
            l_error := e"Failed to delete storefronts table"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"delete()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN71700 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



