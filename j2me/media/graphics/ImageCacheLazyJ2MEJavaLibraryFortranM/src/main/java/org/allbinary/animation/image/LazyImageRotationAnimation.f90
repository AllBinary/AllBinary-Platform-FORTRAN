! 
! AllBinary Open License Version 1 
! Copyright (c) 2022 AllBinary 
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
module LazyImageRotationAnimation_m
  use JR_m
  use GL_m
  use Graphics_m
  use Image_m
  use AnimationBehavior_m
  use IndexedAnimation_m
  use NullRotationAnimationFactory_m
  use RotationAnimation_m
  use BasicColor_m
  use ImageCache_m
  use ImageCacheFactory_m
  use LogUtil_m
  use AngleFactory_m
  use AngleInfo_m
  use CommonSeps_m
  use StringMaker_m
  use ScaleProperties_m
  use CircularIndexUtil_m
  use BaseImageAnimationFactory_m
  implicit none

  type, extends(RotationAnimation) :: LazyImageRotationAnimation
    integer(4) :: f_layoutIndex = 0
    integer(4) :: f_instanceId = 0
    class(BaseImageAnimationFactory), pointer :: f_animationInterfaceFactoryInterface => null()
    class(IndexedAnimation), pointer :: f_NULL_INDEX_ANIMATION => null()
    class(IndexedAnimation), pointer :: f_animation => null()
    class(ScaleProperties), pointer :: f_scaleProperties => null()
  contains
    procedure :: jm_setRealAnimation_0 => LazyImageRotationAnimation_jm_setRealAnimation_0
    procedure :: jm_setScale_2 => LazyImageRotationAnimation_jm_setScale_2
    procedure :: jm_getAnimationBehavior_0 => LazyImageRotationAnimation_jm_getAnimationBehavior_0
    procedure :: jm_set_1 => LazyImageRotationAnimation_jm_set_1
    procedure :: jm_setAlpha_1 => LazyImageRotationAnimation_jm_setAlpha_1
    procedure :: jm_setDx_1 => LazyImageRotationAnimation_jm_setDx_1
    procedure :: jm_setDy_1 => LazyImageRotationAnimation_jm_setDy_1
    procedure :: jm_setMaxScale_2 => LazyImageRotationAnimation_jm_setMaxScale_2
    procedure :: jm_nextRotation_0 => LazyImageRotationAnimation_jm_nextRotation_0
    procedure :: jm_previousRotation_0 => LazyImageRotationAnimation_jm_previousRotation_0
    procedure :: jm_nextRotationX_0 => LazyImageRotationAnimation_jm_nextRotationX_0
    procedure :: jm_previousRotationX_0 => LazyImageRotationAnimation_jm_previousRotationX_0
    procedure :: jm_nextRotationZ_0 => LazyImageRotationAnimation_jm_nextRotationZ_0
    procedure :: jm_previousRotationZ_0 => LazyImageRotationAnimation_jm_previousRotationZ_0
    procedure :: jm_changeBasicColor_1 => LazyImageRotationAnimation_jm_changeBasicColor_1
    procedure :: jm_getBasicColorP_0 => LazyImageRotationAnimation_jm_getBasicColorP_0
    procedure :: jm_getChangeBasicColor_0 => LazyImageRotationAnimation_jm_getChangeBasicColor_0
    procedure :: jm_getChangeColor_0 => LazyImageRotationAnimation_jm_getChangeColor_0
    procedure :: jm_getColor_0 => LazyImageRotationAnimation_jm_getColor_0
    procedure :: jm_getDx_0 => LazyImageRotationAnimation_jm_getDx_0
    procedure :: jm_getDy_0 => LazyImageRotationAnimation_jm_getDy_0
    procedure :: jm_isThreed_0 => LazyImageRotationAnimation_jm_isThreed_0
    procedure :: jm_nextFrame_0 => LazyImageRotationAnimation_jm_nextFrame_0
    procedure :: jm_reset_0 => LazyImageRotationAnimation_jm_reset_0
    procedure :: jm_setFrame_1 => LazyImageRotationAnimation_jm_setFrame_1
    procedure :: jm_getFrame_0 => LazyImageRotationAnimation_jm_getFrame_0
    procedure :: jm_getAnimationSize_0 => LazyImageRotationAnimation_jm_getAnimationSize_0
    procedure :: jm_getSize_0 => LazyImageRotationAnimation_jm_getSize_0
    procedure :: jm_previousFrame_0 => LazyImageRotationAnimation_jm_previousFrame_0
    procedure :: jm_isLastFrame_0 => LazyImageRotationAnimation_jm_isLastFrame_0
    procedure :: jm_setSequence_1 => LazyImageRotationAnimation_jm_setSequence_1
    procedure :: jm_getSequence_0 => LazyImageRotationAnimation_jm_getSequence_0
    procedure :: jm_getWidth_0 => LazyImageRotationAnimation_jm_getWidth_0
    procedure :: jm_paintXY_3 => LazyImageRotationAnimation_jm_paintXY_3
    procedure :: jm_paintThreedXYZ_4 => LazyImageRotationAnimation_jm_paintThreedXYZ_4
    procedure :: jm_toString_0 => LazyImageRotationAnimation_jm_toString_0
  end type

  character(len=:), allocatable, save :: LazyImageRotationAnimation_jcell_SET_REAL_ANIMATION
  logical, save :: LazyImageRotationAnimation_jset_SET_REAL_ANIMATION = .false.

