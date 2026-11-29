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
! package org.allbinary
module AndroidUtil_m
  use JR_m
  use Activity_m
  use Build_m
  use Integer_m
  implicit none

  type, extends(JObject) :: AndroidUtil
  end type

  class(Activity), pointer, save :: AndroidUtil_jcell_NULL_ACTIVITY => null()
  logical, save :: AndroidUtil_jset_NULL_ACTIVITY = .false.
  integer(4), save :: AndroidUtil_jcell_version
  logical, save :: AndroidUtil_jset_version = .false.

contains

  function AndroidUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AndroidUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AndroidUtil)
      jresult => object
    end select
  end function

  function AndroidUtil_jstatic_NULL_ACTIVITY() result(jresult)
    class(Activity), pointer :: jresult
    if (.not. AndroidUtil_jset_NULL_ACTIVITY) then
      AndroidUtil_jset_NULL_ACTIVITY = .true.
      AndroidUtil_jcell_NULL_ACTIVITY => Activity_jnew_0()
    end if
    jresult => AndroidUtil_jcell_NULL_ACTIVITY
  end function

  subroutine AndroidUtil_jsetstatic_NULL_ACTIVITY(jvalue)
    class(Activity), target, optional :: jvalue
    AndroidUtil_jset_NULL_ACTIVITY = .true.
    if (present(jvalue)) then
      AndroidUtil_jcell_NULL_ACTIVITY => jvalue
    else
      AndroidUtil_jcell_NULL_ACTIVITY => null()
    end if
  end subroutine

  function AndroidUtil_jstatic_version() result(jresult)
    integer(4) :: jresult
    if (.not. AndroidUtil_jset_version) then
      AndroidUtil_jset_version = .true.
      AndroidUtil_jcell_version = Integer_jm_parseInt_1(jstatic_N66157%f_SDK)
    end if
    jresult = AndroidUtil_jcell_version
  end function

  subroutine AndroidUtil_jsetstatic_version(jvalue)
    integer(4), value :: jvalue
    AndroidUtil_jset_version = .true.
    AndroidUtil_jcell_version = jvalue
  end subroutine

  function AndroidUtil_jnew_0() result(this)
    class(AndroidUtil), pointer :: this
    allocate(this)
    this%jclass = 'AndroidUtil'
  end function

  recursive function AndroidUtil_jm_isMemoryRestrictive_0() result(jresult)
    logical :: jresult
        if ((AndroidUtil_jstatic_version() < 30)) then
            jresult = .true.
            return
        end if
        jresult = .false.
        return
  end function

  recursive function AndroidUtil_jm_isAndroid_0() result(jresult)
    logical :: jresult
        jresult = .true.
        return
  end function
end module AndroidUtil_m

