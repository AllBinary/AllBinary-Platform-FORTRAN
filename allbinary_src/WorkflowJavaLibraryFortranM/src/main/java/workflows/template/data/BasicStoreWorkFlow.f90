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
! package workflows.template.data
module BasicStoreWorkFlow_m
  use JR_m
  use HashMap_m
  use StoreFrontData_m
  use StoreWorkFlowInterface_m
  use BasicWorkFlow_m
  implicit none

  type, extends(BasicWorkFlow) :: BasicStoreWorkFlow
  contains
    procedure :: jm_getStoreName_0 => BasicStoreWorkFlow_jm_getStoreName_0
  end type

  ! BasicStoreWorkFlow used as a StoreWorkFlowInterface
  type, extends(StoreWorkFlowInterface) :: BasicStoreWorkFlow_jas_StoreWorkFlowInterface
    class(BasicStoreWorkFlow), pointer :: jtarget => null()
  contains
    procedure :: jm_getStoreName_0 => BasicStoreWorkFlow_jas_StoreWorkFlowInterface_jm_getStoreName_0
  end type


contains

  function BasicStoreWorkFlow_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BasicStoreWorkFlow), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BasicStoreWorkFlow)
      jresult => object
    class is (BasicStoreWorkFlow_jas_StoreWorkFlowInterface)
      jresult => object%jtarget
    end select
  end function

  function BasicStoreWorkFlow_jas_StoreWorkFlowInterface_jnew(object) result(jresult)
    class(BasicStoreWorkFlow), target :: object
    class(BasicStoreWorkFlow_jas_StoreWorkFlowInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'BasicStoreWorkFlow'
    jresult%jtarget => object
  end function

  recursive function BasicStoreWorkFlow_jas_StoreWorkFlowInterface_jm_getStoreName_0(this) result(jresult)
    class(BasicStoreWorkFlow_jas_StoreWorkFlowInterface), target :: this
    character(len=:), allocatable :: jresult
    jresult = this%jtarget%jm_getStoreName_0()
  end function

  recursive function BasicStoreWorkFlow_jnew_2(j_propertiesHashMap, j_pageContext) result(this)
    class(HashMap), target, optional :: j_propertiesHashMap
    class(PageContext), target, optional :: j_pageContext
    class(BasicStoreWorkFlow), pointer :: this
    allocate(this)
    this%jclass = 'BasicStoreWorkFlow'
        continue ! super()
  end function

  recursive function BasicStoreWorkFlow_jm_getStoreName_0(this) result(jresult)
    class(BasicStoreWorkFlow), target :: this
    character(len=:), allocatable :: jresult
    class(HashMap), pointer :: jtemp1
    class(StoreFrontData), pointer :: jtemp2
        jtemp2 => StoreFrontData_jm_getInstance_0()
        jtemp1 => this%jm_getPropertiesHashMap_0()
        jresult = JR_toString(jtemp1%jm_get_1(jtemp2%f_NAME))
        return
  end function
end module BasicStoreWorkFlow_m

