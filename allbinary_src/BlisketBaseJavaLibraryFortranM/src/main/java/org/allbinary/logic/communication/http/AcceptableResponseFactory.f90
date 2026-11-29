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
! package org.allbinary.logic.communication.http
module AcceptableResponseFactory_m
  use JR_m
  use AcceptableResponse_m
  implicit none

  type, extends(JObject) :: AcceptableResponseFactory
    class(AcceptableResponse), pointer :: f_HTML => null()
    class(AcceptableResponse), pointer :: f_WML => null()
    class(AcceptableResponse), pointer :: f_VXML => null()
  end type

  class(AcceptableResponseFactory), pointer, save :: AcceptableResponseFactory_jcell_instance => null()
  logical, save :: AcceptableResponseFactory_jset_instance = .false.

contains

  function AcceptableResponseFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AcceptableResponseFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AcceptableResponseFactory)
      jresult => object
    end select
  end function

  function AcceptableResponseFactory_jstatic_instance() result(jresult)
    class(AcceptableResponseFactory), pointer :: jresult
    if (.not. AcceptableResponseFactory_jset_instance) then
      AcceptableResponseFactory_jset_instance = .true.
      AcceptableResponseFactory_jcell_instance => AcceptableResponseFactory_jnew_0()
    end if
    jresult => AcceptableResponseFactory_jcell_instance
  end function

  subroutine AcceptableResponseFactory_jsetstatic_instance(jvalue)
    class(AcceptableResponseFactory), target, optional :: jvalue
    AcceptableResponseFactory_jset_instance = .true.
    if (present(jvalue)) then
      AcceptableResponseFactory_jcell_instance => jvalue
    else
      AcceptableResponseFactory_jcell_instance => null()
    end if
  end subroutine

  function AcceptableResponseFactory_jnew_0() result(this)
    class(AcceptableResponseFactory), pointer :: this
    allocate(this)
    this%jclass = 'AcceptableResponseFactory'
    this%f_HTML => AcceptableResponse_jnew_3('text/html', 'html', 0)
    this%f_WML => AcceptableResponse_jnew_3('text/wml', 'wml', 1)
    this%f_VXML => AcceptableResponse_jnew_3('text/vxml', 'vxml', 2)
  end function

  recursive function AcceptableResponseFactory_jm_getInstance_0() result(jresult)
    class(AcceptableResponseFactory), pointer :: jresult
        jresult => AcceptableResponseFactory_jstatic_instance()
        return
  end function
end module AcceptableResponseFactory_m

