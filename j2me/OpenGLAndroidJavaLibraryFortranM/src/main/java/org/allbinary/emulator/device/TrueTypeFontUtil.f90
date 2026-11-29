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
! package org.allbinary.emulator.device
module TrueTypeFontUtil_m
  use JR_m
  use File_m
  use FileOutputStream_m
  use GL10_m
  use Image_m
  use Bitmap_m
  use Canvas_m
  use Paint_m
  use Rect_m
  use Typeface_m
  use ResourceUtil_m
  use BasicColor_m
  use CanvasStrings_m
  use PreResourceImageUtil_m
  use OpenGLESImage_m
  use LogUtil_m
  use PreLogUtil_m
  use CommonStrings_m
  use AndroidImageInterface_m
  use AndroidImmutableImage_m
  use TrueTypeFontUtilBase_m
  implicit none

  type, extends(TrueTypeFontUtilBase) :: TrueTypeFontUtil
    class(LogUtil), pointer :: f_logUtil => null()
    class(PreResourceImageUtil), pointer :: f_preResourceImageUtil => null()
    integer(4) :: f_realFontSize = 0
    class(OpenGLESImage), pointer :: f_fontImage => null()
  contains
    procedure :: jm_saveFontAtlasAsFile_0 => TrueTypeFontUtil_jm_saveFontAtlasAsFile_0
    procedure :: jm_getFontBitmapGL_4 => TrueTypeFontUtil_jm_getFontBitmapGL_4
    procedure :: jm_getFontWidths_2 => TrueTypeFontUtil_jm_getFontWidths_2
  end type

  class(TrueTypeFontUtil), pointer, save :: TrueTypeFontUtil_jcell_instance => null()
  logical, save :: TrueTypeFontUtil_jset_instance = .false.

