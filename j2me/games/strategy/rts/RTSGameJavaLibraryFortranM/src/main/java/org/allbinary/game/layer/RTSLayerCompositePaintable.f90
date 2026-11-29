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
module RTSLayerCompositePaintable_m
  use JR_m
  use Graphics_m
  use StringUtil_m
  use Paintable_m
  use StringMaker_m
  use UpgradableRTSLayerHudPaintable_m
  use RTSLayer_m
  implicit none

  type, extends(Paintable) :: RTSLayerCompositePaintable
    character(len=:), allocatable :: f_upgradeCost
    character(len=:), allocatable :: f_downGradeCost
    character(len=:), allocatable :: f_UPGRADE
    character(len=:), allocatable :: f_DOWNGRADE
    class(UpgradableRTSLayerHudPaintable), pointer :: f_upgradableRTSLayerHudPaintable => null()
  contains
    procedure :: jm_update_1 => RTSLayerCompositePaintable_jm_update_1
    procedure :: jm_paint_1 => RTSLayerCompositePaintable_jm_paint_1
    procedure :: jm_setUpgradeCost_1 => RTSLayerCompositePaintable_jm_setUpgradeCost_1
    procedure :: jm_getUpgradeCost_0 => RTSLayerCompositePaintable_jm_getUpgradeCost_0
    procedure :: jm_setDownGradeCost_1 => RTSLayerCompositePaintable_jm_setDownGradeCost_1
    procedure :: jm_getDownGradeCost_0 => RTSLayerCompositePaintable_jm_getDownGradeCost_0
  end type


contains

  function RTSLayerCompositePaintable_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(RTSLayerCompositePaintable), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (RTSLayerCompositePaintable)
      jresult => object
    end select
  end function

  recursive function RTSLayerCompositePaintable_jnew_1(j_upgradableRTSLayerHudPaintable) result(this)
    class(UpgradableRTSLayerHudPaintable), target, optional :: j_upgradableRTSLayerHudPaintable
    class(RTSLayerCompositePaintable), pointer :: this
    class(StringUtil), pointer :: jtemp1
    class(StringUtil), pointer :: jtemp2
    allocate(this)
    this%jclass = 'RTSLayerCompositePaintable'
    this%f_upgradeCost = ''
    this%f_downGradeCost = ''
    this%f_UPGRADE = ''
    this%f_DOWNGRADE = ''
    jtemp1 => StringUtil_jm_getInstance_0()
    this%f_upgradeCost = jtemp1%f_EMPTY_STRING
    jtemp2 => StringUtil_jm_getInstance_0()
    this%f_downGradeCost = jtemp2%f_EMPTY_STRING
    this%f_UPGRADE = 'Up: $'
    this%f_DOWNGRADE = 'Down: $-'
    
        this%f_upgradableRTSLayerHudPaintable => j_upgradableRTSLayerHudPaintable
  end function

  recursive subroutine RTSLayerCompositePaintable_jm_update_1(this, j_rtsLayer)
    class(RTSLayerCompositePaintable), target :: this
    class(RTSLayer), target, optional :: j_rtsLayer
    class(StringUtil), pointer :: jtemp3
    class(StringMaker), pointer :: jtemp4
    class(StringMaker), pointer :: jtemp5
    class(StringMaker), pointer :: jtemp6
    class(StringUtil), pointer :: jtemp7
    class(StringMaker), pointer :: jtemp8
    class(StringMaker), pointer :: jtemp9
    class(StringMaker), pointer :: jtemp10
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        if (j_rtsLayer%jm_isUpgradeable_0()) then
            jtemp6 => StringMaker_jnew_0()
            jtemp5 => jtemp6%jm_append_1(this%f_UPGRADE)
            jtemp4 => jtemp5%jm_appendint_1(j_rtsLayer%jm_getUpgradeCost_0())
            call this%jm_setUpgradeCost_1(jtemp4%jm_toString_0())
        else
            jtemp3 => StringUtil_jm_getInstance_0()
            call this%jm_setUpgradeCost_1(jtemp3%f_EMPTY_STRING)
        end if
        if (j_rtsLayer%jm_isDowngradeable_0()) then
            jtemp10 => StringMaker_jnew_0()
            jtemp9 => jtemp10%jm_append_1(this%f_DOWNGRADE)
            jtemp8 => jtemp9%jm_appendint_1(j_rtsLayer%jm_getDowngradeCost_0())
            call this%jm_setDownGradeCost_1(jtemp8%jm_toString_0())
        else
            jtemp7 => StringUtil_jm_getInstance_0()
            call this%jm_setDownGradeCost_1(jtemp7%f_EMPTY_STRING)
        end if
  end subroutine

  recursive subroutine RTSLayerCompositePaintable_jm_paint_1(this, j_graphics)
    class(RTSLayerCompositePaintable), target :: this
    class(Graphics), target, optional :: j_graphics
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call j_graphics%jm_drawString_4(this%jm_getDownGradeCost_0(), this%f_upgradableRTSLayerHudPaintable%f_textX, this%f_upgradableRTSLayerHudPaintable%f_costY1, 0)
        call j_graphics%jm_drawString_4(this%jm_getUpgradeCost_0(), this%f_upgradableRTSLayerHudPaintable%f_textX, this%f_upgradableRTSLayerHudPaintable%f_costY, 0)
  end subroutine

  recursive subroutine RTSLayerCompositePaintable_jm_setUpgradeCost_1(this, j_upgradeCost)
    class(RTSLayerCompositePaintable), target :: this
    character(len=*), intent(in) :: j_upgradeCost
        this%f_upgradeCost = j_upgradeCost
  end subroutine

  recursive function RTSLayerCompositePaintable_jm_getUpgradeCost_0(this) result(jresult)
    class(RTSLayerCompositePaintable), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_upgradeCost
        return
  end function

  recursive subroutine RTSLayerCompositePaintable_jm_setDownGradeCost_1(this, j_downGradeCost)
    class(RTSLayerCompositePaintable), target :: this
    character(len=*), intent(in) :: j_downGradeCost
        this%f_downGradeCost = j_downGradeCost
  end subroutine

  recursive function RTSLayerCompositePaintable_jm_getDownGradeCost_0(this) result(jresult)
    class(RTSLayerCompositePaintable), target :: this
    character(len=:), allocatable :: jresult
        jresult = this%f_downGradeCost
        return
  end function
end module RTSLayerCompositePaintable_m

