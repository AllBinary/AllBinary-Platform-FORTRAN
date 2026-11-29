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
! package org.allbinary.animation.image
module AllBinaryHTMLImageRotationAnimation_m
  use JR_m
  use Graphics_m
  use Image_m
  use AnimationBehavior_m
  use AngleInfo_m
  use BasicColor_m
  use ImageCopyUtil_m
  use ImageModifierUtil_m
  use ImageRotationUtil_m
  use PlaynMutableImage_m
  use Canvas_m
  use ImageImpl_m
  use PlayN_m
  use HtmlGraphics_m
  use HtmlImage_m
  use ImageBaseRotationAnimation_m
  use AlphaBaseProcessor_m
  use AlphaProcessor_m
  implicit none

  type, extends(ImageBaseRotationAnimation) :: AllBinaryHTMLImageRotationAnimation
    class(ImageRotationUtil), pointer :: f_imageRotationUtil => null()
    class(ImageModifierUtil), pointer :: f_imageModifierUtil => null()
    class(Image), pointer :: f_originalImage => null()
    type(JRef), allocatable :: f_twoImages(:)
    type(JRef), allocatable :: f_canvasSurfaceArray(:)
    class(Image), pointer :: f_imageToShow => null()
    integer(4) :: f_bufferedImageIndex = 0
    class(AlphaBaseProcessor), pointer :: f_alphaProcessor => null()
  contains
    procedure :: jm_getCanvasSurface_1 => AllBinaryHTMLImageRotationAnimation_jm_getCanvasSurface_1
    procedure :: jm_setBasicColorP_1 => AllBinaryHTMLImageRotationAnimation_jm_setBasicColorP_1
    procedure :: jm_setAlpha_1 => AllBinaryHTMLImageRotationAnimation_jm_setAlpha_1
    procedure :: jm_nextRotation_0 => AllBinaryHTMLImageRotationAnimation_jm_nextRotation_0
    procedure :: jm_previousRotation_0 => AllBinaryHTMLImageRotationAnimation_jm_previousRotation_0
    procedure :: jm_updateImage_0 => AllBinaryHTMLImageRotationAnimation_jm_updateImage_0
    procedure :: jm_setFrame_1 => AllBinaryHTMLImageRotationAnimation_jm_setFrame_1
    procedure :: jm_swap_0 => AllBinaryHTMLImageRotationAnimation_jm_swap_0
    procedure :: jm_paintXY_3 => AllBinaryHTMLImageRotationAnimation_jm_paintXY_3
  end type


