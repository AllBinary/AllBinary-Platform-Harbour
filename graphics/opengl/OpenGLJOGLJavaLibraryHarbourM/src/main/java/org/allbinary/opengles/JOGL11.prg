// Generated Code Do Not Modify
// package org.allbinary.opengles
#include "hbclass.ch"

CREATE CLASS JOGL11 INHERIT JOGL10
   VAR f_gl11
   METHOD initFields_JOGL11()
   METHOD jifaces()
   METHOD jinit_JOGL11_1(l_gl)
   METHOD jinit_JOGL11_2(l_gl, l_gl2)
   METHOD glBindBuffer_2(l_target, l_buffer)
   METHOD glBufferData_4(l_target, l_size, l_data, l_usage)
   METHOD glBufferSubData_4(l_target, l_offset, l_size, l_data)
   METHOD glClipPlanef_3(l_plane, l_equation, l_offset)
   METHOD glClipPlanef_2(l_plane, l_equation)
   METHOD glColor4ub_4(l_red, l_green, l_blue, l_alpha)
   METHOD glColorPointer_4_int_int_int_int(l_size, l_type, l_stride, l_offset)
   METHOD glDeleteBuffers_3(l_n, l_buffers, l_offset)
   METHOD glDeleteBuffers_2(l_n, l_buffers)
   METHOD glDrawElements_4_int_int_int_int(l_mode, l_count, l_type, l_offset)
   METHOD glGenBuffers_3(l_n, l_buffers, l_offset)
   METHOD glGenBuffers_2(l_n, l_buffers)
   METHOD glGetBufferParameteriv_4(l_target, l_pname, l_params, l_offset)
   METHOD glGetBufferParameteriv_3(l_target, l_pname, l_params)
   METHOD glGetClipPlanef_3(l_pname, l_eqn, l_offset)
   METHOD glGetClipPlanef_2(l_pname, l_eqn)
   METHOD glGetFloatv_3(l_pname, l_params, l_offset)
   METHOD glGetFloatv_2(l_pname, l_params)
   METHOD glGetLightfv_4(l_light, l_pname, l_params, l_offset)
   METHOD glGetLightfv_3(l_light, l_pname, l_params)
   METHOD glGetMaterialfv_4(l_face, l_pname, l_params, l_offset)
   METHOD glGetMaterialfv_3(l_face, l_pname, l_params)
   METHOD glGetTexEnviv_4(l_env, l_pname, l_params, l_offset)
   METHOD glGetTexEnviv_3(l_env, l_pname, l_params)
   METHOD glGetTexParameterfv_4(l_target, l_pname, l_params, l_offset)
   METHOD glGetTexParameterfv_3(l_target, l_pname, l_params)
   METHOD glGetTexParameteriv_4(l_target, l_pname, l_params, l_offset)
   METHOD glGetTexParameteriv_3(l_target, l_pname, l_params)
   METHOD glIsBuffer_1(l_buffer)
   METHOD glIsEnabled_1(l_cap)
   METHOD glIsTexture_1(l_texture)
   METHOD glNormalPointer_3_int_int_int(l_type, l_stride, l_offset)
   METHOD glPointParameterf_2(l_pname, l_param)
   METHOD glPointParameterfv_3(l_pname, l_params, l_offset)
   METHOD glPointParameterfv_2(l_pname, l_params)
   METHOD glTexCoordPointer_4_int_int_int_int(l_size, l_type, l_stride, l_offset)
   METHOD glTexEnvi_3(l_target, l_pname, l_param)
   METHOD glTexEnviv_4(l_target, l_pname, l_params, l_offset)
   METHOD glTexEnviv_3(l_target, l_pname, l_params)
   METHOD glTexParameterfv_4(l_target, l_pname, l_params, l_offset)
   METHOD glTexParameterfv_3(l_target, l_pname, l_params)
   METHOD glTexParameteri_3(l_target, l_pname, l_param)
   METHOD glTexParameteriv_4(l_target, l_pname, l_params, l_offset)
   METHOD glTexParameteriv_3(l_target, l_pname, l_params)
   METHOD glTexParameterxv_4(l_target, l_pname, l_params, l_offset)
   METHOD glVertexPointer_4_int_int_int_int(l_size, l_type, l_stride, l_offset)
   METHOD glColorPointer_4_int_int_int_Buffer(a1, a2, a3, a4)
   METHOD glColorPointer_4(a1, a2, a3, a4)
   METHOD glDrawElements_4_int_int_int_Buffer(a1, a2, a3, a4)
   METHOD glDrawElements_4(a1, a2, a3, a4)
   METHOD glNormalPointer_3_int_int_Buffer(a1, a2, a3)
   METHOD glNormalPointer_3(a1, a2, a3)
   METHOD glTexCoordPointer_4_int_int_int_Buffer(a1, a2, a3, a4)
   METHOD glTexCoordPointer_4(a1, a2, a3, a4)
   METHOD glVertexPointer_4_int_int_int_Buffer(a1, a2, a3, a4)
   METHOD glVertexPointer_4(a1, a2, a3, a4)
