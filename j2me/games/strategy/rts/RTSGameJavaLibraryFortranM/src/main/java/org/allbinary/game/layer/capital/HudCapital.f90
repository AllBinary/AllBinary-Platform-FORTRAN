! 
! AllBinary Open License Version 1 
! Copyright (c) 2002 AllBinary 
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
! package org.allbinary.game.layer.capital
module HudCapital_m
  use JR_m
  use NumberStringHud_m
  use Capital_m
  implicit none

  type, extends(Capital) :: HudCapital
    class(NumberStringHud), pointer :: f_capitalGraphic => null()
  contains
    procedure :: jm_removeMoney_1 => HudCapital_jm_removeMoney_1
    procedure :: jm_getTotalMoney_0 => HudCapital_jm_getTotalMoney_0
    procedure :: jm_addMoney_1 => HudCapital_jm_addMoney_1
  end type


contains

  function HudCapital_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(HudCapital), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (HudCapital)
      jresult => object
    end select
  end function

  recursive function HudCapital_jnew_1(j_moneyGraphic) result(this)
    class(NumberStringHud), target, optional :: j_moneyGraphic
    class(HudCapital), pointer :: this
    allocate(this)
    this%jclass = 'HudCapital'
    
        this%f_capitalGraphic => j_moneyGraphic
  end function

  recursive subroutine HudCapital_jm_removeMoney_1(this, j_points)
    class(HudCapital), target :: this
    integer(4), value :: j_points
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%Capital%jm_removeMoney_1(j_points)
        call this%f_capitalGraphic%jm_reduce_1(j_points)
  end subroutine

  recursive function HudCapital_jm_getTotalMoney_0(this) result(jresult)
    class(HudCapital), target :: this
    integer(4) :: jresult
        jresult = this%f_capitalGraphic%jm_get_0()
        return
  end function

  recursive subroutine HudCapital_jm_addMoney_1(this, j_points)
    class(HudCapital), target :: this
    integer(4), value :: j_points
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        call this%Capital%jm_addMoney_1(j_points)
        call this%f_capitalGraphic%jm_add_1(j_points)
  end subroutine
end module HudCapital_m

