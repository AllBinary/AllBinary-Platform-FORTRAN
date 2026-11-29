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
  use GL10_m
  use Graphics_m
  use Image_m
  use SWT_m
  use ImageData_m
  use ImageLoader_m
  use PaletteData_m
  use AvianUtil_m
  use ResourceUtil_m
  use PointFactory_m
  use Rectangle_m
  use BasicColor_m
  use BasicColorFactory_m
  use CanvasStrings_m
  use OpenGLCapabilities_m
  use PreResourceImageUtil_m
  use OpenGLESImage_m
  use PreLogUtil_m
  use CommonSeps_m
  use CommonStrings_m
  use TrueTypeFontUtilBase_m
  use GPoint_m
  implicit none

  type, extends(TrueTypeFontUtilBase) :: TrueTypeFontUtil
    class(PreResourceImageUtil), pointer :: f_preResourceImageUtil => null()
    real(4), allocatable :: f_widthFloatArray(:)
    class(OpenGLESImage), pointer :: f_fontImage => null()
    real(4) :: f_widthScale = 0.0
  contains
    procedure :: jm_getFontBitmapGL_4 => TrueTypeFontUtil_jm_getFontBitmapGL_4
    procedure :: jm_saveFontAtlasAsFile_0 => TrueTypeFontUtil_jm_saveFontAtlasAsFile_0
    procedure :: jm_getFontBitmap_3 => TrueTypeFontUtil_jm_getFontBitmap_3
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
    this%f_preResourceImageUtil => PreResourceImageUtil_jm_getInstance_0()
    
    this%f_fontImage => OpenGLESImage_jstatic_NULL_OPENGL_IMAGE()
    
        continue ! super()
        if (AvianUtil_jm_isAvian_0()) then
            this%f_widthFloatArray = [real(4) :: 1504.0, 967.0, 527.0, 961.0, 957.0, 1087.0, 920.0, 954.0, 973.0, 961.0, 955.0, 1296.0, 1013.0, 1106.0, 1167.0, 815.0, 815.0, 1216.0, 1110.0, 170.0, 520.0, 1056.0, 815.0, 1448.0, 1142.0, 1345.0, 927.0, 1345.0, 1030.0, 920.0, 1096.0, 1119.0, 1219.0, 1841.0, 1166.0, 1147.0, 1005.0, 879.0, 965.0, 792.0, 964.0, 927.0, 753.0, 1034.0, 916.0, 196.0, 469.0, 877.0, 166.0, 1563.0, 916.0, 1007.0, 965.0, 964.0, 631.0, 777.0, 649.0, 917.0, 1026.0, 1548.0, 993.0, 1028.0, 795.0, 241.0, 798.0, 241.0, 905.0, 1477.0, 393.0, 961.0, 961.0, 961.0, 961.0, 555.0, 1029.0, 1010.0, 1378.0, 952.0, 952.0, 952.0, 952.0, 463.0, 463.0, 926.0, 961.0, 491.0, 930.0, 457.0, 457.0, 644.0, 643.0, 326.0, 186.0, 1219.0, 241.0, 1599.0, 961.0, 302.0, 711.0, 961.0, 961.0, 710.0, 141.0, 1504.0, 1504.0, 1504.0, 1504.0, 1504.0, 1504.0, 1504.0, 1504.0]
        else
            this%f_widthFloatArray = [real(4) :: 1504.0, 967.0, 527.0, 961.0, 957.0, 1087.0, 920.0, 954.0, 973.0, 961.0, 955.0, 1296.0, 1013.0, 1106.0, 1167.0, 815.0, 815.0, 1216.0, 1110.0, 170.0, 520.0, 1056.0, 815.0, 1448.0, 1142.0, 1345.0, 927.0, 1345.0, 1030.0, 920.0, 1096.0, 1119.0, 1219.0, 1841.0, 1166.0, 1147.0, 1005.0, 879.0, 965.0, 792.0, 964.0, 927.0, 753.0, 1034.0, 916.0, 196.0, 469.0, 877.0, 166.0, 1563.0, 916.0, 1007.0, 965.0, 964.0, 631.0, 777.0, 649.0, 917.0, 1026.0, 1548.0, 993.0, 1028.0, 795.0, 241.0, 798.0, 241.0, 905.0, 1477.0, 393.0, 961.0, 555.0, 1029.0, 1010.0, 1378.0, 952.0, 463.0, 463.0, 926.0, 961.0, 491.0, 930.0, 457.0, 457.0, 644.0, 643.0, 326.0, 186.0, 1219.0, 241.0, 1599.0, 961.0, 302.0, 711.0, 961.0, 961.0, 710.0, 141.0, 1504.0, 1504.0]
        end if
        this%f_widthScale = merge(1.2, 1.0, ((this%f_scale == 2)))
  end function

  recursive function TrueTypeFontUtil_jm_getInstance_0() result(jresult)
    class(TrueTypeFontUtil), pointer :: jresult
        jresult => TrueTypeFontUtil_jstatic_instance()
        return
  end function

  recursive function TrueTypeFontUtil_jm_getFontBitmapGL_4(this, j_gl, j_filename, j_cellSize, j_basicColor) result(jresult)
    class(TrueTypeFontUtil), target :: this
    class(GL10), target, optional :: j_gl
    character(len=*), intent(in) :: j_filename
    integer(4), value :: j_cellSize
    class(BasicColor), target, optional :: j_basicColor
    class(Image), pointer :: jresult
    class(CanvasStrings), pointer :: j_canvasStrings
    class(OpenGLCapabilities), pointer :: j_openGLCapabilities
    character(len=:), allocatable :: j_FONT_ATLAS_512
    class(Image), pointer :: j_image
    character(len=:), allocatable :: j_FONT_ATLAS_1024
    class(CommonStrings), pointer :: j_commonStrings
    class(ResourceUtil), pointer :: jtemp1
    class(ResourceUtil), pointer :: jtemp2
    class(ResourceUtil), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            if (JR_same(this%f_fontImage, OpenGLESImage_jstatic_NULL_OPENGL_IMAGE())) then
                j_canvasStrings => CanvasStrings_jm_getInstance_0()
                j_openGLCapabilities => OpenGLCapabilities_jm_getInstance_0()
                if ((j_openGLCapabilities%jm_isTextureSizeValid_1(1024) .and. (this%f_scale == 2))) then
                    j_FONT_ATLAS_1024 = '/font_1024.png'
                    jtemp3 => ResourceUtil_jm_getInstance_0()
                    j_image => Image_jm_createImageFromInputStream_1(jtemp3%jm_getResourceAsStream_1(j_FONT_ATLAS_1024))
                    call j_image%jm_setName_1(j_canvasStrings%f_FONT_ATLAS)
                    this%f_fontImage => OpenGLESImage_jcast(this%f_preResourceImageUtil%jm_encapsulate_1(j_image))
                else if (j_openGLCapabilities%jm_isTextureSizeValid_1(512)) then
                    j_FONT_ATLAS_512 = '/font_512.png'
                    jtemp2 => ResourceUtil_jm_getInstance_0()
                    j_image => Image_jm_createImageFromInputStream_1(jtemp2%jm_getResourceAsStream_1(j_FONT_ATLAS_512))
                    call j_image%jm_setName_1(j_canvasStrings%f_FONT_ATLAS)
                    this%f_fontImage => OpenGLESImage_jcast(this%f_preResourceImageUtil%jm_encapsulate_1(j_image))
                else
                    j_FONT_ATLAS_512 = '/font_512.png'
                    jtemp1 => ResourceUtil_jm_getInstance_0()
                    j_image => Image_jm_createImageFromInputStream_1(jtemp1%jm_getResourceAsStream_1(j_FONT_ATLAS_512))
                    call j_image%jm_setName_1(j_canvasStrings%f_FONT_ATLAS)
                    this%f_fontImage => OpenGLESImage_jcast(this%f_preResourceImageUtil%jm_encapsulate_1(j_image))
                end if
                jresult => this%f_fontImage
                return
            else
                jresult => this%f_fontImage
                return
            end if
  end function

  recursive subroutine TrueTypeFontUtil_jm_saveFontAtlasAsFile_0(this)
    class(TrueTypeFontUtil), target :: this
    class(Image), pointer :: j_image
    class(ImageLoader), pointer :: j_imageLoader
    integer(4) :: j_width
    integer(4) :: j_height
    integer(4), allocatable :: j_pixels(:)
    class(ImageData), pointer :: j_imageData
    integer(4) :: j_index
    integer(4) :: j_row
    class(BasicColorFactory), pointer :: jtemp4
    class(CommonSeps), pointer :: jtemp5
    class(CanvasStrings), pointer :: jtemp6
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp4 => BasicColorFactory_jm_getInstance_0()
        j_image => this%jm_getFontBitmap_3(null(), this%f_cellSize, jtemp4%f_WHITE)
        j_imageLoader => ImageLoader_jnew_0()
        j_width = j_image%jm_getWidth_0()
        j_height = j_image%jm_getHeight_0()
        j_pixels = JR_newIntArray((j_width * j_height))
        call j_image%jm_getRGB_7(j_pixels, 0, j_width, 0, 0, j_width, j_height)
        j_imageData => ImageData_jnew_4(j_width, j_height, 32, PaletteData_jnew_3(int(z'FF0000', 4), int(z'FF00', 4), int(z'FF', 4)))
        j_index = 0
        do while ((j_index < size(j_pixels, 1)))
            j_pixels((j_index) + 1) = iand(j_pixels((j_index) + 1), int(z'FFFFFF', 4))
            j_index = j_index + 1
        end do
        j_row = 0
        do while ((j_row < j_height))
            call j_imageData%jm_setPixels_5(0, j_row, j_width, j_pixels, (j_row * j_width))
            j_row = j_row + 1
        end do
        j_imageData%f_transparentPixel = j_imageData%jm_getPixel_2(0, 0)
        j_imageLoader%f_data = [JRef :: JRef(j_imageData)]
        jtemp5 => CommonSeps_jm_getInstance_0()
        jtemp6 => CanvasStrings_jm_getInstance_0()
        call j_imageLoader%jm_save_2((jtemp5%f_PERIOD // jtemp6%f_FONT_ATLAS), SWT_jstatic_IMAGE_PNG())
  end subroutine

  recursive function TrueTypeFontUtil_jm_getFontBitmap_3(this, j_filename, j_cellSize, j_basicColor) result(jresult)
    class(TrueTypeFontUtil), target :: this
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
    class(Image), pointer :: j_image
    class(Graphics), pointer :: j_graphics
    integer(4) :: j_biggestHeight
    class(Rectangle), pointer :: j_bounds
    integer(4) :: j_x
    integer(4) :: j_y
    integer(4) :: j_index
    class(PointFactory), pointer :: jtemp7
    class(GPoint), pointer :: jtemp8
    class(GPoint), pointer :: jtemp9
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_cellsPerRow2 = (this%f_CELLS_PER_ROW * 2)
        j_cellsPerRow3 = (this%f_CELLS_PER_ROW * 3)
        j_cellsPerRow4 = (this%f_CELLS_PER_ROW * 4)
        j_cellsPerRow5 = (this%f_CELLS_PER_ROW * 5)
        j_cellsPerRow6 = (this%f_CELLS_PER_ROW * 6)
        j_cellsPerRow7 = (this%f_CELLS_PER_ROW * 7)
        j_image => Image_jm_createImageWH_2(this%f_textureSize, this%f_textureSize)
        j_graphics => j_image%jm_getGraphics_0()
        call j_graphics%jm_setColor_1(j_basicColor%jm_intValue_0())
        j_biggestHeight = 0
        jtemp7 => PointFactory_jm_getInstance_0()
        j_bounds => Rectangle_jnew_3(jtemp7%jm_createXY_2(0, 0), j_cellSize, j_cellSize)
        continue
        continue
        j_index = 0
        do while ((j_index < this%f_size))
            this%f_characterArray((0) + 1) = JR_charAt(this%f_pattern, j_index)
            this%f__characterWidth((j_index) + 1) = j_bounds%jm_getMaxX_0()
            jtemp8 => j_bounds%jm_getPoint_0()
            if (((j_bounds%jm_getMaxY_0() - jtemp8%jm_getX_0()) > j_biggestHeight)) then
                jtemp9 => j_bounds%jm_getPoint_0()
            j_biggestHeight = (j_bounds%jm_getMaxY_0() - jtemp9%jm_getX_0())
            end if
            j_x = ((mod(j_index, this%f_CELLS_PER_ROW)) * j_cellSize)
            j_x = (j_x + (shifta(j_cellSize, iand(1, 31))))
            j_x = (j_x - (shifta(this%f__characterWidth((j_index) + 1), iand(1, 31))))
            j_y = (-(shifta(j_cellSize, iand(1, 31))))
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
            call j_graphics%jm_drawChar_4(this%f_characterArray((0) + 1), j_x, j_y, 0)
            j_index = j_index + 1
        end do
        jresult => j_image
        return
  end function

  recursive function TrueTypeFontUtil_jm_getFontWidths_2(this, j_filename, j_fontSize) result(jresult)
    class(TrueTypeFontUtil), target :: this
    character(len=*), intent(in) :: j_filename
    integer(4), value :: j_fontSize
    integer(4), allocatable :: jresult(:)
    class(CommonStrings), pointer :: j_commonStrings
    integer(4) :: j_shortPatternIndex
    integer(4) :: j_w
    integer(4) :: j_index
    logical :: jsc_N84401
    logical :: jsc_N84503
    logical :: jsc_N84601
    logical :: jsc_N84699
    logical :: jsc_N84862
        j_commonStrings => CommonStrings_jm_getInstance_0()
        j_index = 0
        do while ((j_index < this%f_size))
            this%f_characterArray((0) + 1) = JR_charAt(this%f_pattern, j_index)
            if ((this%f_characterArray((0) + 1) == iachar(' '))) then
                this%f__characterWidth((j_index) + 1) = ((j_fontSize / 4))
            else
                j_shortPatternIndex = JR_indexOf(this%f_shortPattern, this%f_characterArray((0) + 1))
                j_w = (JR_d2i(real(((this%f_widthFloatArray((j_shortPatternIndex) + 1) / 75.0)), 8)) + 19)
                this%f__characterWidth((j_index) + 1) = j_w
                jsc_N84401 = (this%f_characterArray((0) + 1) == iachar('.'))
                if (.not. jsc_N84401) then
                    jsc_N84401 = (this%f_characterArray((0) + 1) == iachar('1'))
                end if
                if (jsc_N84401) then
                    this%f__characterWidth((j_index) + 1) = (this%f__characterWidth((j_index) + 1) + 4)
                end if
                jsc_N84503 = (this%f_characterArray((0) + 1) >= iachar('a'))
                if (jsc_N84503) then
                    jsc_N84503 = (this%f_characterArray((0) + 1) < iachar('k'))
                end if
                if (jsc_N84503) then
                    this%f__characterWidth((j_index) + 1) = (this%f__characterWidth((j_index) + 1) - 2)
                end if
                jsc_N84601 = (this%f_characterArray((0) + 1) >= iachar('k'))
                if (jsc_N84601) then
                    jsc_N84601 = (this%f_characterArray((0) + 1) < iachar('v'))
                end if
                if (jsc_N84601) then
                    this%f__characterWidth((j_index) + 1) = (this%f__characterWidth((j_index) + 1) - 4)
                end if
                jsc_N84699 = (this%f_characterArray((0) + 1) >= iachar('v'))
                if (jsc_N84699) then
                    jsc_N84699 = (this%f_characterArray((0) + 1) < iachar('z'))
                end if
                if (jsc_N84699) then
                    this%f__characterWidth((j_index) + 1) = (this%f__characterWidth((j_index) + 1) - 8)
                end if
                if ((this%f_characterArray((0) + 1) == iachar('D'))) then
                    this%f__characterWidth((j_index) + 1) = (this%f__characterWidth((j_index) + 1) - 4)
                end if
                jsc_N84862 = (this%f_characterArray((0) + 1) >= iachar('A'))
                if (jsc_N84862) then
                    jsc_N84862 = (this%f_characterArray((0) + 1) <= iachar('Z'))
                end if
                if (jsc_N84862) then
                    this%f__characterWidth((j_index) + 1) = (this%f__characterWidth((j_index) + 1) - 2)
                end if
            end if
            this%f__characterWidth((j_index) + 1) = ((this%f__characterWidth((j_index) + 1) * this%f_widthScale))
            j_index = j_index + 1
        end do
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

