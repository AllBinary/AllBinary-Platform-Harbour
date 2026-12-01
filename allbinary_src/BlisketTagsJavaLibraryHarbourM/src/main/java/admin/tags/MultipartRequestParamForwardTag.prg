// Generated Code Do Not Modify
// package admin.tags
#include "hbclass.ch"

CREATE CLASS MultipartRequestParamForwardTag INHERIT CustomTagSupport
   VAR f_page
   VAR f_command
   VAR f_paramVector
   MESSAGE initFields_MultipartRequestParamForwardTag METHOD jm1()
   MESSAGE jinit_MultipartRequestParamForwardTag_0 METHOD jm2()
   METHOD setPage_1(l_page)
   METHOD setCommand_1(l_command)
   METHOD setParamVector_1(l_paramVector)
   METHOD doStartTag_0()
ENDCLASS

CREATE CLASS MultipartRequestParamForwardTag_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION MultipartRequestParamForwardTag_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MultipartRequestParamForwardTag_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MultipartRequestParamForwardTag_jstatics
   RETURN Self

METHOD jm1() CLASS MultipartRequestParamForwardTag
   MultipartRequestParamForwardTag_jcls()
   RETURN Self

METHOD jm2() CLASS MultipartRequestParamForwardTag
   ::CustomTagSupport:jinit_CustomTagSupport_0()
   ::initFields_MultipartRequestParamForwardTag()
   RETURN Self

    
METHOD setPage_1(l_page) CLASS MultipartRequestParamForwardTag
        Self:f_page := l_page
    RETURN NIL

    
METHOD setCommand_1(l_command) CLASS MultipartRequestParamForwardTag
        Self:f_command := l_command
    RETURN NIL

    
METHOD setParamVector_1(l_paramVector) CLASS MultipartRequestParamForwardTag
        Self:f_paramVector := l_paramVector
    RETURN NIL

    
METHOD doStartTag_0() CLASS MultipartRequestParamForwardTag
   LOCAL l_parentTag, l_hashMap, l_multipartRequestParamForwardHelper, jvrv, jvx := "", jvcN69216, l_e
        BEGIN SEQUENCE WITH {| e | Break( e ) }
            l_parentTag := ::getParent_0()
            ParentInventoryTagHelper_jcls():getInstance_0():isValid_2( Self, l_parentTag )
            l_hashMap := StdUtil_jcls():getInstance_0():createHashMap_0()
            l_hashMap:put_2( AbTagData_jcls():f_PARENT, l_parentTag )
            l_multipartRequestParamForwardHelper := MultipartRequestParamForwardHelper():jinit_MultipartRequestParamForwardHelper_5( l_parentTag, Self:f_page, Self:f_command, Self:f_paramVector, Self:f_pageContext )
            l_multipartRequestParamForwardHelper:forward_0()
            jvrv := Tag_jcls():f_SKIP_BODY
            jvx := "r"
            Break( JR_Esc() )
        RECOVER USING jvcN69216
            IF ValType( jvcN69216 ) != "C"
                jvcN69216 := JR_Caught( jvcN69216 )
                IF JR_InstanceOf( jvcN69216, "LicensingException" )
                l_e := jvcN69216
            AbResponseHandler_jcls():sendJspTagLicensingRedirect_2( Self:f_pageContext, l_e )
            RETURN Tag_jcls():f_SKIP_BODY
                ELSEIF JR_InstanceOf( jvcN69216, "Exception" )
                l_e := jvcN69216
            AbResponseHandler_jcls():sendJspTagRedirect_2( Self:f_pageContext, l_e )
            RETURN Tag_jcls():f_SKIP_BODY
                ELSE
                    Break( jvcN69216 )
                ENDIF
            ENDIF
        END SEQUENCE
        IF jvx == "r"
            RETURN jvrv
        ENDIF
    RETURN NIL