contains

  function TrueTypeFontUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(TrueTypeFontUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (TrueTypeFontUtil)
      jresult => object
    end select
  end function

  function TrueTypeFontUtil_jstatic_instance() result(jresult)
    class(TrueTypeFontUtil), pointer :: jresult
    if (.not. TrueTypeFontUtil_jset_instance) then
      TrueTypeFontUtil_jset_instance = .true.
      TrueTypeFontUtil_jcell_instance => TrueTypeFontUtil_jnew_0()
    end if
    jresult => TrueTypeFontUtil_jcell_instance
  end function

  subroutine TrueTypeFontUtil_jsetstatic_instance(jvalue)
    class(TrueTypeFontUtil), target, optional :: jvalue
    TrueTypeFontUtil_jset_instance = .true.
    if (present(jvalue)) then
      TrueTypeFontUtil_jcell_instance => jvalue
    else
      TrueTypeFontUtil_jcell_instance => null()
    end if
  end subroutine

  recursive function TrueTypeFontUtil_jnew_0() result(this)
    class(TrueTypeFontUtil), pointer :: this
    allocate(this)
    this%jclass = 'TrueTypeFontUtil'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_preResourceImageUtil => PreResourceImageUtil_jm_getInstance_0()
    this%f_realFontSize = 18
    this%f_fontImage => OpenGLESImage_jstatic_NULL_OPENGL_IMAGE()
        continue ! super()
  end function

  recursive function TrueTypeFontUtil_jm_getInstance_0() result(jresult)
    class(TrueTypeFontUtil), pointer :: jresult
        jresult => TrueTypeFontUtil_jstatic_instance()
        return
  end function

  recursive subroutine TrueTypeFontUtil_jm_saveFontAtlasAsFile_0(this)
    class(TrueTypeFontUtil), target :: this
    class(CommonStrings), pointer :: j_commonStrings
    class(File), pointer :: j_file
    character(len=:), allocatable :: j_path
    class(FileOutputStream), pointer :: j_fos
    class(Bitmap), pointer :: j_bitmap
    class(Context), pointer :: jtemp1
    class(ResourceUtil), pointer :: jtemp2
    class(CanvasStrings), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_commonStrings => CommonStrings_jm_getInstance_0()
            jtemp2 => ResourceUtil_jm_getInstance_0()
            jtemp1 => jtemp2%jm_getContext_0()
            j_file => jtemp1%jm_getFilesDir_0()
            jtemp3 => CanvasStrings_jm_getInstance_0()
            j_path = (j_file%jm_getAbsolutePath_0() // jtemp3%f_FONT_ATLAS)
            call this%f_logUtil%jm_putF_3(j_path, this, j_commonStrings%f_CONSTRUCTOR)
            j_fos => FileOutputStream_jnew_1(j_path)
            associate (jstatic_N83225 => AndroidImageInterface_jcast(this%f_fontImage%f_openGLBitmap%jm_getImage_0()))
            j_bitmap => jstatic_N83225%jm_getBitmap_0()
            end associate
            associate (jstatic_N83312 => Bitmap_jstatic_CompressFormat())
            call j_bitmap%jm_compress_3(jstatic_N83312%f_PNG, 100, j_fos)
            end associate
  end subroutine

  recursive function TrueTypeFontUtil_jm_getFontBitmapGL_4(this, j_gl, j_filename, j_cellSize, j_basicColor) result(jresult)
    class(TrueTypeFontUtil), target :: this
    class(GL10), target, optional :: j_gl
    character(len=*), intent(in) :: j_filename
    integer(4), value :: j_cellSize
    class(BasicColor), target, optional :: j_basicColor
    class(Image), pointer :: jresult
    integer(4) :: j_cellsPerRow2
    integer(4) :: j_cellsPerRow3
    integer(4) :: j_cellsPerRow4
    integer(4) :: j_cellsPerRow5
    integer(4) :: j_cellsPerRow6
    integer(4) :: j_cellsPerRow7
    class(Typeface), pointer :: j_typeface
    integer(4) :: j_textureSize
    class(Bitmap), pointer :: j_bitmap
    class(Canvas), pointer :: j_canvas
    class(Paint), pointer :: j_paint
    integer(4) :: j_biggestHeight
    class(Rect), pointer :: j_bounds
    integer(4) :: j_x
    integer(4) :: j_y
    integer(4) :: j_index
    class(Image), pointer :: j_image
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        if (JR_same(this%f_fontImage, OpenGLESImage_jstatic_NULL_OPENGL_IMAGE())) then
            j_cellsPerRow2 = (this%f_CELLS_PER_ROW * 2)
            j_cellsPerRow3 = (this%f_CELLS_PER_ROW * 3)
            j_cellsPerRow4 = (this%f_CELLS_PER_ROW * 4)
            j_cellsPerRow5 = (this%f_CELLS_PER_ROW * 5)
            j_cellsPerRow6 = (this%f_CELLS_PER_ROW * 6)
            j_cellsPerRow7 = (this%f_CELLS_PER_ROW * 7)
            j_typeface => Typeface_jstatic_DEFAULT()
            j_textureSize = this%jm_getAsTextureSize_1((this%f_CELLS_PER_ROW * j_cellSize))
            associate (jstatic_N84069 => Bitmap_jstatic_Config())
            j_bitmap => Bitmap_jm_createBitmap_3(j_textureSize, j_textureSize, jstatic_N84069%f_ARGB_8888)
            end associate
            j_canvas => Canvas_jnew_1(j_bitmap)
            j_paint => Paint_jnew_0()
            call j_paint%jm_setTypeface_1(j_typeface)
            call j_paint%jm_setTextSize_1(real(this%f_realFontSize, 4))
            call j_paint%jm_setAlpha_1(j_basicColor%f_alpha)
            call j_paint%jm_setColor_1(j_basicColor%jm_intValue_0())
            j_biggestHeight = 0
            j_bounds => Rect_jnew_0()
            continue
            continue
            j_index = 0
            do while ((j_index < this%f_size))
                this%f_characterArray((0) + 1) = JR_charAt(this%f_pattern, j_index)
                call j_paint%jm_getTextBounds_4(this%f_characterArray, 0, 1, j_bounds)
                this%f__characterWidth((j_index) + 1) = j_bounds%f_right
                if (((j_bounds%f_bottom - j_bounds%f_top) > j_biggestHeight)) then
                    j_biggestHeight = (j_bounds%f_bottom - j_bounds%f_top)
                end if
                j_x = ((mod(j_index, this%f_CELLS_PER_ROW)) * j_cellSize)
                j_x = (j_x + (shifta(j_cellSize, iand(1, 31))))
                j_x = (j_x - (shifta(this%f__characterWidth((j_index) + 1), iand(1, 31))))
                j_y = 0
                if ((j_index >= this%f_CELLS_PER_ROW)) then
                    j_y = (j_y + j_cellSize)
                end if
                if ((j_index >= j_cellsPerRow2)) then
                    j_y = (j_y + j_cellSize)
                end if
                if ((j_index >= j_cellsPerRow3)) then
                    j_y = (j_y + j_cellSize)
                end if
                if ((j_index >= j_cellsPerRow4)) then
                    j_y = (j_y + j_cellSize)
                end if
                if ((j_index >= j_cellsPerRow5)) then
                    j_y = (j_y + j_cellSize)
                end if
                if ((j_index >= j_cellsPerRow6)) then
                    j_y = (j_y + j_cellSize)
                end if
                if ((j_index >= j_cellsPerRow7)) then
                    j_y = (j_y + j_cellSize)
                end if
                j_y = (j_y + j_cellSize)
                j_y = (j_y - (shifta(j_cellSize, iand(2, 31))))
                call j_canvas%jm_drawText_6(this%f_characterArray, 0, 1, (real(j_x, 4) - 3.0), (real(j_y, 4) - 6.0), j_paint)
                j_index = j_index + 1
            end do
            call j_canvas%jm_save_0()
            j_image => AndroidImmutableImage_jm_create_1(j_bitmap)
            this%f_fontImage => OpenGLESImage_jcast(this%f_preResourceImageUtil%jm_encapsulate_1(j_image))
            jresult => this%f_fontImage
            return
        else
            jresult => this%f_fontImage
            return
        end if
  end function

  recursive function TrueTypeFontUtil_jm_getFontWidths_2(this, j_filename, j_fontSize) result(jresult)
    class(TrueTypeFontUtil), target :: this
    character(len=*), intent(in) :: j_filename
    integer(4), value :: j_fontSize
    integer(4), allocatable :: jresult(:)
    class(Typeface), pointer :: j_typeface
    class(Paint), pointer :: j_paint
    class(Rect), pointer :: j_bounds
    integer(4) :: j_index
    logical :: jsc_N86303
    logical :: jsc_N86307
    logical :: jsc_N86311
    logical :: jsc_N86315
    logical :: jsc_N86319
    logical :: jsc_N86499
    logical :: jsc_N86503
    logical :: jsc_N86507
    logical :: jsc_N86660
    logical :: jsc_N86664
    logical :: jsc_N86668
    logical :: jsc_N86790
    logical :: jsc_N87433
    logical :: jsc_N87437
    logical :: jsc_N87441
    logical :: jsc_N87445
    logical :: jsc_N87449
    logical :: jsc_N87453
    logical :: jsc_N87662
    logical :: jsc_N87666
    logical :: jsc_N87670
    logical :: jsc_N87792
    logical :: jsc_N87796
    logical :: jsc_N87800
    logical :: jsc_N87804
    logical :: jsc_N87808
    logical :: jsc_N87988
    logical :: jsc_N87992
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_typeface => Typeface_jstatic_DEFAULT()
        j_paint => Paint_jnew_0()
        call j_paint%jm_setTypeface_1(j_typeface)
        call j_paint%jm_setTextSize_1(real(j_fontSize, 4))
        call j_paint%jm_setARGB_4(255, 255, 255, 255)
        j_bounds => Rect_jnew_0()
        j_index = 0
        do while ((j_index < this%f_size))
            this%f_characterArray((0) + 1) = JR_charAt(this%f_pattern, j_index)
            call j_paint%jm_getTextBounds_4(this%f_characterArray, 0, 1, j_bounds)
            if ((j_index < this%f_lastCapIndex)) then
                if ((this%f_characterArray((0) + 1) == iachar('1'))) then
                    this%f__characterWidth((j_index) + 1) = (j_bounds%f_right + 3)
                else
                    jsc_N87453 = (this%f_characterArray((0) + 1) == iachar('J'))
                if (.not. jsc_N87453) then
                    jsc_N87453 = (this%f_characterArray((0) + 1) == iachar('V'))
                end if
                jsc_N87449 = jsc_N87453
                if (.not. jsc_N87449) then
                    jsc_N87449 = (this%f_characterArray((0) + 1) == iachar('2'))
                end if
                jsc_N87445 = jsc_N87449
                if (.not. jsc_N87445) then
                    jsc_N87445 = (this%f_characterArray((0) + 1) == iachar('9'))
                end if
                jsc_N87441 = jsc_N87445
                if (.not. jsc_N87441) then
                    jsc_N87441 = (this%f_characterArray((0) + 1) == iachar('I'))
                end if
                jsc_N87437 = jsc_N87441
                if (.not. jsc_N87437) then
                    jsc_N87437 = (this%f_characterArray((0) + 1) == iachar('N'))
                end if
                jsc_N87433 = jsc_N87437
                if (.not. jsc_N87433) then
                    jsc_N87433 = (this%f_characterArray((0) + 1) == iachar('U'))
                end if
                if (jsc_N87433) then
                    this%f__characterWidth((j_index) + 1) = (j_bounds%f_right + 1)
                else
                    jsc_N87670 = (this%f_characterArray((0) + 1) == iachar('4'))
                if (.not. jsc_N87670) then
                    jsc_N87670 = (this%f_characterArray((0) + 1) == iachar('C'))
                end if
                jsc_N87666 = jsc_N87670
                if (.not. jsc_N87666) then
                    jsc_N87666 = (this%f_characterArray((0) + 1) == iachar('E'))
                end if
                jsc_N87662 = jsc_N87666
                if (.not. jsc_N87662) then
                    jsc_N87662 = (this%f_characterArray((0) + 1) == iachar('O'))
                end if
                if (jsc_N87662) then
                    this%f__characterWidth((j_index) + 1) = (j_bounds%f_right - 2)
                else
                    jsc_N87808 = (this%f_characterArray((0) + 1) == iachar('B'))
                if (.not. jsc_N87808) then
                    jsc_N87808 = (this%f_characterArray((0) + 1) == iachar('D'))
                end if
                jsc_N87804 = jsc_N87808
                if (.not. jsc_N87804) then
                    jsc_N87804 = (this%f_characterArray((0) + 1) == iachar('G'))
                end if
                jsc_N87800 = jsc_N87804
                if (.not. jsc_N87800) then
                    jsc_N87800 = (this%f_characterArray((0) + 1) == iachar('H'))
                end if
                jsc_N87796 = jsc_N87800
                if (.not. jsc_N87796) then
                    jsc_N87796 = (this%f_characterArray((0) + 1) == iachar('T'))
                end if
                jsc_N87792 = jsc_N87796
                if (.not. jsc_N87792) then
                    jsc_N87792 = (this%f_characterArray((0) + 1) == iachar('W'))
                end if
                if (jsc_N87792) then
                    this%f__characterWidth((j_index) + 1) = (j_bounds%f_right - 3)
                else
                    jsc_N87992 = (this%f_characterArray((0) + 1) == iachar('A'))
                if (.not. jsc_N87992) then
                    jsc_N87992 = (this%f_characterArray((0) + 1) == iachar('Q'))
                end if
                jsc_N87988 = jsc_N87992
                if (.not. jsc_N87988) then
                    jsc_N87988 = (this%f_characterArray((0) + 1) == iachar('R'))
                end if
                if (jsc_N87988) then
                    this%f__characterWidth((j_index) + 1) = (j_bounds%f_right - 5)
                else if ((this%f_characterArray((0) + 1) == iachar('M'))) then
                    this%f__characterWidth((j_index) + 1) = (j_bounds%f_right - 6)
                else if ((this%f_characterArray((0) + 1) == iachar('m'))) then
                    this%f__characterWidth((j_index) + 1) = (j_bounds%f_right - 8)
                else
                    this%f__characterWidth((j_index) + 1) = j_bounds%f_right
                end if
                end if
                end if
                end if
                end if
            else
                if ((this%f_characterArray((0) + 1) == iachar(' '))) then
                    this%f__characterWidth((j_index) + 1) = (j_bounds%f_right + 10)
                else
                    jsc_N86319 = (this%f_characterArray((0) + 1) == iachar('l'))
                if (.not. jsc_N86319) then
                    jsc_N86319 = (this%f_characterArray((0) + 1) == iachar('i'))
                end if
                jsc_N86315 = jsc_N86319
                if (.not. jsc_N86315) then
                    jsc_N86315 = (this%f_characterArray((0) + 1) == iachar('j'))
                end if
                jsc_N86311 = jsc_N86315
                if (.not. jsc_N86311) then
                    jsc_N86311 = (this%f_characterArray((0) + 1) == iachar('.'))
                end if
                jsc_N86307 = jsc_N86311
                if (.not. jsc_N86307) then
                    jsc_N86307 = (this%f_characterArray((0) + 1) == iachar('!'))
                end if
                jsc_N86303 = jsc_N86307
                if (.not. jsc_N86303) then
                    jsc_N86303 = (this%f_characterArray((0) + 1) == iachar('|'))
                end if
                if (jsc_N86303) then
                    this%f__characterWidth((j_index) + 1) = (j_bounds%f_right + 6)
                else
                    jsc_N86507 = (this%f_characterArray((0) + 1) == iachar('f'))
                if (.not. jsc_N86507) then
                    jsc_N86507 = (this%f_characterArray((0) + 1) == iachar('t'))
                end if
                jsc_N86503 = jsc_N86507
                if (.not. jsc_N86503) then
                    jsc_N86503 = (this%f_characterArray((0) + 1) == iachar('u'))
                end if
                jsc_N86499 = jsc_N86503
                if (.not. jsc_N86499) then
                    jsc_N86499 = (this%f_characterArray((0) + 1) == iachar('v'))
                end if
                if (jsc_N86499) then
                    this%f__characterWidth((j_index) + 1) = (j_bounds%f_right + 1)
                else if ((this%f_characterArray((0) + 1) == iachar('r'))) then
                    this%f__characterWidth((j_index) + 1) = (j_bounds%f_right + 2)
                else
                    jsc_N86668 = (this%f_characterArray((0) + 1) == iachar('a'))
                if (.not. jsc_N86668) then
                    jsc_N86668 = (this%f_characterArray((0) + 1) == iachar('b'))
                end if
                jsc_N86664 = jsc_N86668
                if (.not. jsc_N86664) then
                    jsc_N86664 = (this%f_characterArray((0) + 1) == iachar('g'))
                end if
                jsc_N86660 = jsc_N86664
                if (.not. jsc_N86660) then
                    jsc_N86660 = (this%f_characterArray((0) + 1) == iachar('u'))
                end if
                if (jsc_N86660) then
                    this%f__characterWidth((j_index) + 1) = (j_bounds%f_right - 1)
                else
                    jsc_N86790 = (this%f_characterArray((0) + 1) == iachar('o'))
                if (.not. jsc_N86790) then
                    jsc_N86790 = (this%f_characterArray((0) + 1) == iachar('e'))
                end if
                if (jsc_N86790) then
                    this%f__characterWidth((j_index) + 1) = (j_bounds%f_right - 2)
                else if ((this%f_characterArray((0) + 1) == iachar('m'))) then
                    this%f__characterWidth((j_index) + 1) = (j_bounds%f_right - 7)
                else
                    this%f__characterWidth((j_index) + 1) = j_bounds%f_right
                end if
                end if
                end if
                end if
                end if
            end if
            j_index = j_index + 1
        end do
        this%f__characterWidth((0) + 1) = ((shifta(j_fontSize, iand(1, 31))) - 2)
        jresult = this%f__characterWidth
        return
  end function
end module TrueTypeFontUtil_m

function TrueTypeFontUtil_jnew_0_jext() result(this)
  use TrueTypeFontUtil_m, only: JObject, TrueTypeFontUtil_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => TrueTypeFontUtil_jnew_0()
end function

