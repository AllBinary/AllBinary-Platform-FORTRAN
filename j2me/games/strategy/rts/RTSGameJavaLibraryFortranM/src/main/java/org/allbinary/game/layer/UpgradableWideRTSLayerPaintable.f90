! 
! AllBinary Open License Version 1 
! Copyright (c) 2003 AllBinary 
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
! package org.allbinary.game.layer
module UpgradableWideRTSLayerPaintable_m
  use JR_m
  use Graphics_m
  use CommonSeps_m
  use StringMaker_m
  use StringUtil_m
  use RTSLayerCompositePaintable_m
  use UpgradableRTSLayerHudPaintable_m
  use RTSLayer_m
  implicit none

  type, extends(RTSLayerCompositePaintable) :: UpgradableWideRTSLayerPaintable
    character(len=:), allocatable :: f_cost
  contains
    procedure :: jm_update_1 => UpgradableWideRTSLayerPaintable_jm_update_1
    procedure :: jm_paint_1 => UpgradableWideRTSLayerPaintable_jm_paint_1
    procedure :: jm_setCost_1 => UpgradableWideRTSLayerPaintable_jm_setCost_1
    procedure :: jm_getCost_0 => UpgradableWideRTSLayerPaintable_jm_getCost_0
  end type


contains

  function UpgradableWideRTSLayerPaintable_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(UpgradableWideRTSLayerPaintable), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (UpgradableWideRTSLayerPaintable)
      jresult => object
    end select
  end function

  recursive function UpgradableWideRTSLayerPaintable_jnew_1(j_upgradableRTSLayerHudPaintable) result(this)
    class(UpgradableRTSLayerHudPaintable), target, optional :: j_upgradableRTSLayerHudPaintable
    class(UpgradableWideRTSLayerPaintable), pointer :: this
    class(StringUtil), pointer :: jtemp1
    allocate(this)
    this%jclass = 'UpgradableWideRTSLayerPaintable'
    this%f_cost = ''
    jtemp1 => StringUtil_jm_getInstance_0()
    this%f_cost = jtemp1%f_EMPTY_STRING
        continue ! super()
  end function

  recursive subroutine UpgradableWideRTSLayerPaintable_jm_update_1(this, j_rtsLayer)
    class(UpgradableWideRTSLayerPaintable), target :: this
    class(RTSLayer), target, optional :: j_rtsLayer
    class(StringMaker), pointer :: jtemp2
    class(StringMaker), pointer :: jtemp3
    class(StringMaker), pointer :: jtemp4
    class(StringMaker), pointer :: jtemp5
    class(CommonSeps), pointer :: jtemp6
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%RTSLayerCompositePaintable%jm_update_1(j_rtsLayer)
        jtemp6 => CommonSeps_jm_getInstance_0()
        jtemp5 => StringMaker_jnew_0()
        jtemp4 => jtemp5%jm_append_1(this%jm_getUpgradeCost_0())
        jtemp3 => jtemp4%jm_append_1(jtemp6%f_SPACE)
        jtemp2 => jtemp3%jm_append_1(this%jm_getDownGradeCost_0())
        call this%jm_setCost_1(jtemp2%jm_toString_0())
  end subroutine

  recursive subroutine UpgradableWideRTSLayerPaintable_jm_paint_1(this, j_graphics)
    class(UpgradableWideRTSLayerPaintable), target :: this
    class(Graphics), target, optional :: j_graphics
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call j_graphics%jm_drawString_4(this%jm_getCost_0(), this%f_upgradableRTSLayerHudPaintable%f_textX, this%f_upgradableRTSLayerHudPaintable%f_costY, 0)
  end subroutine

  recursive subroutine UpgradableWideRTSLayerPaintable_jm_setCost_1(this, j_cost)
    class(UpgradableWideRTSLayerPaintable), target :: this
    character(len=*), intent(in) :: j_cost
        this%f_cost = j_cost
  end subroutine

  recursive function UpgradableWideRTSLayerPaintable_jm_getCost_0(this) result(jresult)
    class(UpgradableWideRTSLayerPaintable), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_cost
        return
  end function
end module UpgradableWideRTSLayerPaintable_m

