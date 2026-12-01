// Generated Code Do Not Modify
// package dynamic
#include "hbclass.ch"

CREATE CLASS NativeLibraryHelper INHERIT JObject
   VAR f_library
   METHOD initFields_NativeLibraryHelper()
   METHOD jinit_NativeLibraryHelper_1(l_library)
   METHOD load_0()
ENDCLASS

CREATE CLASS NativeLibraryHelper_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION NativeLibraryHelper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NativeLibraryHelper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NativeLibraryHelper_jstatics
   RETURN Self

METHOD initFields_NativeLibraryHelper() CLASS NativeLibraryHelper
   NativeLibraryHelper_jcls()
   RETURN Self

    
METHOD jinit_NativeLibraryHelper_1(l_library) CLASS NativeLibraryHelper
   ::JObject:jinit_JObject_0()
   ::initFields_NativeLibraryHelper()
        Self:f_library := l_library
   RETURN Self

    
METHOD load_0() CLASS NativeLibraryHelper
        System_jcls():loadLibrary_1( Self:f_library )
    RETURN NIL



