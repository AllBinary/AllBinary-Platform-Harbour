// Generated Code Do Not Modify
// package org.allbinary.logic.visual.transform.template.customizer.widgets.logo
#include "hbclass.ch"

CREATE CLASS LogoImageFileUtil INHERIT JObject
   VAR f_directory
   VAR f_fileName
   VAR f_imageFileAbPath
   METHOD initFields_LogoImageFileUtil()
   METHOD jinit_LogoImageFileUtil_2(l_imageAbPath, l_imageFile)
   METHOD saveFiles_1(l_fileItem)
ENDCLASS

CREATE CLASS LogoImageFileUtil_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION LogoImageFileUtil_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := LogoImageFileUtil_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS LogoImageFileUtil_jstatics
   RETURN Self

METHOD initFields_LogoImageFileUtil() CLASS LogoImageFileUtil
   LogoImageFileUtil_jcls()
    ::f_directory := JDirectory_jcls():getInstance_0()
   RETURN Self

    
METHOD jinit_LogoImageFileUtil_2(l_imageAbPath, l_imageFile) CLASS LogoImageFileUtil
   ::JObject:jinit_JObject_0()
   ::initFields_LogoImageFileUtil()
        Self:f_fileName := l_imageFile
        Self:f_imageFileAbPath := l_imageAbPath
   RETURN Self

    
METHOD saveFiles_1(l_fileItem) CLASS LogoImageFileUtil
   LOCAL l_originalImageFile
        IF ( Self:f_fileName == NIL )
            Break( JR_Throwable( Exception():jinit_Exception_1( e"Image File Name Was Null" ) ) )
        ENDIF
        IF ( ! Self:f_directory:create_1( Self:f_imageFileAbPath ) )
            Break( JR_Throwable( Exception():jinit_Exception_1( e"Unable to save file to non creatable directory" ) ) )
        ENDIF
        l_originalImageFile := AbFile_jcls():createAbFile_1( ( Self:f_imageFileAbPath:toString_0() + Self:f_fileName ) )
        l_originalImageFile:createNewFile_0()
        FileUtil_jcls():getInstance_0():write_2( ByteArrayInputStream():jinit_ByteArrayInputStream_1( l_fileItem:get_0() ), l_originalImageFile )
    RETURN NIL



