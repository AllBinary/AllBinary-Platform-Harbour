// Generated Code Do Not Modify
// package admin.taghelpers
#include "hbclass.ch"

CREATE CLASS MultipartRequestParamForwardHelper INHERIT JObject
   VAR f_logUtil
   VAR f_pageContext
   VAR f_requestMapInterface
   VAR f_page
   VAR f_command
   VAR f_paramVector
   MESSAGE initFields_MultipartRequestParam_924844b95a METHOD jm1()
   MESSAGE jinit_MultipartRequestParamForwardHelper_5 METHOD jm2(l_parentHelperTag, l_page, l_command, l_paramVector, l_pageContext)
   METHOD forward_0()
   METHOD getParams_0()
   METHOD shouldForward_0()
ENDCLASS

CREATE CLASS MultipartRequestParamForwardHelper_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MultipartRequestParamForwardHelper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MultipartRequestParamForwardHelper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MultipartRequestParamForwardHelper_jstatics
   RETURN Self

METHOD jm1() CLASS MultipartRequestParamForwardHelper
   MultipartRequestParamForwardHelper_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jm2(l_parentHelperTag, l_page, l_command, l_paramVector, l_pageContext) CLASS MultipartRequestParamForwardHelper
   ::JObject:jinit_JObject_0()
   ::initFields_MultipartRequestParam_924844b95a()
        Self:f_pageContext := l_pageContext
        Self:f_page := l_page
        Self:f_command := l_command
        Self:f_paramVector := l_paramVector
        Self:f_requestMapInterface := InventoryItemViewParentTagHelper_jcls():getInstance_0():getRequestMapInterface_1( l_parentHelperTag )
   RETURN Self

    
METHOD forward_0() CLASS MultipartRequestParamForwardHelper
   LOCAL l_params, l_stringBuffer, jvcN70361, l_e, l_commonStrings
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            IF ::shouldForward_0()
                l_params := ::getParams_0()
                l_stringBuffer := StringMaker():jinit_StringMaker_0()
                l_stringBuffer:append_1( Self:f_page )
                l_stringBuffer:append_1( l_params )
                Self:f_pageContext:forward_1( l_stringBuffer:toString_0() )
            ENDIF
        RECOVER USING jvcN70361
            IF ValType( jvcN70361 ) != "C"
                jvcN70361 := JR_Caught( jvcN70361 )
                IF JR_InstanceOf( jvcN70361, "Exception" )
                l_e := jvcN70361
            l_commonStrings := CommonStrings_jcls():getInstance_0()
            IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_SQLTAGSERROR )
                Self:f_logUtil:put_4( l_commonStrings:f_EXCEPTION, Self, e"forward()", l_e )
            ENDIF
                ELSE
                    Break( jvcN70361 )
                ENDIF
            ENDIF
        END SEQUENCE
    RETURN NIL

    
METHOD getParams_0() CLASS MultipartRequestParamForwardHelper
   LOCAL l_commonSeps, l_AMP, l_QUESTION, l_EQUALS, l_hashMap, l_stringBuffer, l_size, l_index, jvforN71149, l_key, l_value
        l_commonSeps := CommonSeps_jcls():getInstance_0()
        l_AMP := l_commonSeps:f_AMPERSAND
        l_QUESTION := l_commonSeps:f_QUESTION
        l_EQUALS := l_commonSeps:f_EQUALS
        l_hashMap := Self:f_requestMapInterface:getRequestHashMap_0()
        l_stringBuffer := StringMaker():jinit_StringMaker_0()
        l_size := Self:f_paramVector:size_0()
        l_index := 0
        jvforN71149 := .T.
        DO WHILE IIF( jvforN71149, ( jvforN71149 := .F., .T. ), ( l_index++, .T. ) ) .AND. ( ( l_index < l_size ) )
            l_key := Self:f_paramVector:get_1( l_index )
            l_value := l_hashMap:get_1( l_key )
            IF ( l_index != 0 )
                l_stringBuffer:append_1( l_AMP )
            ELSE
                l_stringBuffer:append_1( l_QUESTION )
            ENDIF
            l_stringBuffer:append_1( l_key )
            l_stringBuffer:append_1( l_EQUALS )
            l_stringBuffer:append_1( l_value )
        ENDDO
        RETURN l_stringBuffer:toString_0()

    
METHOD shouldForward_0() CLASS MultipartRequestParamForwardHelper
   LOCAL l_hashMap, l_requestCommand
        l_hashMap := Self:f_requestMapInterface:getRequestHashMap_0()
        l_requestCommand := l_hashMap:get_1( GLOBALS2_jcls():f_ADMINCOMMAND )
        IF ( StringValidationUtil_jcls():getInstance_0():isEmpty_1( Self:f_command ) .OR. (( ( ! StringValidationUtil_jcls():getInstance_0():isEmpty_1( l_requestCommand ) ) .AND. ( Self:f_command:compareTo_1( l_requestCommand ) == 0 ) )) )
            RETURN .T.
        ENDIF
        RETURN .F.



