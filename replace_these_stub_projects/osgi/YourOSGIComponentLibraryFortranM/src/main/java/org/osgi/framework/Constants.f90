! Generated Code Do Not Modify
! package org.osgi.framework
module Constants_m
  use JR_m
  use StringUtil_m
  implicit none

  type, extends(JObject) :: Constants
  end type

  character(len=:), allocatable, save :: Constants_jcell_BUNDLE_SYMBOLICNAME
  logical, save :: Constants_jset_BUNDLE_SYMBOLICNAME = .false.

contains

  function Constants_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(Constants), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (Constants)
      jresult => object
    end select
  end function

  function Constants_jstatic_BUNDLE_SYMBOLICNAME() result(jresult)
    character(len=:), allocatable :: jresult
    class(StringUtil), pointer :: jtemp1
    if (.not. Constants_jset_BUNDLE_SYMBOLICNAME) then
      Constants_jset_BUNDLE_SYMBOLICNAME = .true.
      jtemp1 => StringUtil_jm_getInstance_0()
    Constants_jcell_BUNDLE_SYMBOLICNAME = jtemp1%f_EMPTY_STRING
    end if
    jresult = Constants_jcell_BUNDLE_SYMBOLICNAME
  end function

  subroutine Constants_jsetstatic_BUNDLE_SYMBOLICNAME(jvalue)
    character(len=*), intent(in) :: jvalue
    Constants_jset_BUNDLE_SYMBOLICNAME = .true.
    Constants_jcell_BUNDLE_SYMBOLICNAME = jvalue
  end subroutine

  function Constants_jnew_0() result(this)
    class(Constants), pointer :: this
    allocate(this)
    this%jclass = 'Constants'
  end function
end module Constants_m

