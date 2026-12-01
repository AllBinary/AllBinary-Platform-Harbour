// Generated Code Do Not Modify
// package org.allbinary
#include "hbclass.ch"

CREATE CLASS DisposalUtil INHERIT JObject
   VAR f_commonStrings
   METHOD initFields_DisposalUtil()
   METHOD jinit_DisposalUtil_0()
   METHOD disposeImage_1(l_image)
   METHOD disposeResource_1(l_resource)
ENDCLASS

CREATE CLASS DisposalUtil_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION DisposalUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := DisposalUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS DisposalUtil_jstatics
    ::f_instance := DisposalUtil():jinit_DisposalUtil_0()
   RETURN Self

METHOD initFields_DisposalUtil() CLASS DisposalUtil
   DisposalUtil_jcls()
    ::f_commonStrings := CommonStrings_jcls():getInstance_0()
   RETURN Self

METHOD jinit_DisposalUtil_0() CLASS DisposalUtil
   ::JObject:jinit_JObject_0()
   ::initFields_DisposalUtil()
   RETURN Self

    
METHOD getInstance_0() CLASS DisposalUtil_jstatics
        RETURN DisposalUtil_jcls():f_instance

    
METHOD disposeImage_1(l_image) CLASS DisposalUtil
   LOCAL l_mutableImage
        IF ( l_image == NIL )
            RETURN NIL
        ENDIF
        IF l_image:isMutable_0()
            l_mutableImage := l_image
            ::disposeResource_1( l_mutableImage:getImage_0() )
        ELSE
        ENDIF
    RETURN NIL

    
METHOD disposeResource_1(l_resource) CLASS DisposalUtil
        IF ( ! l_resource:isDisposed_0() )
            System_jcls():f_out:println_1( Self:f_commonStrings:f_CLOSE )
            l_resource:dispose_0()
        ENDIF
    RETURN NIL



