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
! package org.allbinary.data.tables.user.quoterequest
module QuoteRequestEntityFactory_m
  use JR_m
  use LogUtil_m
  use CommonStrings_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use QuoteRequestEntity_m
  implicit none

  type, extends(JObject) :: QuoteRequestEntityFactory
    class(LogUtil), pointer :: f_logUtil => null()
  contains
    procedure :: jm_getQuoteRequestEntityInstance_0 => QuoteRequestEntityFactory_jm_getQuoteRequestEntityInstance_0
  end type

  class(QuoteRequestEntityFactory), pointer, save :: QuoteRequestEntityFactory_jcell_instance => null()
  logical, save :: QuoteRequestEntityFactory_jset_instance = .false.

contains

  function QuoteRequestEntityFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(QuoteRequestEntityFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (QuoteRequestEntityFactory)
      jresult => object
    end select
  end function

  function QuoteRequestEntityFactory_jstatic_instance() result(jresult)
    class(QuoteRequestEntityFactory), pointer :: jresult
    if (.not. QuoteRequestEntityFactory_jset_instance) then
      QuoteRequestEntityFactory_jset_instance = .true.
      QuoteRequestEntityFactory_jcell_instance => QuoteRequestEntityFactory_jnew_0()
    end if
    jresult => QuoteRequestEntityFactory_jcell_instance
  end function

  subroutine QuoteRequestEntityFactory_jsetstatic_instance(jvalue)
    class(QuoteRequestEntityFactory), target, optional :: jvalue
    QuoteRequestEntityFactory_jset_instance = .true.
    if (present(jvalue)) then
      QuoteRequestEntityFactory_jcell_instance => jvalue
    else
      QuoteRequestEntityFactory_jcell_instance => null()
    end if
  end subroutine

  recursive function QuoteRequestEntityFactory_jnew_0() result(this)
    class(QuoteRequestEntityFactory), pointer :: this
    allocate(this)
    this%jclass = 'QuoteRequestEntityFactory'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue
  end function

  recursive function QuoteRequestEntityFactory_jm_getInstance_0() result(jresult)
    class(QuoteRequestEntityFactory), pointer :: jresult
        jresult => QuoteRequestEntityFactory_jstatic_instance()
        return
  end function

  recursive function QuoteRequestEntityFactory_jm_getQuoteRequestEntityInstance_0(this) result(jresult)
    class(QuoteRequestEntityFactory), target :: this
    class(QuoteRequestEntity), pointer :: jresult
    class(CommonStrings), pointer :: j_commonStrings
    class(LogConfigTypeFactory), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            jresult => QuoteRequestEntity_jnew_0()
            return
  end function
end module QuoteRequestEntityFactory_m