contains

  function AllBinaryHTMLImageRotationAnimation_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AllBinaryHTMLImageRotationAnimation), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AllBinaryHTMLImageRotationAnimation)
      jresult => object
    end select
  end function

  recursive function AllBinaryHTMLImageRotationAnimation_jnew_5(j_originalImage, j_image, j_angleInfo, j_totalAngle, j_animationBehavior) result(this)
    class(Image), target, optional :: j_originalImage
    class(Image), target, optional :: j_image
    class(AngleInfo), target, optional :: j_angleInfo
    integer(4), value :: j_totalAngle
    class(AnimationBehavior), target, optional :: j_animationBehavior
    class(AllBinaryHTMLImageRotationAnimation), pointer :: this
    class(ImageCopyUtil), pointer :: jtemp1
    allocate(this)
    this%jclass = 'AllBinaryHTMLImageRotationAnimation'
    this%f_imageRotationUtil => ImageRotationUtil_jm_getInstance_0()
    this%f_imageModifierUtil => ImageModifierUtil_jm_getInstanceOrCreate_0()
    
    this%f_twoImages = JR_newRefArray(2)
    this%f_canvasSurfaceArray = JR_newRefArray(2)
    
    
    this%f_alphaProcessor => AlphaBaseProcessor_jm_getInstance_0()
        continue ! super()
        this%f_originalImage => j_originalImage
        this%f_imageToShow => j_image
        this%f_twoImages((0) + 1)%v => j_image
        jtemp1 => ImageCopyUtil_jm_getInstance_0()
        this%f_twoImages((1) + 1)%v => jtemp1%jm_createImage_1(j_image)
        this%f_canvasSurfaceArray((0) + 1)%v => this%jm_getCanvasSurface_1(Image_jcast(this%f_twoImages((0) + 1)%v))
        this%f_canvasSurfaceArray((1) + 1)%v => this%jm_getCanvasSurface_1(Image_jcast(this%f_twoImages((1) + 1)%v))
  end function

  recursive function AllBinaryHTMLImageRotationAnimation_jm_getCanvasSurface_1(this, j_image) result(jresult)
    class(AllBinaryHTMLImageRotationAnimation), target :: this
    class(Image), target, optional :: j_image
    class(Canvas), pointer :: jresult
    class(PlaynMutableImage), pointer :: j_htmlImage
    class(ImageImpl), pointer :: j_canvasImage
    class(PlayN), pointer :: j_playN
    class(HtmlGraphics), pointer :: j_htmlGraphics
    class(Canvas), pointer :: j_canvas
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_htmlImage => PlaynMutableImage_jcast(j_image)
        j_canvasImage => ImageImpl_jcast(j_htmlImage%jm_getImage_0())
        j_playN => PlayN_jm_getInstance_0()
        j_htmlGraphics => HtmlGraphics_jcast(j_playN%jm_graphics_0())
        j_canvas => j_htmlGraphics%jm_get_1(HtmlImage_jcast(j_canvasImage))
        call j_canvas%jm_translate_2((this%f_originalImage%jm_getWidth_0() / 2), (this%f_originalImage%jm_getHeight_0() / 2))
        jresult => j_canvas
        return
  end function

  recursive subroutine AllBinaryHTMLImageRotationAnimation_jm_setBasicColorP_1(this, j_basicColor)
    class(AllBinaryHTMLImageRotationAnimation), target :: this
    class(BasicColor), target, optional :: j_basicColor
    logical :: j_changed
    class(BasicColor), pointer :: jtemp2
    logical :: jsc_N80247
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_changed = .false.
        jsc_N80247 = (.not. associated(this%jm_getBasicColorP_0()))
        if (.not. jsc_N80247) then
            jtemp2 => this%jm_getBasicColorP_0()
            jsc_N80247 = (jtemp2%jm_intValue_0() /= j_basicColor%jm_intValue_0())
        end if
        if (jsc_N80247) then
            j_changed = .true.
        end if
        call this%ImageBaseRotationAnimation%jm_setBasicColorP_1(j_basicColor)
        if (j_changed) then
            call this%jm_updateImage_0()
        end if
  end subroutine

  recursive subroutine AllBinaryHTMLImageRotationAnimation_jm_setAlpha_1(this, j_alpha)
    class(AllBinaryHTMLImageRotationAnimation), target :: this
    integer(4), value :: j_alpha
    logical :: j_changed
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_changed = .false.
        if ((this%f_alphaP /= j_alpha)) then
            j_changed = .true.
        end if
        call this%ImageBaseRotationAnimation%jm_setAlpha_1(j_alpha)
        if (j_changed) then
            this%f_alphaProcessor => AlphaProcessor_jm_getInstance_0()
            call this%jm_updateImage_0()
        end if
  end subroutine

  recursive subroutine AllBinaryHTMLImageRotationAnimation_jm_nextRotation_0(this)
    class(AllBinaryHTMLImageRotationAnimation), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%ImageBaseRotationAnimation%jm_nextRotation_0()
        call this%jm_updateImage_0()
  end subroutine

  recursive subroutine AllBinaryHTMLImageRotationAnimation_jm_previousRotation_0(this)
    class(AllBinaryHTMLImageRotationAnimation), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%ImageBaseRotationAnimation%jm_previousRotation_0()
        call this%jm_updateImage_0()
  end subroutine

  recursive subroutine AllBinaryHTMLImageRotationAnimation_jm_updateImage_0(this)
    class(AllBinaryHTMLImageRotationAnimation), target :: this
    class(Canvas), pointer :: j_canvasSurface
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_canvasSurface => Canvas_jcast(this%f_canvasSurfaceArray((this%f_bufferedImageIndex) + 1)%v)
        call j_canvasSurface%jm_save_0()
        jdiscardRef => this%f_imageRotationUtil%jm_rotateImageCanvasSurfaceClear_4(this%f_originalImage, Image_jcast(this%f_twoImages((this%f_bufferedImageIndex) + 1)%v), j_canvasSurface, (this%f_angleInfo%jm_getAngle_0() + 90))
        call this%f_alphaProcessor%jm_setAlpha_4(this%f_imageModifierUtil, this%f_originalImage, Image_jcast(this%f_twoImages((this%f_bufferedImageIndex) + 1)%v), this%f_alphaP)
        call this%f_imageRotationUtil%jm_drawImage_3(this%f_originalImage, this%f_imageToShow, j_canvasSurface)
        call j_canvasSurface%jm_restore_0()
        call this%jm_swap_0()
  end subroutine

  recursive subroutine AllBinaryHTMLImageRotationAnimation_jm_setFrame_1(this, j_index)
    class(AllBinaryHTMLImageRotationAnimation), target :: this
    integer(4), value :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%ImageBaseRotationAnimation%jm_setFrame_1(j_index)
        call this%jm_updateImage_0()
  end subroutine

  recursive subroutine AllBinaryHTMLImageRotationAnimation_jm_swap_0(this)
    class(AllBinaryHTMLImageRotationAnimation), target :: this
        this%f_imageToShow => Image_jcast(this%f_twoImages((this%f_bufferedImageIndex) + 1)%v)
        if ((this%f_bufferedImageIndex == 0)) then
            this%f_bufferedImageIndex = 1
        else
            this%f_bufferedImageIndex = 0
        end if
  end subroutine

  recursive subroutine AllBinaryHTMLImageRotationAnimation_jm_paintXY_3(this, j_graphics, j_x, j_y)
    class(AllBinaryHTMLImageRotationAnimation), target :: this
    class(Graphics), target, optional :: j_graphics
    integer(4), value :: j_x
    integer(4), value :: j_y
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call j_graphics%jm_drawImage_4(this%f_imageToShow, j_x, j_y, this%f_anchor)
  end subroutine
end module AllBinaryHTMLImageRotationAnimation_m

