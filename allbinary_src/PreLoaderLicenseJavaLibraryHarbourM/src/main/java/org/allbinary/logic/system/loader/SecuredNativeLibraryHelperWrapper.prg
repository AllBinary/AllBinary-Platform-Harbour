// Generated Code Do Not Modify
// package org.allbinary.logic.system.loader
#include "hbclass.ch"

CREATE CLASS SecuredNativeLibraryHelperWrapper INHERIT NativeLibraryHelperWrapper
   VAR f_securedNativeLibraryInterface
   MESSAGE initFields_SecuredNativeLibraryHelperWrapper METHOD jm1()
   MESSAGE jinit_SecuredNativeLibraryHelperWrapper_1 METHOD jm2(l_securedNativeLibraryInterface)
   METHOD unlock_1(l_abeClientInformation)
ENDCLASS

CREATE CLASS SecuredNativeLibraryHelperWrapper_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION SecuredNativeLibraryHelperWrapper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := SecuredNativeLibraryHelperWrapper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS SecuredNativeLibraryHelperWrapper_jstatics
   RETURN Self

METHOD jm1() CLASS SecuredNativeLibraryHelperWrapper
   SecuredNativeLibraryHelperWrapper_jcls()
   RETURN Self

    
METHOD jm2(l_securedNativeLibraryInterface) CLASS SecuredNativeLibraryHelperWrapper
        ::NativeLibraryHelperWrapper:jinit_NativeLibraryHelperWrapper_1( l_securedNativeLibraryInterface:getLibraryName_0() )
        ::initFields_SecuredNativeLibraryHelperWrapper()
        Self:f_securedNativeLibraryInterface := l_securedNativeLibraryInterface
   RETURN Self

    
METHOD unlock_1(l_abeClientInformation) CLASS SecuredNativeLibraryHelperWrapper
        RETURN Self:f_securedNativeLibraryInterface:unlock_1( AbKeys_jcls():getInstance_0():getKey_2( l_abeClientInformation, Self:f_securedNativeLibraryInterface:getName_0() ) )



