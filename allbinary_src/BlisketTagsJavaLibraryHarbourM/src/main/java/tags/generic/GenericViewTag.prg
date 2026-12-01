// Generated Code Do Not Modify
// package tags.generic
#include "hbclass.ch"

CREATE CLASS GenericViewTag INHERIT TransformTag
   VAR f_logUtil
   VAR f_output
   VAR f_file
   METHOD initFields_GenericViewTag()
   METHOD jinit_GenericViewTag_0()
   METHOD setOutput_1(l_value)
   METHOD setFile_1(l_value)
ENDCLASS

CREATE CLASS GenericViewTag_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION GenericViewTag_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := GenericViewTag_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS GenericViewTag_jstatics
   RETURN Self

METHOD initFields_GenericViewTag() CLASS GenericViewTag
   GenericViewTag_jcls()
    ::f_logUtil := LogUtil_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_GenericViewTag_0() CLASS GenericViewTag
   ::TransformTag:jinit_TransformTag_0()
   ::initFields_GenericViewTag()
        IF LogConfigTypes_jcls():f_LOGGING:contains_1( LogConfigTypeFactory_jcls():getInstance_0():f_JSPTAG )
            Self:f_logUtil:putF_3( Self:f_commonStrings:f_START, Self, Self:f_commonStrings:f_CONSTRUCTOR )
        ENDIF
   RETURN Self

    
METHOD setOutput_1(l_value) CLASS GenericViewTag
        Self:f_output := l_value
        ::getPropertiesHashMap_0():put_2( InputOutputTypeData_jcls():getInstance_0():f_NAME, Self:f_output )
    RETURN NIL

    
METHOD setFile_1(l_value) CLASS GenericViewTag
        Self:f_file := l_value
        ::getPropertiesHashMap_0():put_2( InputOutputTypeData_jcls():getInstance_0():f_FILE, Self:f_file )
    RETURN NIL



