// Generated Code Do Not Modify
// package org.allbinary.business.advertisement.thumbnail
#include "hbclass.ch"

CREATE CLASS AdvertisementThumbnailInterface INHERIT JObject
   METHOD jifaces()
   MESSAGE jinit_AdvertisementThumbnailInterface_0 METHOD jm1()
ENDCLASS

CREATE CLASS AdvertisementThumbnailInterface_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION AdvertisementThumbnailInterface_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := AdvertisementThumbnailInterface_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS AdvertisementThumbnailInterface_jstatics
   RETURN Self

METHOD jifaces() CLASS AdvertisementThumbnailInterface
   RETURN " AdvertisementImageInterface " + ::JObject:jifaces()

METHOD jm1() CLASS AdvertisementThumbnailInterface
   RETURN Self



