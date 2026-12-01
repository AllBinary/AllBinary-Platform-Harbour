// Generated Code Do Not Modify
// package tags
#include "hbclass.ch"

CREATE CLASS StoreValidationTransformTag INHERIT ValidationTransformTag
   VAR f_logUtil
   VAR f_storeName
   MESSAGE initFields_StoreValidationTransformTag METHOD jm1()
   METHOD jinit_StoreValidationTransformTag_0()
   METHOD setStoreName_1(l_value)
   METHOD doStartTag_0()
ENDCLASS

CREATE CLASS StoreValidationTransformTag_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION StoreValidationTransformTag_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := StoreValidationTransformTag_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS StoreValidationTransformTag_jstatics
   RETURN Self

METHOD jm1() CLASS StoreValidationTransformTag
   StoreValidationTransformTag_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_StoreValidationTransformTag_0() CLASS StoreValidationTransformTag
        ::ValidationTransformTag:jinit_ValidationTransformTag_0(  )
        ::initFields_StoreValidationTransformTag()
   RETURN Self

    
METHOD setStoreName_1(l_value) CLASS StoreValidationTransformTag
        Self:f_storeName := l_value
        ::getPropertiesHashMap_0():put_2( StoreFrontData_jcls():getInstance_0():f_NAME, Self:f_storeName )
    RETURN NIL

    
METHOD doStartTag_0() CLASS StoreValidationTransformTag
   LOCAL jvrv, jvx := "", jvcN69163, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_JSPTAG )
                Self:f_logUtil:putF_3( e"Tag Start", Self, ::f_tagStrings:f_DO_START_TAG )
            ENDIF
            jvrv := ::ValidationTransformTag:doStartTag_0()
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN69163
            IF ValType( jvcN69163 ) != "C"
                jvcN69163 := JR_Caught( jvcN69163 )
                IF JR_InstanceOf( jvcN69163, "Exception" )
                l_e := jvcN69163
            AbResponseHandler_jcls():sendJspTagRedirect_2( Self:f_pageContext, l_e )
            RETURN JR_GetStatic( "StoreValidationTransformTag", "f_SKIP_BODY" )
                ELSE
                    Break( jvcN69163 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



