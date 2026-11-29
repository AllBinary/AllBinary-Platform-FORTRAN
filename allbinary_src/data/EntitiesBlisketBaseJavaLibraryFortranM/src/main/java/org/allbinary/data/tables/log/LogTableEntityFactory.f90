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
! package org.allbinary.data.tables.log
module LogTableEntityFactory_m
  use JR_m
  use LogUtil_m
  use CommonStrings_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use LogTableEntity_m
  implicit none

  type, extends(JObject) :: LogTableEntityFactory
    class(LogUtil), pointer :: f_logUtil => null()
  contains
    procedure :: jm_getLogTableEntityInstance_0 => LogTableEntityFactory_jm_getLogTableEntityInstance_0
  end type

  class(LogTableEntityFactory), pointer, save :: LogTableEntityFactory_jcell_instance => null()
  logical, save :: LogTableEntityFactory_jset_instance = .false.

contains

  function LogTableEntityFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(LogTableEntityFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (LogTableEntityFactory)
      jresult => object
    end select
  end function

  function LogTableEntityFactory_jstatic_instance() result(jresult)
    class(LogTableEntityFactory), pointer :: jresult
    if (.not. LogTableEntityFactory_jset_instance) then
      LogTableEntityFactory_jset_instance = .true.
      LogTableEntityFactory_jcell_instance => LogTableEntityFactory_jnew_0()
    end if
    jresult => LogTableEntityFactory_jcell_instance
  end function

  subroutine LogTableEntityFactory_jsetstatic_instance(jvalue)
    class(LogTableEntityFactory), target, optional :: jvalue
    LogTableEntityFactory_jset_instance = .true.
    if (present(jvalue)) then
      LogTableEntityFactory_jcell_instance => jvalue
    else
      LogTableEntityFactory_jcell_instance => null()
    end if
  end subroutine

  recursive function LogTableEntityFactory_jnew_0() result(this)
    class(LogTableEntityFactory), pointer :: this
    allocate(this)
    this%jclass = 'LogTableEntityFactory'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue
  end function

  recursive function LogTableEntityFactory_jm_getInstance_0() result(jresult)
    class(LogTableEntityFactory), pointer :: jresult
        jresult => LogTableEntityFactory_jstatic_instance()
        return
  end function

  recursive function LogTableEntityFactory_jm_getLogTableEntityInstance_0(this) result(jresult)
    class(LogTableEntityFactory), target :: this
    class(LogTableEntity), pointer :: jresult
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
            jresult => LogTableEntity_jnew_0()
            return
  end function
end module LogTableEntityFactory_m