ENDCLASS

CREATE CLASS JOGL11_jstatics
   METHOD jclinit()
ENDCLASS

FUNCTION JOGL11_jcls()
   STATIC s_o
   IF s_o == NIL
      s_o := JOGL11_jstatics()
      s_o:jclinit()
   ENDIF
   RETURN s_o

METHOD jclinit() CLASS JOGL11_jstatics
   RETURN Self

METHOD initFields_JOGL11() CLASS JOGL11
   JOGL11_jcls()
   RETURN Self

METHOD jifaces() CLASS JOGL11
   RETURN " GL11 " + ::JOGL10:jifaces()

    
METHOD jinit_JOGL11_1(l_gl) CLASS JOGL11
        ::jinit_JOGL11_2( l_gl, l_gl )
   RETURN Self

    
METHOD jinit_JOGL11_2(l_gl, l_gl2) CLASS JOGL11
        ::JOGL10:jinit_JOGL10_2( l_gl, l_gl2 )
        ::initFields_JOGL11()
        Self:f_gl11 := ::getJOGLGL_0()
   RETURN Self

    
METHOD glBindBuffer_2(l_target, l_buffer) CLASS JOGL11
        Self:f_gl11:glBindBuffer_2( l_target, l_buffer )
    RETURN NIL

    
METHOD glBufferData_4(l_target, l_size, l_data, l_usage) CLASS JOGL11
        Self:f_gl11:glBufferData_4( l_target, l_size, l_data, l_usage )
    RETURN NIL

    
METHOD glBufferSubData_4(l_target, l_offset, l_size, l_data) CLASS JOGL11
        Self:f_gl11:glBufferSubData_4( l_target, l_offset, l_size, l_data )
    RETURN NIL

    
METHOD glClipPlanef_3(l_plane, l_equation, l_offset) CLASS JOGL11
        Self:f_gl11:glClipPlanef_3( l_plane, l_equation, l_offset )
    RETURN NIL

    
METHOD glClipPlanef_2(l_plane, l_equation) CLASS JOGL11
        Self:f_gl11:glClipPlanef_2( l_plane, l_equation )
    RETURN NIL

    
METHOD glColor4ub_4(l_red, l_green, l_blue, l_alpha) CLASS JOGL11
        Self:f_gl11:glColor4ub_4( l_red, l_green, l_blue, l_alpha )
    RETURN NIL

    
METHOD glColorPointer_4_int_int_int_int(l_size, l_type, l_stride, l_offset) CLASS JOGL11
        Self:f_gl11:glColorPointer_4( l_size, l_type, l_stride, l_offset )
    RETURN NIL

    
METHOD glDeleteBuffers_3(l_n, l_buffers, l_offset) CLASS JOGL11
        Self:f_gl11:glDeleteBuffers_3( l_n, l_buffers, l_offset )
    RETURN NIL

    
METHOD glDeleteBuffers_2(l_n, l_buffers) CLASS JOGL11
        Self:f_gl11:glDeleteBuffers_2( l_n, l_buffers )
    RETURN NIL

    
METHOD glDrawElements_4_int_int_int_int(l_mode, l_count, l_type, l_offset) CLASS JOGL11
        Self:f_gl11:glDrawElements_4( l_mode, l_count, l_type, l_offset )
    RETURN NIL

    
