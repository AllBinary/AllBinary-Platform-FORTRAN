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
! package org.allbinary.logic.system.security.licensing
module LicensingException_m
  use JR_m
  implicit none

  type, extends(JObject) :: LicensingException
  end type

  integer(8), save :: LicensingException_jcell_serialVersionUID
  logical, save :: LicensingException_jset_serialVersionUID = .false.

contains

  function LicensingException_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(LicensingException), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (LicensingException)
      jresult => object
    end select
  end function

  function LicensingException_jstatic_serialVersionUID() result(jresult)
    integer(8) :: jresult
    if (.not. LicensingException_jset_serialVersionUID) then
      LicensingException_jset_serialVersionUID = .true.
      LicensingException_jcell_serialVersionUID = 1_8
    end if
    jresult = LicensingException_jcell_serialVersionUID
  end function

  subroutine LicensingException_jsetstatic_serialVersionUID(jvalue)
    integer(8), value :: jvalue
    LicensingException_jset_serialVersionUID = .true.
    LicensingException_jcell_serialVersionUID = jvalue
  end subroutine

  recursive function LicensingException_jnew_0() result(this)
    class(LicensingException), pointer :: this
    allocate(this)
    this%jclass = 'LicensingException'
        continue
  end function

  recursive function LicensingException_jnew_1(j_msg) result(this)
    character(len=*), intent(in) :: j_msg
    class(LicensingException), pointer :: this
    allocate(this)
    this%jclass = 'LicensingException'
        continue ! super()
  end function
end module LicensingException_m

function LicensingException_jnew_0_jext() result(this)
  use LicensingException_m, only: JObject, LicensingException_jnew_0
  implicit none
  class(JObject), pointer :: this
  this => LicensingException_jnew_0()
end function

function LicensingException_jnew_1_jext(p1) result(this)
  use LicensingException_m, only: JObject, LicensingException_jnew_1
  implicit none
      character(len=*), intent(in) :: p1
  class(JObject), pointer :: this
  this => LicensingException_jnew_1(p1)
end function

