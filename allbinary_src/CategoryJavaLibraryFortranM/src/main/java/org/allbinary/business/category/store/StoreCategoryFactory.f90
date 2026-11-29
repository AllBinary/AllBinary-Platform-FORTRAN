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
! package org.allbinary.business.category.store
module StoreCategoryFactory_m
  use JR_m
  use Category_m
  use CategoryAbstractFactory_m
  use CategoryFactoryInterface_m
  use CategoryInterface_m
  use CategoryUtil_m
  use CategoryPropertiesFactoryInterface_m
  use RootStoreCategoryPropertiesFactory_m
  use LogUtil_m
  use AbPath_m
  use StringUtil_m
  use TransformInfoInterface_m
  use Node_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  implicit none

  type, extends(CategoryAbstractFactory) :: StoreCategoryFactory
    class(TransformInfoInterface), pointer :: f_transformInfoInterface => null()
  contains
    procedure :: jm_getRootInstance_0 => StoreCategoryFactory_jm_getRootInstance_0
    procedure :: jm_getRootInstance_1 => StoreCategoryFactory_jm_getRootInstance_1
    procedure :: jm_getRootInstanceFromNode_1 => StoreCategoryFactory_jm_getRootInstanceFromNode_1
  end type

  ! StoreCategoryFactory used as a CategoryFactoryInterface
  type, extends(CategoryFactoryInterface) :: StoreCategoryFactory_jas_CategoryFactoryInterface
    class(StoreCategoryFactory), pointer :: jtarget => null()
  contains
    procedure :: jm_getRootInstance_0 => StoreCategoryFactory_jas_CategoryFactoryInterface_jm_g_248069fd
    procedure :: jm_getRootInstance_1 => StoreCategoryFactory_jas_CategoryFactoryInterface_jm_g_248069fe
    procedure :: jm_getRootInstanceFromNode_1 => StoreCategoryFactory_jas_CategoryFactoryInterface_jm_g_b8308bea
  end type


contains

  function StoreCategoryFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(StoreCategoryFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (StoreCategoryFactory)
      jresult => object
    class is (StoreCategoryFactory_jas_CategoryFactoryInterface)
      jresult => object%jtarget
    end select
  end function

  function StoreCategoryFactory_jas_CategoryFactoryInterface_jnew(object) result(jresult)
    class(StoreCategoryFactory), target :: object
    class(StoreCategoryFactory_jas_CategoryFactoryInterface), pointer :: jresult
    allocate(jresult)
    jresult%jclass = 'StoreCategoryFactory'
    jresult%jtarget => object
  end function

  recursive function StoreCategoryFactory_jas_CategoryFactoryInterface_jm_g_248069fd(this) result(jresult)
    class(StoreCategoryFactory_jas_CategoryFactoryInterface), target :: this
    class(CategoryInterface), pointer :: jresult
    jresult => this%jtarget%jm_getRootInstance_0()
  end function

  recursive function StoreCategoryFactory_jas_CategoryFactoryInterface_jm_g_248069fe(this, j_categoryPath) result(jresult)
    class(StoreCategoryFactory_jas_CategoryFactoryInterface), target :: this
    class(AbPath), target, optional :: j_categoryPath
    class(CategoryInterface), pointer :: jresult
    jresult => this%jtarget%jm_getRootInstance_1(j_categoryPath)
  end function

  recursive function StoreCategoryFactory_jas_CategoryFactoryInterface_jm_g_b8308bea(this, j_node) result(jresult)
    class(StoreCategoryFactory_jas_CategoryFactoryInterface), target :: this
    class(Node), target, optional :: j_node
    class(CategoryInterface), pointer :: jresult
    jresult => this%jtarget%jm_getRootInstanceFromNode_1(j_node)
  end function

  recursive function StoreCategoryFactory_jnew_1(j_transformInfoInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(StoreCategoryFactory), pointer :: this
    class(LogConfigTypeFactory), pointer :: jtemp1
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
    allocate(this)
    this%jclass = 'StoreCategoryFactory'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
        associate (jstatic_N70816 => LogConfigTypes_jstatic_LOGGING())
        jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
        if (jstatic_N70816%jm_contains_1(jtemp1%f_CATEGORY)) then
            call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, 'StoreCategoryFactory(TransformInfoInterface transformInfoInterface)')
        end if
        end associate
        this%f_transformInfoInterface => j_transformInfoInterface
  end function

  recursive function StoreCategoryFactory_jm_getRootInstance_0(this) result(jresult)
    class(StoreCategoryFactory), target :: this
    class(CategoryInterface), pointer :: jresult
    class(CategoryPropertiesFactoryInterface), pointer :: j_categoryPropertiesFactoryInterface
    class(LogConfigTypeFactory), pointer :: jtemp2
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_categoryPropertiesFactoryInterface => CategoryPropertiesFactoryInterface_jcast(RootStoreCategoryPropertiesFactory_jnew_1(this%f_transformInfoInterface))
            jresult => CategoryInterface_jcast(Category_jnew_1(j_categoryPropertiesFactoryInterface))
            return
  end function

  recursive function StoreCategoryFactory_jm_getRootInstance_1(this, j_categoryPath) result(jresult)
    class(StoreCategoryFactory), target :: this
    class(AbPath), target, optional :: j_categoryPath
    class(CategoryInterface), pointer :: jresult
    integer(4) :: j_level
    class(CategoryPropertiesFactoryInterface), pointer :: j_categoryPropertiesFactoryInterface
    class(LogConfigTypeFactory), pointer :: jtemp3
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_level = CategoryUtil_jm_getPathLevel_1(j_categoryPath)
            j_categoryPropertiesFactoryInterface => CategoryPropertiesFactoryInterface_jcast(RootStoreCategoryPropertiesFactory_jnew_2(this%f_transformInfoInterface, j_categoryPath))
            jresult => CategoryInterface_jcast(Category_jnew_2(j_categoryPropertiesFactoryInterface, j_level))
            return
  end function

  recursive function StoreCategoryFactory_jm_getRootInstanceFromNode_1(this, j_node) result(jresult)
    class(StoreCategoryFactory), target :: this
    class(Node), target, optional :: j_node
    class(CategoryInterface), pointer :: jresult
    class(CategoryPropertiesFactoryInterface), pointer :: j_categoryPropertiesFactoryInterface
    class(AbPath), pointer :: j_categoryPath
    integer(4) :: j_level
    class(StringUtil), pointer :: jtemp4
    class(LogConfigTypeFactory), pointer :: jtemp5
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            j_categoryPropertiesFactoryInterface => CategoryPropertiesFactoryInterface_jcast(RootStoreCategoryPropertiesFactory_jnew_2(this%f_transformInfoInterface, j_node))
            jtemp4 => StringUtil_jm_getInstance_0()
            j_categoryPath => AbPath_jnew_2(CategoryUtil_jm_getNameFromNode_1(j_node), jtemp4%f_EMPTY_STRING)
            j_level = CategoryUtil_jm_getPathLevel_1(j_categoryPath)
            jresult => CategoryInterface_jcast(Category_jnew_2(j_categoryPropertiesFactoryInterface, j_level))
            return
  end function
end module StoreCategoryFactory_m

