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
! package org.allbinary.game.layer.hud
module LapInfo_m
  use JR_m
  use StringMaker_m
  implicit none

  type, extends(JObject) :: LapInfo
    integer(4) :: f_numberOfLaps = 0
    integer(4) :: f_totalLaps = 0
  contains
    procedure :: jm_add_0 => LapInfo_jm_add_0
    procedure :: jm_getCurrentLap_0 => LapInfo_jm_getCurrentLap_0
    procedure :: jm_getTotalLaps_0 => LapInfo_jm_getTotalLaps_0
    procedure :: jm_isDone_0 => LapInfo_jm_isDone_0
    procedure :: jm_toString_0 => LapInfo_jm_toString_0
  end type

  class(LapInfo), pointer, save :: LapInfo_jcell_NULL_LAP_INFO => null()
  logical, save :: LapInfo_jset_NULL_LAP_INFO = .false.

contains

  function LapInfo_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(LapInfo), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (LapInfo)
      jresult => object
    end select
  end function

  function LapInfo_jstatic_NULL_LAP_INFO() result(jresult)
    class(LapInfo), pointer :: jresult
    if (.not. LapInfo_jset_NULL_LAP_INFO) then
      LapInfo_jset_NULL_LAP_INFO = .true.
      LapInfo_jcell_NULL_LAP_INFO => LapInfo_jnew_1((-1))
    end if
    jresult => LapInfo_jcell_NULL_LAP_INFO
  end function

  subroutine LapInfo_jsetstatic_NULL_LAP_INFO(jvalue)
    class(LapInfo), target, optional :: jvalue
    LapInfo_jset_NULL_LAP_INFO = .true.
    if (present(jvalue)) then
      LapInfo_jcell_NULL_LAP_INFO => jvalue
    else
      LapInfo_jcell_NULL_LAP_INFO => null()
    end if
  end subroutine

  recursive function LapInfo_jnew_1(j_totalLaps) result(this)
    integer(4), value :: j_totalLaps
    class(LapInfo), pointer :: this
    allocate(this)
    this%jclass = 'LapInfo'
    
    
        this%f_totalLaps = j_totalLaps
        this%f_numberOfLaps = 1
  end function

  recursive subroutine LapInfo_jm_add_0(this)
    class(LapInfo), target :: this
        this%f_numberOfLaps = this%f_numberOfLaps + 1
  end subroutine

  recursive function LapInfo_jm_getCurrentLap_0(this) result(jresult)
    class(LapInfo), target :: this
    integer(4) :: jresult
        jresult = this%f_numberOfLaps
        return
  end function

  recursive function LapInfo_jm_getTotalLaps_0(this) result(jresult)
    class(LapInfo), target :: this
    integer(4) :: jresult
        jresult = this%f_totalLaps
        return
  end function

  recursive function LapInfo_jm_isDone_0(this) result(jresult)
    class(LapInfo), target :: this
    logical :: jresult
        if ((this%f_numberOfLaps >= this%f_totalLaps)) then
            jresult = .true.
            return
        end if
        jresult = .false.
        return
  end function

  recursive function LapInfo_jm_toString_0(this) result(jresult)
    class(LapInfo), target :: this
    character(len=:), allocatable :: jresult
    class(StringMaker), pointer :: j_stringBuffer
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_stringBuffer => StringMaker_jnew_0()
        jdiscardRef => j_stringBuffer%jm_append_1('isDone: ')
        jdiscardRef => j_stringBuffer%jm_appendboolean_1(this%jm_isDone_0())
        jdiscardRef => j_stringBuffer%jm_append_1(' CurrentLap: ')
        jdiscardRef => j_stringBuffer%jm_appendint_1(this%jm_getCurrentLap_0())
        jdiscardRef => j_stringBuffer%jm_append_1(' Total Laps: ')
        jdiscardRef => j_stringBuffer%jm_appendint_1(this%jm_getTotalLaps_0())
        jresult = j_stringBuffer%jm_toString_0()
        return
  end function
end module LapInfo_m