METHOD glGenBuffers_3(l_n, l_buffers, l_offset) CLASS JOGL11
        Self:f_gl11:glGenBuffers_3( l_n, l_buffers, l_offset )
    RETURN NIL

    
METHOD glGenBuffers_2(l_n, l_buffers) CLASS JOGL11
        Self:f_gl11:glGenBuffers_2( l_n, l_buffers )
    RETURN NIL

    
METHOD glGetBufferParameteriv_4(l_target, l_pname, l_params, l_offset) CLASS JOGL11
        Self:f_gl11:glGetBufferParameteriv_4( l_target, l_pname, l_params, l_offset )
    RETURN NIL

    
METHOD glGetBufferParameteriv_3(l_target, l_pname, l_params) CLASS JOGL11
        Self:f_gl11:glGetBufferParameteriv_3( l_target, l_pname, l_params )
    RETURN NIL

    
METHOD glGetClipPlanef_3(l_pname, l_eqn, l_offset) CLASS JOGL11
        Self:f_gl11:glGetClipPlanef_3( l_pname, l_eqn, l_offset )
    RETURN NIL

    
METHOD glGetClipPlanef_2(l_pname, l_eqn) CLASS JOGL11
        Self:f_gl11:glGetClipPlanef_2( l_pname, l_eqn )
    RETURN NIL

    
METHOD glGetFloatv_3(l_pname, l_params, l_offset) CLASS JOGL11
        Self:f_gl11:glGetFloatv_3( l_pname, l_params, l_offset )
    RETURN NIL

    
METHOD glGetFloatv_2(l_pname, l_params) CLASS JOGL11
        Self:f_gl11:glGetFloatv_2( l_pname, l_params )
    RETURN NIL

    
METHOD glGetLightfv_4(l_light, l_pname, l_params, l_offset) CLASS JOGL11
        Self:f_gl11:glGetLightfv_4( l_light, l_pname, l_params, l_offset )
    RETURN NIL

    
METHOD glGetLightfv_3(l_light, l_pname, l_params) CLASS JOGL11
        Self:f_gl11:glGetLightfv_3( l_light, l_pname, l_params )
    RETURN NIL

    
METHOD glGetMaterialfv_4(l_face, l_pname, l_params, l_offset) CLASS JOGL11
        Self:f_gl11:glGetMaterialfv_4( l_face, l_pname, l_params, l_offset )
    RETURN NIL

    
METHOD glGetMaterialfv_3(l_face, l_pname, l_params) CLASS JOGL11
        Self:f_gl11:glGetMaterialfv_3( l_face, l_pname, l_params )
    RETURN NIL

    
METHOD glGetTexEnviv_4(l_env, l_pname, l_params, l_offset) CLASS JOGL11
        Self:f_gl11:glGetTexEnviv_4( l_env, l_pname, l_params, l_offset )
    RETURN NIL

    
METHOD glGetTexEnviv_3(l_env, l_pname, l_params) CLASS JOGL11
        Self:f_gl11:glGetTexEnviv_3( l_env, l_pname, l_params )
    RETURN NIL

    
METHOD glGetTexParameterfv_4(l_target, l_pname, l_params, l_offset) CLASS JOGL11
        Self:f_gl11:glGetTexParameterfv_4( l_target, l_pname, l_params, l_offset )
    RETURN NIL

    
METHOD glGetTexParameterfv_3(l_target, l_pname, l_params) CLASS JOGL11
        Self:f_gl11:glGetTexParameterfv_3( l_target, l_pname, l_params )
    RETURN NIL

    
METHOD glGetTexParameteriv_4(l_target, l_pname, l_params, l_offset) CLASS JOGL11
        Self:f_gl11:glGetTexParameteriv_4( l_target, l_pname, l_params, l_offset )
    RETURN NIL

    
METHOD glGetTexParameteriv_3(l_target, l_pname, l_params) CLASS JOGL11
        Self:f_gl11:glGetTexParameteriv_3( l_target, l_pname, l_params )
    RETURN NIL

    
METHOD glIsBuffer_1(l_buffer) CLASS JOGL11
        RETURN Self:f_gl11:glIsBuffer_1( l_buffer )

    
