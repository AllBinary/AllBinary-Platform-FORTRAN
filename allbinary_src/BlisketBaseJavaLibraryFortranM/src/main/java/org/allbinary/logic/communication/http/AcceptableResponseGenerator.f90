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
module AcceptableResponseGenerator_m
  use JR_m
  use LogUtil_m
  use CommonStrings_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use AcceptableResponseUtil_m
  implicit none

  type, extends(JObject) :: AcceptableResponseGenerator
    class(LogUtil), pointer :: f_logUtil => null()
  contains
    procedure :: jm_get_1 => AcceptableResponseGenerator_jm_get_1
  end type

  class(AcceptableResponseGenerator), pointer, save :: AcceptableResponseGenerator_jcell_instance => null()
  logical, save :: AcceptableResponseGenerator_jset_instance = .false.

contains

  function AcceptableResponseGenerator_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AcceptableResponseGenerator), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AcceptableResponseGenerator)
      jresult => object
    end select
  end function

  function AcceptableResponseGenerator_jstatic_instance() result(jresult)
    class(AcceptableResponseGenerator), pointer :: jresult
    if (.not. AcceptableResponseGenerator_jset_instance) then
      AcceptableResponseGenerator_jset_instance = .true.
      AcceptableResponseGenerator_jcell_instance => AcceptableResponseGenerator_jnew_0()
    end if
    jresult => AcceptableResponseGenerator_jcell_instance
  end function

  subroutine AcceptableResponseGenerator_jsetstatic_instance(jvalue)
    class(AcceptableResponseGenerator), target, optional :: jvalue
    AcceptableResponseGenerator_jset_instance = .true.
    if (present(jvalue)) then
      AcceptableResponseGenerator_jcell_instance => jvalue
    else
      AcceptableResponseGenerator_jcell_instance => null()
    end if
  end subroutine

  recursive function AcceptableResponseGenerator_jnew_0() result(this)
    class(AcceptableResponseGenerator), pointer :: this
    allocate(this)
    this%jclass = 'AcceptableResponseGenerator'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue
  end function

  recursive function AcceptableResponseGenerator_jm_getInstance_0() result(jresult)
    class(AcceptableResponseGenerator), pointer :: jresult
        jresult => AcceptableResponseGenerator_jstatic_instance()
        return
  end function

  recursive function AcceptableResponseGenerator_jm_get_1(this, j_httpServletRequest) result(jresult)
    class(AcceptableResponseGenerator), target :: this
    class(HttpServletRequest), target, optional :: j_httpServletRequest
    character(len=:), allocatable :: jresult
    class(CommonStrings), pointer :: j_commonStrings
    class(AcceptableResponseUtil), pointer :: j_acceptableResponseUtil
    character(len=:), allocatable :: j_acceptable
    character(len=:), allocatable :: j_result
    integer(4) :: j_size
    integer(4) :: j_index
    class(LogConfigTypeFactory), pointer :: jtemp1
    class(LogConfigTypeFactory), pointer :: jtemp2
    class(LogConfigTypeFactory), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_commonStrings => CommonStrings_jm_getInstance_0()
        continue ! try
            j_acceptableResponseUtil => AcceptableResponseUtil_jm_getInstance_0()
            j_acceptable = j_httpServletRequest%jm_getHeader_1('accept')
            j_result = j_acceptableResponseUtil%jm_getTagName_1(0)
            associate (jstatic_N68586 => LogConfigTypes_jstatic_LOGGING())
            jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N68586%jm_contains_1(jtemp1%f_HTTP)) then
                call this%f_logUtil%jm_putF_3(('Request Type: ' // j_acceptable), this, j_commonStrings%f_GET)
            end if
            end associate
            if (.true.) then
                j_size = j_acceptableResponseUtil%jm_size_0()
                j_index = 0
                do while ((j_index < j_size))
                    if ((JR_compareTo(j_acceptable, j_acceptableResponseUtil%jm_get_1(j_index)) == 0)) then
                        j_result = j_acceptableResponseUtil%jm_getTagName_1(j_index)
                    end if
                    j_index = j_index + 1
                end do
            end if
            associate (jstatic_N68964 => LogConfigTypes_jstatic_LOGGING())
            jtemp2 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N68964%jm_contains_1(jtemp2%f_HTTP)) then
                call this%f_logUtil%jm_putF_3(('Response Type: ' // j_result), this, j_commonStrings%f_GET)
            end if
            end associate
            jresult = j_result
            return
  end function
end module AcceptableResponseGenerator_m

