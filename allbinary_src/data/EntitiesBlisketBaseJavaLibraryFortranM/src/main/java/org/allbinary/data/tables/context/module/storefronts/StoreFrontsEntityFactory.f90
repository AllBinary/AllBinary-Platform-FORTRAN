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
! package org.allbinary.data.tables.context.module.storefronts
module StoreFrontsEntityFactory_m
  use JR_m
  use LogUtil_m
  use CommonStrings_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use StoreFrontsEntity_m
  implicit none

  type, extends(JObject) :: StoreFrontsEntityFactory
    class(LogUtil), pointer :: f_logUtil => null()
  contains
    procedure :: jm_getStoreFrontsEntityInstance_0 => StoreFrontsEntityFactory_jm_getStoreFrontsEntityInstance_0
  end type

  class(StoreFrontsEntityFactory), pointer, save :: StoreFrontsEntityFactory_jcell_instance => null()
  logical, save :: StoreFrontsEntityFactory_jset_instance = .false.

contains

  function StoreFrontsEntityFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(StoreFrontsEntityFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (StoreFrontsEntityFactory)
      jresult => object
    end select
  end function

  function StoreFrontsEntityFactory_jstatic_instance() result(jresult)
    class(StoreFrontsEntityFactory), pointer :: jresult
    if (.not. StoreFrontsEntityFactory_jset_instance) then
      StoreFrontsEntityFactory_jset_instance = .true.
      StoreFrontsEntityFactory_jcell_instance => StoreFrontsEntityFactory_jnew_0()
    end if
    jresult => StoreFrontsEntityFactory_jcell_instance
  end function

  subroutine StoreFrontsEntityFactory_jsetstatic_instance(jvalue)
    class(StoreFrontsEntityFactory), target, optional :: jvalue
    StoreFrontsEntityFactory_jset_instance = .true.
    if (present(jvalue)) then
      StoreFrontsEntityFactory_jcell_instance => jvalue
    else
      StoreFrontsEntityFactory_jcell_instance => null()
    end if
  end subroutine

  recursive function StoreFrontsEntityFactory_jnew_0() result(this)
    class(StoreFrontsEntityFactory), pointer :: this
    allocate(this)
    this%jclass = 'StoreFrontsEntityFactory'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue
  end function

  recursive function StoreFrontsEntityFactory_jm_getInstance_0() result(jresult)
    class(StoreFrontsEntityFactory), pointer :: jresult
        jresult => StoreFrontsEntityFactory_jstatic_instance()
        return
  end function

  recursive function StoreFrontsEntityFactory_jm_getStoreFrontsEntityInstance_0(this) result(jresult)
    class(StoreFrontsEntityFactory), target :: this
    class(StoreFrontsEntity), pointer :: jresult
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
            jresult => StoreFrontsEntity_jnew_0()
            return
  end function
end module StoreFrontsEntityFactory_m

