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
! package org.allbinary.servlet
module BlisketServletUtil_m
  use JR_m
  use AppUrlGlobals_m
  use URLGLOBALS_m
  use AbPathData_m
  use WebappClassLoaderInfo_m
  implicit none

  type, extends(JObject) :: BlisketServletUtil
  contains
    procedure :: jm_init_1 => BlisketServletUtil_jm_init_1
  end type

  class(BlisketServletUtil), pointer, save :: BlisketServletUtil_jcell_instance => null()
  logical, save :: BlisketServletUtil_jset_instance = .false.

contains

  function BlisketServletUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BlisketServletUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BlisketServletUtil)
      jresult => object
    end select
  end function

  function BlisketServletUtil_jstatic_instance() result(jresult)
    class(BlisketServletUtil), pointer :: jresult
    if (.not. BlisketServletUtil_jset_instance) then
      BlisketServletUtil_jset_instance = .true.
      BlisketServletUtil_jcell_instance => BlisketServletUtil_jnew_0()
    end if
    jresult => BlisketServletUtil_jcell_instance
  end function

  subroutine BlisketServletUtil_jsetstatic_instance(jvalue)
    class(BlisketServletUtil), target, optional :: jvalue
    BlisketServletUtil_jset_instance = .true.
    if (present(jvalue)) then
      BlisketServletUtil_jcell_instance => jvalue
    else
      BlisketServletUtil_jcell_instance => null()
    end if
  end subroutine

  function BlisketServletUtil_jnew_0() result(this)
    class(BlisketServletUtil), pointer :: this
    allocate(this)
    this%jclass = 'BlisketServletUtil'
  end function

  recursive function BlisketServletUtil_jm_getInstance_0() result(jresult)
    class(BlisketServletUtil), pointer :: jresult
        jresult => BlisketServletUtil_jstatic_instance()
        return
  end function

  recursive subroutine BlisketServletUtil_jm_init_1(this, j_request)
    class(BlisketServletUtil), target :: this
    class(HttpServletRequest), target, optional :: j_request
    class(AppUrlGlobals), pointer :: j_urlGlobals
    class(JObject), pointer :: jtemp1
    class(AbPathData), pointer :: jtemp2
    character(len=:), allocatable :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_urlGlobals => AppUrlGlobals_jnew_0()
        jtemp2 => AbPathData_jm_getInstance_0()
        jtemp1 => j_request%jm_getServletContext_0()
        call j_urlGlobals%jm_setWebappPath_1(jtemp1%jm_getRealPath_1(jtemp2%f_SEPARATOR))
        call URLGLOBALS_jm_init_1(j_urlGlobals)
        jtemp3 = this%jm_getClass_0()
        call WebappClassLoaderInfo_jm_setLoader_1(jtemp3%jm_getClassLoader_0())
  end subroutine
end module BlisketServletUtil_m

