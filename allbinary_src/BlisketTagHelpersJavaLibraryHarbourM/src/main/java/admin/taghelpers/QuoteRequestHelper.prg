// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS QuoteRequestHelper INHERIT ModifyTable
   VAR f_logUtil
   VAR f_weblisketSession
   VAR f_storeFrontInterface
   VAR f_quoteRequest
   METHOD initFields_QuoteRequestHelper()
   METHOD jinit_QuoteRequestHelper_2(l_hashMap, l_pageContext)
   METHOD isValid_0()
   METHOD validationInfo_0()
   METHOD insert_0()
   METHOD update_0()
   METHOD delete_0()
ENDCLASS

CREATE CLASS QuoteRequestHelper_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION QuoteRequestHelper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := QuoteRequestHelper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS QuoteRequestHelper_jstatics
   RETURN Self

METHOD initFields_QuoteRequestHelper() CLASS QuoteRequestHelper
   QuoteRequestHelper_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_QuoteRequestHelper_2(l_hashMap, l_pageContext) CLASS QuoteRequestHelper
   LOCAL l_request, l_storeName
   ::ModifyTable:jinit_ModifyTable_0()
   ::initFields_QuoteRequestHelper()
        l_request := l_pageContext:getRequest_0()
        Self:f_weblisketSession := WeblisketSession():jinit_WeblisketSession_2( l_hashMap, l_pageContext )
        Self:f_quoteRequest := QuoteRequest():jinit_QuoteRequest_2( Self:f_weblisketSession:getUserName_0(), l_request )
        l_storeName := l_hashMap:get_1( StoreFrontData_jcls():getInstance_0():f_NAME )
        IF ( l_storeName != NIL )
            Self:f_storeFrontInterface := StoreFrontFactory_jcls():getInstance_1( l_storeName )
        ENDIF
   RETURN Self

    
METHOD isValid_0() CLASS QuoteRequestHelper
        RETURN Self:f_quoteRequest:isValid_0()

    
METHOD validationInfo_0() CLASS QuoteRequestHelper
        RETURN Self:f_quoteRequest:validationInfo_0()

    
METHOD insert_0() CLASS QuoteRequestHelper
   LOCAL l_values, l_success, jvrv, jvx := "", jvcN72191, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_values := Self:f_quoteRequest:toVector_0()
            QuoteRequestEntityFactory_jcls():getInstance_0():getQuoteRequestEntityInstance_0():insert_1( l_values )
            l_success := e"New QuoteRequest Successfully added to the QuoteRequest Table"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"add()" )
            ENDIF
            jvrv := l_success
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN72191
            IF ValType( jvcN72191 ) != "C"
                jvcN72191 := JR_Caught( jvcN72191 )
                IF JR_InstanceOf( jvcN72191, "Exception" )
                l_e := jvcN72191
            l_error := e"Failed to add QuoteRequest"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"add()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN72191 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD update_0() CLASS QuoteRequestHelper
   LOCAL l_values, l_success, jvrv, jvx := "", jvcN72668, l_e, l_error
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_values := Self:f_quoteRequest:toHashMap_0()
            QuoteRequestEntityFactory_jcls():getInstance_0():getQuoteRequestEntityInstance_0():update_2( Self:f_quoteRequest:getUserName_0(), l_values )
            l_success := e"New QuoteRequest Successfully updated"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGS )
                Self:f_logUtil:putF_3( l_success, Self, e"update()" )
            ENDIF
            jvrv := l_success
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN72668
            IF ValType( jvcN72668 ) != "C"
                jvcN72668 := JR_Caught( jvcN72668 )
                IF JR_InstanceOf( jvcN72668, "Exception" )
                l_e := jvcN72668
            l_error := e"Failed to update QuoteRequest"
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( Self:f_commonStrings:f_EXCEPTION, Self, e"update()", l_e )
            ENDIF
            RETURN l_error
                ELSE
                    Break( jvcN72668 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL

    
METHOD delete_0() CLASS QuoteRequestHelper
        RETURN ::f_commonStrings:f_NOT_IMPLEMENTED



