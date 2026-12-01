// Generated Code Do Not Modify
// package org.allbinary.logic.system.loader
#include "hbclass.ch"

CREATE CLASS NativeLibraryHelperWrapper INHERIT JObject
   VAR f_libraryName
   VAR f_loader
   VAR f_anyType
   MESSAGE initFields_NativeLibraryHelperWrapper METHOD jm1()
   METHOD jinit_NativeLibraryHelperWrapper_1(l_libraryName)
   METHOD load_0()
   METHOD unload_0()
   METHOD toString_0()
   METHOD getLibraryName_0()
   METHOD setLibraryName_1(l_libraryName)
ENDCLASS

CREATE CLASS NativeLibraryHelperWrapper_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION NativeLibraryHelperWrapper_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := NativeLibraryHelperWrapper_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS NativeLibraryHelperWrapper_jstatics
   RETURN Self

METHOD jm1() CLASS NativeLibraryHelperWrapper
   NativeLibraryHelperWrapper_jcls()
   RETURN Self

    
METHOD jinit_NativeLibraryHelperWrapper_1(l_libraryName) CLASS NativeLibraryHelperWrapper
   ::JObject:jinit_JObject_0()
   ::initFields_NativeLibraryHelperWrapper()
        ::setLibraryName_1( l_libraryName )
   RETURN Self

    
METHOD load_0() CLASS NativeLibraryHelperWrapper
   LOCAL l_params, l_classes, l_myClass, l_constructor, l_commonStrings, l_method
        l_params := JR_NewArray( 1, NIL )
        l_params[ 1 ] := ::getLibraryName_0()
        l_classes := JR_NewArray( 1, NIL )
        l_classes[ 1 ] := JR_GetClass( ::getLibraryName_0() )
        Self:f_loader := NativeLibraryClassLoader():jinit_NativeLibraryClassLoader_1( JR_GetClass( Self ):getClassLoader_0() )
        l_myClass := Self:f_loader:loadClass_1( e"dynamic.NativeLibraryHelper" )
        l_constructor := l_myClass:getConstructor_1( l_classes )
        Self:f_anyType := l_constructor:newInstance_1( l_params )
        l_commonStrings := CommonStrings_jcls():getInstance_0()
        l_method := JR_GetClass( Self:f_anyType ):getMethod_2( l_commonStrings:f_LOAD, NIL )
        l_method:invoke_2( Self:f_anyType, NIL )
    RETURN NIL

    
METHOD unload_0() CLASS NativeLibraryHelperWrapper
        Self:f_anyType := NIL
        Self:f_loader := NIL
        System_jcls():gc_0()
        System_jcls():gc_0()
    RETURN NIL

    
METHOD toString_0() CLASS NativeLibraryHelperWrapper
        RETURN ( e"Library: " + JR_Str( ::getLibraryName_0() ) )

    
METHOD getLibraryName_0() CLASS NativeLibraryHelperWrapper
        RETURN Self:f_libraryName

    
METHOD setLibraryName_1(l_libraryName) CLASS NativeLibraryHelperWrapper
        Self:f_libraryName := l_libraryName
    RETURN NIL