METHOD glIsEnabled_1(l_cap) CLASS JOGL11
        RETURN Self:f_gl11:glIsEnabled_1( l_cap )

    
METHOD glIsTexture_1(l_texture) CLASS JOGL11
        RETURN Self:f_gl11:glIsTexture_1( l_texture )

    
METHOD glNormalPointer_3_int_int_int(l_type, l_stride, l_offset) CLASS JOGL11
        Self:f_gl11:glNormalPointer_3( l_type, l_stride, l_offset )
    RETURN NIL

    
METHOD glPointParameterf_2(l_pname, l_param) CLASS JOGL11
        Self:f_gl11:glPointParameterf_2( l_pname, l_param )
    RETURN NIL

    
METHOD glPointParameterfv_3(l_pname, l_params, l_offset) CLASS JOGL11
        Self:f_gl11:glPointParameterfv_3( l_pname, l_params, l_offset )
    RETURN NIL

    
METHOD glPointParameterfv_2(l_pname, l_params) CLASS JOGL11
        Self:f_gl11:glPointParameterfv_2( l_pname, l_params )
    RETURN NIL

    
METHOD glTexCoordPointer_4_int_int_int_int(l_size, l_type, l_stride, l_offset) CLASS JOGL11
        Self:f_gl11:glTexCoordPointer_4( l_size, l_type, l_stride, l_offset )
    RETURN NIL

    
METHOD glTexEnvi_3(l_target, l_pname, l_param) CLASS JOGL11
        Self:f_gl11:glTexEnvi_3( l_target, l_pname, l_param )
    RETURN NIL

    
METHOD glTexEnviv_4(l_target, l_pname, l_params, l_offset) CLASS JOGL11
        Self:f_gl11:glTexEnviv_4( l_target, l_pname, l_params, l_offset )
    RETURN NIL

    
METHOD glTexEnviv_3(l_target, l_pname, l_params) CLASS JOGL11
        Self:f_gl11:glTexEnviv_3( l_target, l_pname, l_params )
    RETURN NIL

    
METHOD glTexParameterfv_4(l_target, l_pname, l_params, l_offset) CLASS JOGL11
        Self:f_gl11:glTexParameterfv_4( l_target, l_pname, l_params, l_offset )
    RETURN NIL

    
METHOD glTexParameterfv_3(l_target, l_pname, l_params) CLASS JOGL11
        Self:f_gl11:glTexParameterfv_3( l_target, l_pname, l_params )
    RETURN NIL

    
METHOD glTexParameteri_3(l_target, l_pname, l_param) CLASS JOGL11
        Self:f_gl11:glTexParameteri_3( l_target, l_pname, l_param )
    RETURN NIL

    
METHOD glTexParameteriv_4(l_target, l_pname, l_params, l_offset) CLASS JOGL11
        Self:f_gl11:glTexParameteriv_4( l_target, l_pname, l_params, l_offset )
    RETURN NIL

    
METHOD glTexParameteriv_3(l_target, l_pname, l_params) CLASS JOGL11
        Self:f_gl11:glTexParameteriv_3( l_target, l_pname, l_params )
    RETURN NIL

    
METHOD glTexParameterxv_4(l_target, l_pname, l_params, l_offset) CLASS JOGL11
        Self:f_gl11:glTexParameteriv_4( l_target, l_pname, l_params, l_offset )
    RETURN NIL

    
METHOD glVertexPointer_4_int_int_int_int(l_size, l_type, l_stride, l_offset) CLASS JOGL11
        Self:f_gl11:glVertexPointer_4( l_size, l_type, l_stride, l_offset )
    RETURN NIL


METHOD glColorPointer_4_int_int_int_Buffer(a1, a2, a3, a4) CLASS JOGL11
    RETURN __objSendMsg( ::JOGL10, "glColorPointer_4", a1, a2, a3, a4 )

