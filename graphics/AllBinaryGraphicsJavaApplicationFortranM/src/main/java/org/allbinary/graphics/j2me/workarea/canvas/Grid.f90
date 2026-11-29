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
! package org.allbinary.graphics.j2me.workarea.canvas
module Grid_m
  use JR_m
  use GPoint_m
  implicit none

  type, extends(JObject) :: Grid
    class(GPoint), pointer :: f_grid => null()
    logical :: f_isGridOn = .false.
    logical :: f_isGridPossible = .false.
    integer(4) :: f_zoom = 0
    logical :: f_isChanged = .false.
  contains
    procedure :: jm_isGridOn_0 => Grid_jm_isGridOn_0
    procedure :: jm_isGridPossible_0 => Grid_jm_isGridPossible_0
    procedure :: jm_getGrid_0 => Grid_jm_getGrid_0
    procedure :: jm_getZoom_0 => Grid_jm_getZoom_0
    procedure :: jm_showGrid_1 => Grid_jm_showGrid_1
    procedure :: jm_setZoom_1 => Grid_jm_setZoom_1
  end type


contains

  function Grid_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(Grid), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (Grid)
      jresult => object
    end select
  end function

  recursive function Grid_jnew_0() result(this)
    class(Grid), pointer :: this
    allocate(this)
    this%jclass = 'Grid'
    
    this%f_isGridOn = .true.
    this%f_isGridPossible = .false.
    this%f_zoom = 3
    this%f_isChanged = .true.
        continue
  end function

  recursive function Grid_jnew_1(j_grid) result(this)
    class(Grid), target, optional :: j_grid
    class(Grid), pointer :: this
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'Grid'
    
    this%f_isGridOn = .true.
    this%f_isGridPossible = .false.
    this%f_zoom = 3
    this%f_isChanged = .true.
        this%f_grid => j_grid%f_grid
        call this%jm_showGrid_1(j_grid%f_isGridOn)
        this%f_isGridPossible = j_grid%f_isGridPossible
        call this%jm_setZoom_1(j_grid%jm_getZoom_0())
  end function

  recursive function Grid_jm_isGridOn_0(this) result(jresult)
    class(Grid), target :: this
    logical :: jresult
        jresult = this%f_isGridOn
        return
  end function

  recursive function Grid_jm_isGridPossible_0(this) result(jresult)
    class(Grid), target :: this
    logical :: jresult
        jresult = this%f_isGridPossible
        return
  end function

  recursive function Grid_jm_getGrid_0(this) result(jresult)
    class(Grid), target :: this
    class(GPoint), pointer :: jresult
        jresult => this%f_grid
        return
  end function

  recursive function Grid_jm_getZoom_0(this) result(jresult)
    class(Grid), target :: this
    integer(4) :: jresult
        jresult = this%f_zoom
        return
  end function

  recursive subroutine Grid_jm_showGrid_1(this, j_value)
    class(Grid), target :: this
    logical, value :: j_value
        this%f_isGridOn = j_value
  end subroutine

  recursive subroutine Grid_jm_setZoom_1(this, j_zoom)
    class(Grid), target :: this
    integer(4), value :: j_zoom
        this%f_zoom = j_zoom
        if ((this%f_zoom < 1)) then
            j_zoom = 1
        end if
        this%f_isChanged = .true.
  end subroutine
end module Grid_m

