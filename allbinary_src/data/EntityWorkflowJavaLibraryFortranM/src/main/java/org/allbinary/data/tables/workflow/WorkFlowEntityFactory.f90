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
! package org.allbinary.data.tables.workflow
module WorkFlowEntityFactory_m
  use JR_m
  use LogUtil_m
  use CommonStrings_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use WorkFlowEntity_m
  implicit none

  type, extends(JObject) :: WorkFlowEntityFactory
    class(LogUtil), pointer :: f_logUtil => null()
  contains
    procedure :: jm_create2_0 => WorkFlowEntityFactory_jm_create2_0
  end type

  class(WorkFlowEntityFactory), pointer, save :: WorkFlowEntityFactory_jcell_instance => null()
  logical, save :: WorkFlowEntityFactory_jset_instance = .false.

contains

  function WorkFlowEntityFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(WorkFlowEntityFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (WorkFlowEntityFactory)
      jresult => object
    end select
  end function

  function WorkFlowEntityFactory_jstatic_instance() result(jresult)
    class(WorkFlowEntityFactory), pointer :: jresult
    if (.not. WorkFlowEntityFactory_jset_instance) then
      WorkFlowEntityFactory_jset_instance = .true.
      WorkFlowEntityFactory_jcell_instance => WorkFlowEntityFactory_jnew_0()
    end if
    jresult => WorkFlowEntityFactory_jcell_instance
  end function

  subroutine WorkFlowEntityFactory_jsetstatic_instance(jvalue)
    class(WorkFlowEntityFactory), target, optional :: jvalue
    WorkFlowEntityFactory_jset_instance = .true.
    if (present(jvalue)) then
      WorkFlowEntityFactory_jcell_instance => jvalue
    else
      WorkFlowEntityFactory_jcell_instance => null()
    end if
  end subroutine

  recursive function WorkFlowEntityFactory_jnew_0() result(this)
    class(WorkFlowEntityFactory), pointer :: this
    allocate(this)
    this%jclass = 'WorkFlowEntityFactory'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue
  end function

  recursive function WorkFlowEntityFactory_jm_getInstance_0() result(jresult)
    class(WorkFlowEntityFactory), pointer :: jresult
        jresult => WorkFlowEntityFactory_jstatic_instance()
        return
  end function

  recursive function WorkFlowEntityFactory_jm_create2_0(this) result(jresult)
    class(WorkFlowEntityFactory), target :: this
    class(WorkFlowEntity), pointer :: jresult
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
            jresult => WorkFlowEntity_jnew_0()
            return
  end function
end module WorkFlowEntityFactory_m

