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
module AcceptableResponse_m
  use JR_m
  use LogUtil_m
  use CommonStrings_m
  use AcceptableResponseUtil_m
  implicit none

  type, extends(JObject) :: AcceptableResponse
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
  end type


contains

  function AcceptableResponse_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AcceptableResponse), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AcceptableResponse)
      jresult => object
    end select
  end function

  recursive function AcceptableResponse_jnew_3(j_candidate, j_tagName, j_index) result(this)
    character(len=*), intent(in) :: j_candidate
    character(len=*), intent(in) :: j_tagName
    integer(4), value :: j_index
    class(AcceptableResponse), pointer :: this
    class(AcceptableResponseUtil), pointer :: j_acceptableResponseUtil
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'AcceptableResponse'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
        call this%f_logUtil%jm_putF_3(j_tagName, this, this%f_commonStrings%f_CONSTRUCTOR)
        j_acceptableResponseUtil => AcceptableResponseUtil_jm_getInstance_0()
        call j_acceptableResponseUtil%f_candidateVector%jm_addAt_2(j_index, j_candidate)
        call j_acceptableResponseUtil%f_tagNameVector%jm_addAt_2(j_index, j_tagName)
  end function
end module AcceptableResponse_m