contains

  function LazyImageRotationAnimation_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(LazyImageRotationAnimation), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (LazyImageRotationAnimation)
      jresult => object
    end select
  end function

  function LazyImageRotationAnimation_jstatic_SET_REAL_ANIMATION() result(jresult)
    character(len=:), allocatable :: jresult
    if (.not. LazyImageRotationAnimation_jset_SET_REAL_ANIMATION) then
      LazyImageRotationAnimation_jset_SET_REAL_ANIMATION = .true.
      LazyImageRotationAnimation_jcell_SET_REAL_ANIMATION = 'setRealAnimation'
    end if
    jresult = LazyImageRotationAnimation_jcell_SET_REAL_ANIMATION
  end function

  subroutine LazyImageRotationAnimation_jsetstatic_SET_REAL_ANIMATION(jvalue)
    character(len=*), intent(in) :: jvalue
    LazyImageRotationAnimation_jset_SET_REAL_ANIMATION = .true.
    LazyImageRotationAnimation_jcell_SET_REAL_ANIMATION = jvalue
  end subroutine

  recursive function LazyImageRotationAnimation_jnew_5(j_layoutIndex, j_instanceId, j_scaleProperties, j_animationInterfaceFactoryInterface, j_animationBehavior) result(this)
    integer(4), value :: j_layoutIndex
    integer(4), value :: j_instanceId
    class(ScaleProperties), target, optional :: j_scaleProperties
    class(BaseImageAnimationFactory), target, optional :: j_animationInterfaceFactoryInterface
    class(AnimationBehavior), target, optional :: j_animationBehavior
    class(LazyImageRotationAnimation), pointer :: this
    class(ImageCache), pointer :: j_imageCache
    class(LogUtil), pointer :: j_logUtil
    class(AngleFactory), pointer :: jtemp1
    class(NullRotationAnimationFactory), pointer :: jtemp2
    class(AngleFactory), pointer :: jtemp3
    class(ImageCache), pointer :: jtemp4
    class(ImageCache), pointer :: jtemp5
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'LazyImageRotationAnimation'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
    
    
    
    this%f_scaleProperties => ScaleProperties_jstatic_instance()
        jtemp1 => AngleFactory_jm_getInstance_0()
        continue ! super()
        this%f_layoutIndex = j_layoutIndex
        this%f_instanceId = j_instanceId
        this%f_animationInterfaceFactoryInterface => j_animationInterfaceFactoryInterface
        j_imageCache => ImageCacheFactory_jm_getInstance_0()
        call j_imageCache%jm_add_1(this)
        this%f_scaleProperties => j_scaleProperties
        jtemp2 => NullRotationAnimationFactory_jm_getFactoryInstance_0()
        this%f_NULL_INDEX_ANIMATION => IndexedAnimation_jcast(jtemp2%jm_getInstance_1(0))
        
  type, extends(RotationAnimation) :: ActualRotationAnimation
    class(LazyImageRotationAnimation), pointer :: f_lazyImageRotationAnimation => null()
    integer(4) :: f_index = 0
  contains
    procedure :: jm_setFrame_1 => ActualRotationAnimation_jm_setFrame_1
    procedure :: jm_getFrame_0 => ActualRotationAnimation_jm_getFrame_0
    procedure :: jm_paintXY_3 => ActualRotationAnimation_jm_paintXY_3
    procedure :: jm_paintThreedXYZ_4 => ActualRotationAnimation_jm_paintThreedXYZ_4
  end type


