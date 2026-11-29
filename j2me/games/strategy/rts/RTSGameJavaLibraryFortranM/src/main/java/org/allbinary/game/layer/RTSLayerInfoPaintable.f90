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
module RTSLayerInfoPaintable_m
  use JR_m
  use Graphics_m
  use InitUpdatePaintable_m
  use NullInitUpdatePaintable_m
  use SelectionHudPaintable_m
  implicit none

  type, extends(InitUpdatePaintable) :: RTSLayerInfoPaintable
    class(InitUpdatePaintable), pointer :: f_initUpdatePaintable => null()
  contains
    procedure :: jm_update_0 => RTSLayerInfoPaintable_jm_update_0
    procedure :: jm_paint_1 => RTSLayerInfoPaintable_jm_paint_1
    procedure :: jm_updateRTSLayerInfoInit_1 => RTSLayerInfoPaintable_jm_updateRTSLayerInfoInit_1
    procedure :: jm_updateRTSLayerInfoSelection_1 => RTSLayerInfoPaintable_jm_updateRTSLayerInfoSelection_1
  end type


contains

  function RTSLayerInfoPaintable_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(RTSLayerInfoPaintable), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (RTSLayerInfoPaintable)
      jresult => object
    end select
  end function

  recursive function RTSLayerInfoPaintable_jnew_0() result(this)
    class(RTSLayerInfoPaintable), pointer :: this
    allocate(this)
    this%jclass = 'RTSLayerInfoPaintable'
    this%f_initUpdatePaintable => NullInitUpdatePaintable_jm_getInstance_0()
        continue
  end function

  recursive subroutine RTSLayerInfoPaintable_jm_update_0(this)
    class(RTSLayerInfoPaintable), target :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_initUpdatePaintable%jm_update_0()
  end subroutine

  recursive subroutine RTSLayerInfoPaintable_jm_paint_1(this, j_graphics)
    class(RTSLayerInfoPaintable), target :: this
    class(Graphics), target, optional :: j_graphics
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%f_initUpdatePaintable%jm_paint_1(j_graphics)
  end subroutine

  recursive subroutine RTSLayerInfoPaintable_jm_updateRTSLayerInfoInit_1(this, j_hudPaintable)
    class(RTSLayerInfoPaintable), target :: this
    class(InitUpdatePaintable), target, optional :: j_hudPaintable
        this%f_initUpdatePaintable => j_hudPaintable
  end subroutine

  recursive subroutine RTSLayerInfoPaintable_jm_updateRTSLayerInfoSelection_1(this, j_hudPaintable)
    class(RTSLayerInfoPaintable), target :: this
    class(SelectionHudPaintable), target, optional :: j_hudPaintable
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call j_hudPaintable%jm_updateSelectionInfo_0()
        this%f_initUpdatePaintable => j_hudPaintable
  end subroutine
end module RTSLayerInfoPaintable_m

function RTSLayerInfoPaintable_jnew_0_jext() result(this)
  use RTSLayerInfoPaintable_m, only: JObject, RTSLayerInfoPaintable_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => RTSLayerInfoPaintable_jnew_0()
end function

