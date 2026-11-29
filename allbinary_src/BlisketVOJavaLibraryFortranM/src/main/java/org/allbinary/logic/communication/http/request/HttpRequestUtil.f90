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
! package org.allbinary.logic.communication.http.request
module HttpRequestUtil_m
  use JR_m
  use AbPathData_m
  implicit none

  type, extends(JObject) :: HttpRequestUtil
  contains
    procedure :: jm_getLastSeparatorIndex_1 => HttpRequestUtil_jm_getLastSeparatorIndex_1
    procedure :: jm_generateFileName_1 => HttpRequestUtil_jm_generateFileName_1
  end type

  class(HttpRequestUtil), pointer, save :: HttpRequestUtil_jcell_instance => null()
  logical, save :: HttpRequestUtil_jset_instance = .false.

contains

  function HttpRequestUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(HttpRequestUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (HttpRequestUtil)
      jresult => object
    end select
  end function

  function HttpRequestUtil_jstatic_instance() result(jresult)
    class(HttpRequestUtil), pointer :: jresult
    if (.not. HttpRequestUtil_jset_instance) then
      HttpRequestUtil_jset_instance = .true.
      HttpRequestUtil_jcell_instance => HttpRequestUtil_jnew_0()
    end if
    jresult => HttpRequestUtil_jcell_instance
  end function

  subroutine HttpRequestUtil_jsetstatic_instance(jvalue)
    class(HttpRequestUtil), target, optional :: jvalue
    HttpRequestUtil_jset_instance = .true.
    if (present(jvalue)) then
      HttpRequestUtil_jcell_instance => jvalue
    else
      HttpRequestUtil_jcell_instance => null()
    end if
  end subroutine

  recursive function HttpRequestUtil_jnew_0() result(this)
    class(HttpRequestUtil), pointer :: this
    allocate(this)
    this%jclass = 'HttpRequestUtil'
        continue
  end function

  recursive function HttpRequestUtil_jm_getInstance_0() result(jresult)
    class(HttpRequestUtil), pointer :: jresult
        jresult => HttpRequestUtil_jstatic_instance()
        return
  end function

  recursive function HttpRequestUtil_jm_getLastSeparatorIndex_1(this, j_requestPath) result(jresult)
    class(HttpRequestUtil), target :: this
    character(len=*), intent(in) :: j_requestPath
    integer(4) :: jresult
    integer(4) :: j_beginIndex
    class(AbPathData), pointer :: jtemp1
        jtemp1 => AbPathData_jm_getInstance_0()
        j_beginIndex = JR_lastIndexOf(j_requestPath, jtemp1%f_SEPARATOR)
        if ((j_beginIndex < 0)) then
            j_beginIndex = JR_lastIndexOf(j_requestPath, JR_unescape('\\'))
        end if
        jresult = j_beginIndex
        return
  end function

  recursive function HttpRequestUtil_jm_generateFileName_1(this, j_requestPath) result(jresult)
    class(HttpRequestUtil), target :: this
    character(len=*), intent(in) :: j_requestPath
    character(len=:), allocatable :: jresult
    integer(4) :: j_beginIndex
        j_beginIndex = this%jm_getLastSeparatorIndex_1(j_requestPath)
        if ((j_beginIndex < 0)) then
            jresult = j_requestPath
            return
        else
            jresult = JR_substring(j_requestPath, (j_beginIndex + 1))
            return
        end if
  end function
end module HttpRequestUtil_m