contains

  function ActualRotationAnimation_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ActualRotationAnimation), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ActualRotationAnimation)
      jresult => object
    end select
  end function

  recursive function ActualRotationAnimation_jnew_1(j_lazyImageRotationAnimation) result(this)
    class(LazyImageRotationAnimation), target, optional :: j_lazyImageRotationAnimation
    class(ActualRotationAnimation), pointer :: this
    class(AngleFactory), pointer :: jtemp3
    allocate(this)
    this%jclass = 'LazyImageRotationAnimation'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
    
    
    
    
    this%f_scaleProperties => ScaleProperties_jstatic_instance()
                jtemp3 => AngleFactory_jm_getInstance_0()
                continue ! super()
                this%f_lazyImageRotationAnimation => j_lazyImageRotationAnimation
  end function

  recursive subroutine ActualRotationAnimation_jm_setFrame_1(this, j_index)
    class(ActualRotationAnimation), target :: this
    integer(4), value :: j_index
                this%f_index = j_index
  end subroutine

  recursive function ActualRotationAnimation_jm_getFrame_0(this) result(jresult)
    class(ActualRotationAnimation), target :: this
    integer(4) :: jresult
                jresult = this%f_index
                return
  end function

  recursive subroutine ActualRotationAnimation_jm_paintXY_3(this, j_graphics, j_x, j_y)
    class(ActualRotationAnimation), target :: this
    class(Graphics), target, optional :: j_graphics
    integer(4), value :: j_x
    integer(4), value :: j_y
    class(LogUtil), pointer :: j_logUtil
    class(ImageCache), pointer :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
                continue ! try
                    jtemp4 => ImageCacheFactory_jm_getInstance_0()
                    call jtemp4%jm_insertFirst_1(this)
                    this%f_lazyImageRotationAnimation%f_animation => this%f_lazyImageRotationAnimation%f_NULL_INDEX_ANIMATION
  end subroutine

  recursive subroutine ActualRotationAnimation_jm_paintThreedXYZ_4(this, j_graphics, j_x, j_y, j_z)
    class(ActualRotationAnimation), target :: this
    class(Graphics), target, optional :: j_graphics
    integer(4), value :: j_x
    integer(4), value :: j_y
    integer(4), value :: j_z
    class(LogUtil), pointer :: j_logUtil
    class(ImageCache), pointer :: jtemp5
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
                continue ! try
                    jtemp5 => ImageCacheFactory_jm_getInstance_0()
                    call jtemp5%jm_insertFirst_1(this)
                    this%f_lazyImageRotationAnimation%f_animation => this%f_lazyImageRotationAnimation%f_NULL_INDEX_ANIMATION
  end subroutine

        this%f_animation => ActualRotationAnimation_jnew_1(this)
  end function

  recursive subroutine LazyImageRotationAnimation_jm_setRealAnimation_0(this)
    class(LazyImageRotationAnimation), target :: this
    class(IndexedAnimation), pointer :: j_animation
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_animation => this%f_animation
            call this%f_animationInterfaceFactoryInterface%jm_setInitialScale_1(this%f_scaleProperties)
            this%f_animation => IndexedAnimation_jcast(this%f_animationInterfaceFactoryInterface%jm_getInstance_1(this%f_instanceId))
            call this%f_animation%jm_setState_1(j_animation)
  end subroutine

  recursive subroutine LazyImageRotationAnimation_jm_setScale_2(this, j_scaleX, j_scaleY)
    class(LazyImageRotationAnimation), target :: this
    real(4), value :: j_scaleX
    real(4), value :: j_scaleY
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_animation%jm_setScale_2(j_scaleX, j_scaleY)
  end subroutine

  recursive function LazyImageRotationAnimation_jm_getAnimationBehavior_0(this) result(jresult)
    class(LazyImageRotationAnimation), target :: this
    class(AnimationBehavior), pointer :: jresult
        jresult => this%f_animation%jm_getAnimationBehavior_0()
        return
  end function

  recursive subroutine LazyImageRotationAnimation_jm_set_1(this, j_gl)
    class(LazyImageRotationAnimation), target :: this
    class(GL), target, optional :: j_gl
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_animation%jm_set_1(j_gl)
  end subroutine

  recursive subroutine LazyImageRotationAnimation_jm_setAlpha_1(this, j_alpha)
    class(LazyImageRotationAnimation), target :: this
    integer(4), value :: j_alpha
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_animation%jm_setAlpha_1(j_alpha)
  end subroutine

  recursive subroutine LazyImageRotationAnimation_jm_setDx_1(this, j_dx)
    class(LazyImageRotationAnimation), target :: this
    integer(4), value :: j_dx
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_animation%jm_setDx_1(j_dx)
  end subroutine

  recursive subroutine LazyImageRotationAnimation_jm_setDy_1(this, j_dy)
    class(LazyImageRotationAnimation), target :: this
    integer(4), value :: j_dy
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_animation%jm_setDy_1(j_dy)
  end subroutine

  recursive subroutine LazyImageRotationAnimation_jm_setMaxScale_2(this, j_maxScaleX, j_maxScaleY)
    class(LazyImageRotationAnimation), target :: this
    real(4), value :: j_maxScaleX
    real(4), value :: j_maxScaleY
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_animation%jm_setMaxScale_2(j_maxScaleX, j_maxScaleY)
  end subroutine

  recursive subroutine LazyImageRotationAnimation_jm_nextRotation_0(this)
    class(LazyImageRotationAnimation), target :: this
    class(RotationAnimation), pointer :: j_rotationAnimation
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_rotationAnimation => RotationAnimation_jcast(this%f_animation)
        call j_rotationAnimation%jm_nextRotation_0()
  end subroutine

  recursive subroutine LazyImageRotationAnimation_jm_previousRotation_0(this)
    class(LazyImageRotationAnimation), target :: this
    class(RotationAnimation), pointer :: j_rotationAnimation
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_rotationAnimation => RotationAnimation_jcast(this%f_animation)
        call j_rotationAnimation%jm_previousRotation_0()
  end subroutine

  recursive subroutine LazyImageRotationAnimation_jm_nextRotationX_0(this)
    class(LazyImageRotationAnimation), target :: this
    class(RotationAnimation), pointer :: j_rotationAnimation
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_rotationAnimation => RotationAnimation_jcast(this%f_animation)
        call j_rotationAnimation%jm_nextRotationX_0()
  end subroutine

  recursive subroutine LazyImageRotationAnimation_jm_previousRotationX_0(this)
    class(LazyImageRotationAnimation), target :: this
    class(RotationAnimation), pointer :: j_rotationAnimation
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_rotationAnimation => RotationAnimation_jcast(this%f_animation)
        call j_rotationAnimation%jm_previousRotationX_0()
  end subroutine

  recursive subroutine LazyImageRotationAnimation_jm_nextRotationZ_0(this)
    class(LazyImageRotationAnimation), target :: this
    class(RotationAnimation), pointer :: j_rotationAnimation
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_rotationAnimation => RotationAnimation_jcast(this%f_animation)
        call j_rotationAnimation%jm_nextRotationZ_0()
  end subroutine

  recursive subroutine LazyImageRotationAnimation_jm_previousRotationZ_0(this)
    class(LazyImageRotationAnimation), target :: this
    class(RotationAnimation), pointer :: j_rotationAnimation
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_rotationAnimation => RotationAnimation_jcast(this%f_animation)
        call j_rotationAnimation%jm_previousRotationZ_0()
  end subroutine

  recursive subroutine LazyImageRotationAnimation_jm_changeBasicColor_1(this, j_basicColor)
    class(LazyImageRotationAnimation), target :: this
    class(BasicColor), target, optional :: j_basicColor
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_animation%jm_changeBasicColor_1(j_basicColor)
  end subroutine

  recursive function LazyImageRotationAnimation_jm_getBasicColorP_0(this) result(jresult)
    class(LazyImageRotationAnimation), target :: this
    class(BasicColor), pointer :: jresult
        jresult => this%f_animation%jm_getBasicColorP_0()
        return
  end function

  recursive function LazyImageRotationAnimation_jm_getChangeBasicColor_0(this) result(jresult)
    class(LazyImageRotationAnimation), target :: this
    class(BasicColor), pointer :: jresult
        jresult => this%f_animation%jm_getChangeBasicColor_0()
        return
  end function

  recursive function LazyImageRotationAnimation_jm_getChangeColor_0(this) result(jresult)
    class(LazyImageRotationAnimation), target :: this
    integer(4) :: jresult
        jresult = this%f_animation%jm_getChangeColor_0()
        return
  end function

  recursive function LazyImageRotationAnimation_jm_getColor_0(this) result(jresult)
    class(LazyImageRotationAnimation), target :: this
    integer(4) :: jresult
        jresult = this%f_animation%jm_getColor_0()
        return
  end function

  recursive function LazyImageRotationAnimation_jm_getDx_0(this) result(jresult)
    class(LazyImageRotationAnimation), target :: this
    integer(4) :: jresult
        jresult = this%f_animation%jm_getDx_0()
        return
  end function

  recursive function LazyImageRotationAnimation_jm_getDy_0(this) result(jresult)
    class(LazyImageRotationAnimation), target :: this
    integer(4) :: jresult
        jresult = this%f_animation%jm_getDy_0()
        return
  end function

  recursive function LazyImageRotationAnimation_jm_isThreed_0(this) result(jresult)
    class(LazyImageRotationAnimation), target :: this
    logical :: jresult
        jresult = this%f_animation%jm_isThreed_0()
        return
  end function

  recursive subroutine LazyImageRotationAnimation_jm_nextFrame_0(this)
    class(LazyImageRotationAnimation), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_animation%jm_nextFrame_0()
  end subroutine

  recursive subroutine LazyImageRotationAnimation_jm_reset_0(this)
    class(LazyImageRotationAnimation), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_animation%jm_reset_0()
  end subroutine

  recursive subroutine LazyImageRotationAnimation_jm_setFrame_1(this, j_index)
    class(LazyImageRotationAnimation), target :: this
    integer(4), value :: j_index
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_animation%jm_setFrame_1(j_index)
  end subroutine

  recursive function LazyImageRotationAnimation_jm_getFrame_0(this) result(jresult)
    class(LazyImageRotationAnimation), target :: this
    integer(4) :: jresult
        jresult = this%f_animation%jm_getFrame_0()
        return
  end function

  recursive function LazyImageRotationAnimation_jm_getAnimationSize_0(this) result(jresult)
    class(LazyImageRotationAnimation), target :: this
    integer(4) :: jresult
        jresult = this%f_animation%jm_getAnimationSize_0()
        return
  end function

  recursive function LazyImageRotationAnimation_jm_getSize_0(this) result(jresult)
    class(LazyImageRotationAnimation), target :: this
    integer(4) :: jresult
        jresult = this%f_animation%jm_getSize_0()
        return
  end function

  recursive subroutine LazyImageRotationAnimation_jm_previousFrame_0(this)
    class(LazyImageRotationAnimation), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_animation%jm_previousFrame_0()
  end subroutine

  recursive function LazyImageRotationAnimation_jm_isLastFrame_0(this) result(jresult)
    class(LazyImageRotationAnimation), target :: this
    logical :: jresult
        jresult = this%f_animation%jm_isLastFrame_0()
        return
  end function

  recursive subroutine LazyImageRotationAnimation_jm_setSequence_1(this, j_sequence)
    class(LazyImageRotationAnimation), target :: this
    integer(4) :: j_sequence(:)
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_animation%jm_setSequence_1(j_sequence)
  end subroutine

  recursive function LazyImageRotationAnimation_jm_getSequence_0(this) result(jresult)
    class(LazyImageRotationAnimation), target :: this
    integer(4), allocatable :: jresult(:)
        jresult = this%f_animation%jm_getSequence_0()
        return
  end function

  recursive function LazyImageRotationAnimation_jm_getWidth_0(this) result(jresult)
    class(LazyImageRotationAnimation), target :: this
    integer(4) :: jresult
        jresult = this%f_animation%jm_getWidth_0()
        return
  end function

  recursive subroutine LazyImageRotationAnimation_jm_paintXY_3(this, j_graphics, j_x, j_y)
    class(LazyImageRotationAnimation), target :: this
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
        continue ! try
            call this%f_animation%jm_paintXY_3(j_graphics, j_x, j_y)
  end subroutine

  recursive subroutine LazyImageRotationAnimation_jm_paintThreedXYZ_4(this, j_graphics, j_x, j_y, j_z)
    class(LazyImageRotationAnimation), target :: this
    class(Graphics), target, optional :: j_graphics
    integer(4), value :: j_x
    integer(4), value :: j_y
    integer(4), value :: j_z
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            call this%f_animation%jm_paintThreedXYZ_4(j_graphics, j_x, j_y, j_z)
  end subroutine

  recursive function LazyImageRotationAnimation_jm_toString_0(this) result(jresult)
    class(LazyImageRotationAnimation), target :: this
    character(len=:), allocatable :: jresult
    class(CommonSeps), pointer :: j_commonSeps
    class(Image), pointer :: j_image
    class(StringMaker), pointer :: jtemp6
    class(StringMaker), pointer :: jtemp7
    class(StringMaker), pointer :: jtemp8
    class(StringMaker), pointer :: jtemp9
    class(StringMaker), pointer :: jtemp10
    class(StringMaker), pointer :: jtemp11
    class(StringMaker), pointer :: jtemp12
    class(StringMaker), pointer :: jtemp13
        j_commonSeps => CommonSeps_jm_getInstance_0()
        j_image => this%f_animationInterfaceFactoryInterface%jm_getImage_0()
        jtemp13 => StringMaker_jnew_0()
        jtemp12 => jtemp13%jm_append_1(this%RotationAnimation%jm_toString_0())
        jtemp11 => jtemp12%jm_append_1(j_commonSeps%f_SPACE)
        jtemp10 => jtemp11%jm_append_1(j_image%jm_getName_0())
        jtemp9 => jtemp10%jm_append_1(j_commonSeps%f_SPACE)
        jtemp8 => jtemp9%jm_appendint_1(j_image%jm_getWidth_0())
        jtemp7 => jtemp8%jm_append_1(j_commonSeps%f_SPACE)
        jtemp6 => jtemp7%jm_appendint_1(j_image%jm_getHeight_0())
        jresult = jtemp6%jm_toString_0()
        return
  end function
end module LazyImageRotationAnimation_m

