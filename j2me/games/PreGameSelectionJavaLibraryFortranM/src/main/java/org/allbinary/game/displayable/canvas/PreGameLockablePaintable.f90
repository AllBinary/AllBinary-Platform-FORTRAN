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
! package org.allbinary.game.displayable.canvas
module PreGameLockablePaintable_m
  use JR_m
  use Graphics_m
  use GameFeatureImageCacheFactory_m
  use LockedResources_m
  use LockedUtil_m
  use LockablePaintable_m
  use ScrollCurrentSelectionForm_m
  use ImageCache_m
  use Animation_m
  implicit none

  type, extends(LockablePaintable) :: PreGameLockablePaintable
    integer(4) :: f_halfWidth = 0
    class(ScrollCurrentSelectionForm), pointer :: f_paintableForm => null()
  contains
    procedure :: jm_paint_4 => PreGameLockablePaintable_jm_paint_4
    procedure :: jm_getPaintableForm_0 => PreGameLockablePaintable_jm_getPaintableForm_0
  end type


contains

  function PreGameLockablePaintable_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(PreGameLockablePaintable), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (PreGameLockablePaintable)
      jresult => object
    end select
  end function

  recursive function PreGameLockablePaintable_jnew_2(j_paintableForm, j_lockedIndex) result(this)
    class(ScrollCurrentSelectionForm), target, optional :: j_paintableForm
    integer(4), value :: j_lockedIndex
    class(PreGameLockablePaintable), pointer :: this
    class(Image), pointer :: jtemp1
    class(ImageCache), pointer :: jtemp2
    class(LockedResources), pointer :: jtemp3
    allocate(this)
    this%jclass = 'PreGameLockablePaintable'
    
    
        continue ! super()
        this%f_paintableForm => j_paintableForm
        jtemp3 => LockedResources_jm_getInstance_0()
        jtemp2 => GameFeatureImageCacheFactory_jm_getInstance_0()
        jtemp1 => jtemp2%jm_getWithKey_1(JR_boxString(jtemp3%f_LOCKED_DEMO_GAME_FEATURE_RESOURCE))
        this%f_halfWidth = (jtemp1%jm_getWidth_0() / 2)
  end function

  recursive subroutine PreGameLockablePaintable_jm_paint_4(this, j_graphics, j_currentIndex, j_x, j_y)
    class(PreGameLockablePaintable), target :: this
    class(Graphics), target, optional :: j_graphics
    integer(4), value :: j_currentIndex
    integer(4), value :: j_x
    integer(4), value :: j_y
    class(LockedUtil), pointer :: jtemp4
    class(ScrollCurrentSelectionForm), pointer :: jtemp5
    class(Animation), pointer :: jtemp6
    class(ScrollCurrentSelectionForm), pointer :: jtemp7
    class(ScrollCurrentSelectionForm), pointer :: jtemp8
    logical :: jsc_N72568
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        jtemp4 => LockedUtil_jm_getInstance_0()
        jsc_N72568 = jtemp4%jm_isLocked_0()
        if (jsc_N72568) then
            jtemp5 => this%jm_getPaintableForm_0()
            jsc_N72568 = (jtemp5%jm_getSelectedIndex_0() >= this%jm_getLockedIndex_0())
        end if
        if (jsc_N72568) then
            jtemp7 => this%jm_getPaintableForm_0()
            jtemp8 => this%jm_getPaintableForm_0()
            jtemp6 => this%jm_getAnimation_0()
            call jtemp6%jm_paintXY_3(j_graphics, (jtemp7%jm_getDx_0() - this%f_halfWidth), (jtemp8%jm_getDy_0() + 34))
        end if
  end subroutine

  recursive function PreGameLockablePaintable_jm_getPaintableForm_0(this) result(jresult)
    class(PreGameLockablePaintable), target :: this
    class(ScrollCurrentSelectionForm), pointer :: jresult
        jresult => this%f_paintableForm
        return
  end function
end module PreGameLockablePaintable_m

