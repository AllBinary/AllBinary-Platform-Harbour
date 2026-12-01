// Generated Code Do Not Modify
// package org.allbinary.logic.system.loader
#include "hbclass.ch"

CREATE CLASS NativeLibraryClassLoader INHERIT ClassLoader
   VAR f_message
   METHOD initFields_NativeLibraryClassLoader()
   METHOD jinit_NativeLibraryClassLoader_1(l_parent)
ENDCLASS

CREATE CLASS NativeLibraryClassLoader_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION NativeLibraryClassLoader_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NativeLibraryClassLoader_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NativeLibraryClassLoader_jstatics
   RETURN Self

METHOD initFields_NativeLibraryClassLoader() CLASS NativeLibraryClassLoader
   NativeLibraryClassLoader_jcls()
    ::f_message := e"This Class Loader Does Not Load Classes - Only For Loading and Unloading of Native Libraries"
   RETURN Self

    
METHOD jinit_NativeLibraryClassLoader_1(l_parent) CLASS NativeLibraryClassLoader
        ::ClassLoader:jinit_ClassLoader_1( l_parent )
        ::initFields_NativeLibraryClassLoader()
   RETURN Self



