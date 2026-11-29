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
! package org.allbinary.business.context.modules.storefronts
module BasicStoreFrontFactory_m
  use JR_m
  use LogUtil_m
  use CommonStrings_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use BasicStoreFrontsEntity_m
  use BasicStoreFrontInterface_m
  implicit none

  type, extends(JObject) :: BasicStoreFrontFactory
    class(LogUtil), pointer :: f_logUtil => null()
  contains
    procedure :: jm_getInstance_1 => BasicStoreFrontFactory_jm_getInstance_1
  end type

  class(BasicStoreFrontFactory), pointer, save :: BasicStoreFrontFactory_jcell_instance => null()
  logical, save :: BasicStoreFrontFactory_jset_instance = .false.

contains

  function BasicStoreFrontFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BasicStoreFrontFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BasicStoreFrontFactory)
      jresult => object
    end select
  end function

  function BasicStoreFrontFactory_jstatic_instance() result(jresult)
    class(BasicStoreFrontFactory), pointer :: jresult
    if (.not. BasicStoreFrontFactory_jset_instance) then
      BasicStoreFrontFactory_jset_instance = .true.
      BasicStoreFrontFactory_jcell_instance => BasicStoreFrontFactory_jnew_0()
    end if
    jresult => BasicStoreFrontFactory_jcell_instance
  end function

  subroutine BasicStoreFrontFactory_jsetstatic_instance(jvalue)
    class(BasicStoreFrontFactory), target, optional :: jvalue
    BasicStoreFrontFactory_jset_instance = .true.
    if (present(jvalue)) then
      BasicStoreFrontFactory_jcell_instance => jvalue
    else
      BasicStoreFrontFactory_jcell_instance => null()
    end if
  end subroutine

  recursive function BasicStoreFrontFactory_jnew_0() result(this)
    class(BasicStoreFrontFactory), pointer :: this
    allocate(this)
    this%jclass = 'BasicStoreFrontFactory'
    this%f_logUtil => LogUtil_jm_getInstance_0()
        continue
  end function

  recursive function BasicStoreFrontFactory_jm_getInstance_0() result(jresult)
    class(BasicStoreFrontFactory), pointer :: jresult
        jresult => BasicStoreFrontFactory_jstatic_instance()
        return
  end function

  recursive function BasicStoreFrontFactory_jm_getInstance_1(this, j_storeName) result(jresult)
    class(BasicStoreFrontFactory), target :: this
    character(len=*), intent(in) :: j_storeName
    class(BasicStoreFrontInterface), pointer :: jresult
    class(BasicStoreFrontsEntity), pointer :: j_storeFronts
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
            j_storeFronts => BasicStoreFrontsEntity_jnew_0()
            jresult => j_storeFronts%jm_getStoreFrontInterface_1(j_storeName)
            return
  end function
end module BasicStoreFrontFactory_m

