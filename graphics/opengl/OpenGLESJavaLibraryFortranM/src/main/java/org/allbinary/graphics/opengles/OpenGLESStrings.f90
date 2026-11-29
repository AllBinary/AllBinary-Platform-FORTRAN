!
! AllBinary Open License Version 1
! Copyright (c) 2011 AllBinary
! 
! By agreeing to this license you and any business entity you represent are
! legally bound to the AllBinary Open License Version 1 legal agreement.
! 
! You may obtain the AllBinary Open License Version 1 legal agreement from
! AllBinary or the root directory of AllBinary's AllBinary Platform repository.
! 
! Created By: Travis Berthelot
!   
! Generated Code Do Not Modify
! package org.allbinary.graphics.opengles
module OpenGLESStrings_m
  use JR_m
  use GL10_m
  use Graphics_m
  implicit none

  type, extends(JObject) :: OpenGLESStrings
  contains
    procedure :: jm_set_1 => OpenGLESStrings_jm_set_1
    procedure :: jm_initFont_3 => OpenGLESStrings_jm_initFont_3
    procedure :: jm_update_3 => OpenGLESStrings_jm_update_3
    procedure :: jm_drawChar_6 => OpenGLESStrings_jm_drawChar_6
    procedure :: jm_drawChars_8 => OpenGLESStrings_jm_drawChars_8
    procedure :: jm_drawString_6 => OpenGLESStrings_jm_drawString_6
    procedure :: jm_drawSubstring_8 => OpenGLESStrings_jm_drawSubstring_8
    procedure :: jm_charWidth_1 => OpenGLESStrings_jm_charWidth_1
    procedure :: jm_charsWidth_3 => OpenGLESStrings_jm_charsWidth_3
    procedure :: jm_stringWidth_1 => OpenGLESStrings_jm_stringWidth_1
    procedure :: jm_stringWidth_3 => OpenGLESStrings_jm_stringWidth_3
  end type


contains

  function OpenGLESStrings_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(OpenGLESStrings), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (OpenGLESStrings)
      jresult => object
    end select
  end function

  function OpenGLESStrings_jnew_0() result(this)
    class(OpenGLESStrings), pointer :: this
    allocate(this)
    this%jclass = 'OpenGLESStrings'
  end function

  recursive subroutine OpenGLESStrings_jm_set_1(this, j_gl)
    class(OpenGLESStrings), target :: this
    class(GL10), target, optional :: j_gl
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end subroutine

  recursive subroutine OpenGLESStrings_jm_initFont_3(this, j_gl, j_width, j_height)
    class(OpenGLESStrings), target :: this
    class(GL10), target, optional :: j_gl
    integer(4), value :: j_width
    integer(4), value :: j_height
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end subroutine

  recursive subroutine OpenGLESStrings_jm_update_3(this, j_gl, j_width, j_height)
    class(OpenGLESStrings), target :: this
    class(GL10), target, optional :: j_gl
    integer(4), value :: j_width
    integer(4), value :: j_height
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end subroutine

  recursive subroutine OpenGLESStrings_jm_drawChar_6(this, j_gl, j_graphics, j_character, j_x, j_y, j_anchor)
    class(OpenGLESStrings), target :: this
    class(GL10), target, optional :: j_gl
    class(Graphics), target, optional :: j_graphics
    integer(4), value :: j_character
    integer(4), value :: j_x
    integer(4), value :: j_y
    integer(4), value :: j_anchor
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end subroutine

  recursive subroutine OpenGLESStrings_jm_drawChars_8(this, j_gl, j_graphics, j_data, j_offset, j_length, j_x, j_y, j_anchor)
    class(OpenGLESStrings), target :: this
    class(GL10), target, optional :: j_gl
    class(Graphics), target, optional :: j_graphics
    integer(4) :: j_data(:)
    integer(4), value :: j_offset
    integer(4), value :: j_length
    integer(4), value :: j_x
    integer(4), value :: j_y
    integer(4), value :: j_anchor
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end subroutine

  recursive subroutine OpenGLESStrings_jm_drawString_6(this, j_gl, j_graphics, j_string, j_x, j_y, j_anchor)
    class(OpenGLESStrings), target :: this
    class(GL10), target, optional :: j_gl
    class(Graphics), target, optional :: j_graphics
    character(len=*), intent(in) :: j_string
    integer(4), value :: j_x
    integer(4), value :: j_y
    integer(4), value :: j_anchor
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end subroutine

  recursive subroutine OpenGLESStrings_jm_drawSubstring_8(this, j_gl, j_graphics, j_string, j_offset, j_len, j_x, j_y, j_anchor)
    class(OpenGLESStrings), target :: this
    class(GL10), target, optional :: j_gl
    class(Graphics), target, optional :: j_graphics
    character(len=*), intent(in) :: j_string
    integer(4), value :: j_offset
    integer(4), value :: j_len
    integer(4), value :: j_x
    integer(4), value :: j_y
    integer(4), value :: j_anchor
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end subroutine

  recursive function OpenGLESStrings_jm_charWidth_1(this, j_ch) result(jresult)
    class(OpenGLESStrings), target :: this
    integer(4), value :: j_ch
    integer(4) :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function OpenGLESStrings_jm_charsWidth_3(this, j_ch, j_offset, j_length) result(jresult)
    class(OpenGLESStrings), target :: this
    integer(4) :: j_ch(:)
    integer(4), value :: j_offset
    integer(4), value :: j_length
    integer(4) :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function OpenGLESStrings_jm_stringWidth_1(this, j_string) result(jresult)
    class(OpenGLESStrings), target :: this
    character(len=*), intent(in) :: j_string
    integer(4) :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function OpenGLESStrings_jm_stringWidth_3(this, j_string, j_offset, j_len) result(jresult)
    class(OpenGLESStrings), target :: this
    character(len=*), intent(in) :: j_string
    integer(4), value :: j_offset
    integer(4), value :: j_len
    integer(4) :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function
end module OpenGLESStrings_m

