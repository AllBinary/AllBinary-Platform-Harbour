// Generated Code Do Not Modify
// package org.allbinary.logic.visual.media
#include "hbclass.ch"

CREATE CLASS MediaDataFactory INHERIT JObject
   VAR f_AVI
   VAR f_BMP
   VAR f_CEL
   VAR f_FITS
   VAR f_FLI
   VAR f_GBR
   VAR f_GIF
   VAR f_GIH
   VAR f_JPG
   VAR f_PIX
   VAR f_PNG
   VAR f_PNM
   VAR f_PSD
   VAR f_PSP
   VAR f_PS
   VAR f_SGI
   VAR f_SWF
   VAR f_TGA
   VAR f_TIFF
   VAR f_WMF
   METHOD initFields_MediaDataFactory()
   METHOD jinit_MediaDataFactory_0()
ENDCLASS

CREATE CLASS MediaDataFactory_jstatics
   VAR f_instance
   METHOD jclinit()
   METHOD getInstance_0()
ENDCLASS

FUNCTION MediaDataFactory_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := MediaDataFactory_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS MediaDataFactory_jstatics
    ::f_instance := MediaDataFactory():jinit_MediaDataFactory_0()
   RETURN Self

METHOD initFields_MediaDataFactory() CLASS MediaDataFactory
   MediaDataFactory_jcls()
    ::f_AVI := MediaData():jinit_MediaData_1( e"avi" )
    ::f_BMP := MediaData():jinit_MediaData_1( e"bmp" )
    ::f_CEL := MediaData():jinit_MediaData_1( e"cel" )
    ::f_FITS := MediaData():jinit_MediaData_1( e"fits" )
    ::f_FLI := MediaData():jinit_MediaData_1( e"fli" )
    ::f_GBR := MediaData():jinit_MediaData_1( e"gbr" )
    ::f_GIF := MediaData():jinit_MediaData_1( e"gif" )
    ::f_GIH := MediaData():jinit_MediaData_1( e"gih" )
    ::f_JPG := MediaData():jinit_MediaData_1( e"jpg" )
    ::f_PIX := MediaData():jinit_MediaData_1( e"pix" )
    ::f_PNG := MediaData():jinit_MediaData_1( e"png" )
    ::f_PNM := MediaData():jinit_MediaData_1( e"pnm" )
    ::f_PSD := MediaData():jinit_MediaData_1( e"psd" )
    ::f_PSP := MediaData():jinit_MediaData_1( e"psp" )
    ::f_PS := MediaData():jinit_MediaData_1( e"ps" )
    ::f_SGI := MediaData():jinit_MediaData_1( e"SGI" )
    ::f_SWF := MediaData():jinit_MediaData_1( e"swf" )
    ::f_TGA := MediaData():jinit_MediaData_1( e"tga" )
    ::f_TIFF := MediaData():jinit_MediaData_1( e"tiff" )
    ::f_WMF := MediaData():jinit_MediaData_1( e"wmf" )
   RETURN Self

METHOD jinit_MediaDataFactory_0() CLASS MediaDataFactory
   ::JObject:jinit_JObject_0()
   ::initFields_MediaDataFactory()
   RETURN Self

    
METHOD getInstance_0() CLASS MediaDataFactory_jstatics
        RETURN MediaDataFactory_jcls():f_instance