METHOD glColorPointer_4(a1, a2, a3, a4) CLASS JOGL11
    IF JR_IsInt(a1) .AND. JR_IsInt(a2) .AND. JR_IsInt(a3) .AND. JR_IsInt(a4)
        RETURN ::glColorPointer_4_int_int_int_int(a1, a2, a3, a4)
    ENDIF
    IF JR_IsInt(a1) .AND. JR_IsInt(a2) .AND. JR_IsInt(a3) .AND. JR_IsA(a4, "Buffer")
        RETURN ::glColorPointer_4_int_int_int_Buffer(a1, a2, a3, a4)
    ENDIF
    RETURN ::glColorPointer_4_int_int_int_int(a1, a2, a3, a4)

METHOD glDrawElements_4_int_int_int_Buffer(a1, a2, a3, a4) CLASS JOGL11
    RETURN __objSendMsg( ::JOGL10, "glDrawElements_4", a1, a2, a3, a4 )

METHOD glDrawElements_4(a1, a2, a3, a4) CLASS JOGL11
    IF JR_IsInt(a1) .AND. JR_IsInt(a2) .AND. JR_IsInt(a3) .AND. JR_IsInt(a4)
        RETURN ::glDrawElements_4_int_int_int_int(a1, a2, a3, a4)
    ENDIF
    IF JR_IsInt(a1) .AND. JR_IsInt(a2) .AND. JR_IsInt(a3) .AND. JR_IsA(a4, "Buffer")
        RETURN ::glDrawElements_4_int_int_int_Buffer(a1, a2, a3, a4)
    ENDIF
    RETURN ::glDrawElements_4_int_int_int_int(a1, a2, a3, a4)

METHOD glNormalPointer_3_int_int_Buffer(a1, a2, a3) CLASS JOGL11
    RETURN __objSendMsg( ::JOGL10, "glNormalPointer_3", a1, a2, a3 )

METHOD glNormalPointer_3(a1, a2, a3) CLASS JOGL11
    IF JR_IsInt(a1) .AND. JR_IsInt(a2) .AND. JR_IsInt(a3)
        RETURN ::glNormalPointer_3_int_int_int(a1, a2, a3)
    ENDIF
    IF JR_IsInt(a1) .AND. JR_IsInt(a2) .AND. JR_IsA(a3, "Buffer")
        RETURN ::glNormalPointer_3_int_int_Buffer(a1, a2, a3)
    ENDIF
    RETURN ::glNormalPointer_3_int_int_int(a1, a2, a3)

METHOD glTexCoordPointer_4_int_int_int_Buffer(a1, a2, a3, a4) CLASS JOGL11
    RETURN __objSendMsg( ::JOGL10, "glTexCoordPointer_4", a1, a2, a3, a4 )

METHOD glTexCoordPointer_4(a1, a2, a3, a4) CLASS JOGL11
    IF JR_IsInt(a1) .AND. JR_IsInt(a2) .AND. JR_IsInt(a3) .AND. JR_IsInt(a4)
        RETURN ::glTexCoordPointer_4_int_int_int_int(a1, a2, a3, a4)
    ENDIF
    IF JR_IsInt(a1) .AND. JR_IsInt(a2) .AND. JR_IsInt(a3) .AND. JR_IsA(a4, "Buffer")
        RETURN ::glTexCoordPointer_4_int_int_int_Buffer(a1, a2, a3, a4)
    ENDIF
    RETURN ::glTexCoordPointer_4_int_int_int_int(a1, a2, a3, a4)

METHOD glVertexPointer_4_int_int_int_Buffer(a1, a2, a3, a4) CLASS JOGL11
    RETURN __objSendMsg( ::JOGL10, "glVertexPointer_4", a1, a2, a3, a4 )

METHOD glVertexPointer_4(a1, a2, a3, a4) CLASS JOGL11
    IF JR_IsInt(a1) .AND. JR_IsInt(a2) .AND. JR_IsInt(a3) .AND. JR_IsInt(a4)
        RETURN ::glVertexPointer_4_int_int_int_int(a1, a2, a3, a4)
    ENDIF
    IF JR_IsInt(a1) .AND. JR_IsInt(a2) .AND. JR_IsInt(a3) .AND. JR_IsA(a4, "Buffer")
        RETURN ::glVertexPointer_4_int_int_int_Buffer(a1, a2, a3, a4)
    ENDIF
    RETURN ::glVertexPointer_4_int_int_int_int(a1, a2, a3, a4)


