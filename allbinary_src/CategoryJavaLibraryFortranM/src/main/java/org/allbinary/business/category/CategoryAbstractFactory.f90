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
! package org.allbinary.business.category
module CategoryAbstractFactory_m
  use JR_m
  use HashMap_m
  use CategoryPropertiesFactory_m
  use CategoryPropertiesFactoryInterface_m
  use LogUtil_m
  use AbPath_m
  use CommonStrings_m
  use Node_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use CategoryFactoryInterface_m
  use CategoryInterface_m
  use Category_m
  implicit none

  type, extends(CategoryFactoryInterface) :: CategoryAbstractFactory
    class(LogUtil), pointer :: f_logUtil => null()
    class(CommonStrings), pointer :: f_commonStrings => null()
  contains
    procedure :: jm_getRootInstance_0 => CategoryAbstractFactory_jm_getRootInstance_0
    procedure :: jm_getRootInstance_1 => CategoryAbstractFactory_jm_getRootInstance_1
    procedure :: jm_getRootInstanceFromNode_1 => CategoryAbstractFactory_jm_getRootInstanceFromNode_1
    procedure :: jm_getInstance_1 => CategoryAbstractFactory_jm_getInstance_1
    procedure :: jm_getInstance_3 => CategoryAbstractFactory_jm_getInstance_3
    procedure :: jm_getInstance_1b => CategoryAbstractFactory_jm_getInstance_1b
    procedure :: jm_getInstance_3b => CategoryAbstractFactory_jm_getInstance_3b
    procedure :: jm_getInstance_3c => CategoryAbstractFactory_jm_getInstance_3c
  end type


contains

  function CategoryAbstractFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CategoryAbstractFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CategoryAbstractFactory)
      jresult => object
    end select
  end function

  recursive function CategoryAbstractFactory_jnew_0() result(this)
    class(CategoryAbstractFactory), pointer :: this
    allocate(this)
    this%jclass = 'CategoryAbstractFactory'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    this%f_commonStrings => CommonStrings_jm_getInstance_0()
        continue
  end function

  recursive function CategoryAbstractFactory_jm_getRootInstance_0(this) result(jresult)
    class(CategoryAbstractFactory), target :: this
    class(CategoryInterface), pointer :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function CategoryAbstractFactory_jm_getRootInstance_1(this, j_categoryPath) result(jresult)
    class(CategoryAbstractFactory), target :: this
    class(AbPath), target, optional :: j_categoryPath
    class(CategoryInterface), pointer :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function CategoryAbstractFactory_jm_getRootInstanceFromNode_1(this, j_node) result(jresult)
    class(CategoryAbstractFactory), target :: this
    class(Node), target, optional :: j_node
    class(CategoryInterface), pointer :: jresult
        error stop JR_toString(JR_newJObject('RuntimeException'))
  end function

  recursive function CategoryAbstractFactory_jm_getInstance_1(this, j_categoryName) result(jresult)
    class(CategoryAbstractFactory), target :: this
    character(len=*), intent(in) :: j_categoryName
    class(CategoryInterface), pointer :: jresult
    class(CategoryPropertiesFactoryInterface), pointer :: j_categoryPropertiesFactoryInterface
    class(LogConfigTypeFactory), pointer :: jtemp1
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
            associate (jstatic_N70453 => LogConfigTypes_jstatic_LOGGING())
            jtemp1 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N70453%jm_contains_1(jtemp1%f_CATEGORY)) then
                call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, 'getInstance(String)')
            end if
            end associate
            j_categoryPropertiesFactoryInterface => CategoryPropertiesFactoryInterface_jcast(CategoryPropertiesFactory_jnew_1(j_categoryName))
            jresult => CategoryInterface_jcast(Category_jnew_1(j_categoryPropertiesFactoryInterface))
            return
  end function

  recursive function CategoryAbstractFactory_jm_getInstance_3(this, j_rootCategoryInterface, j_parentCategoryInterface, j_categoryName) result(jresult)
    class(CategoryAbstractFactory), target :: this
    class(CategoryInterface), target, optional :: j_rootCategoryInterface
    class(CategoryInterface), target, optional :: j_parentCategoryInterface
    character(len=*), intent(in) :: j_categoryName
    class(CategoryInterface), pointer :: jresult
    class(CategoryPropertiesFactoryInterface), pointer :: j_categoryPropertiesFactoryInterface
    class(LogConfigTypeFactory), pointer :: jtemp3
    class(LogConfigTypeFactory), pointer :: jtemp4
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            associate (jstatic_N70893 => LogConfigTypes_jstatic_LOGGING())
            jtemp3 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N70893%jm_contains_1(jtemp3%f_CATEGORY)) then
                call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, 'getInstance(CategoryInterface, CategoryInterface, String)')
            end if
            end associate
            j_categoryPropertiesFactoryInterface => CategoryPropertiesFactoryInterface_jcast(CategoryPropertiesFactory_jnew_1(j_categoryName))
            jresult => CategoryInterface_jcast(Category_jnew_3(j_rootCategoryInterface, j_parentCategoryInterface, j_categoryPropertiesFactoryInterface))
            return
  end function

  recursive function CategoryAbstractFactory_jm_getInstance_1b(this, j_node) result(jresult)
    class(CategoryAbstractFactory), target :: this
    class(Node), target, optional :: j_node
    class(CategoryInterface), pointer :: jresult
    class(CategoryPropertiesFactoryInterface), pointer :: j_categoryPropertiesFactoryInterface
    class(LogConfigTypeFactory), pointer :: jtemp5
    class(LogConfigTypeFactory), pointer :: jtemp6
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            associate (jstatic_N71383 => LogConfigTypes_jstatic_LOGGING())
            jtemp5 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N71383%jm_contains_1(jtemp5%f_CATEGORY)) then
                call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, 'getInstance(Node)')
            end if
            end associate
            j_categoryPropertiesFactoryInterface => CategoryPropertiesFactoryInterface_jcast(CategoryPropertiesFactory_jnew_1(j_node))
            jresult => CategoryInterface_jcast(Category_jnew_1(j_categoryPropertiesFactoryInterface))
            return
  end function

  recursive function CategoryAbstractFactory_jm_getInstance_3b(this, j_rootCategoryInterface, j_parentCategoryInterface, j_node) result(jresult)
    class(CategoryAbstractFactory), target :: this
    class(CategoryInterface), target, optional :: j_rootCategoryInterface
    class(CategoryInterface), target, optional :: j_parentCategoryInterface
    class(Node), target, optional :: j_node
    class(CategoryInterface), pointer :: jresult
    class(CategoryPropertiesFactoryInterface), pointer :: j_categoryPropertiesFactoryInterface
    class(LogConfigTypeFactory), pointer :: jtemp7
    class(LogConfigTypeFactory), pointer :: jtemp8
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            associate (jstatic_N71819 => LogConfigTypes_jstatic_LOGGING())
            jtemp7 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N71819%jm_contains_1(jtemp7%f_CATEGORY)) then
                call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, 'getInstance(CategoryInterface, CategoryInterface, Node)')
            end if
            end associate
            j_categoryPropertiesFactoryInterface => CategoryPropertiesFactoryInterface_jcast(CategoryPropertiesFactory_jnew_1(j_node))
            jresult => CategoryInterface_jcast(Category_jnew_3(j_rootCategoryInterface, j_parentCategoryInterface, j_categoryPropertiesFactoryInterface))
            return
  end function

  recursive function CategoryAbstractFactory_jm_getInstance_3c(this, j_rootCategoryInterface, j_parentCategoryInterface, j_categoryPropertiesHashMap) result(jresult)
    class(CategoryAbstractFactory), target :: this
    class(CategoryInterface), target, optional :: j_rootCategoryInterface
    class(CategoryInterface), target, optional :: j_parentCategoryInterface
    class(HashMap), target, optional :: j_categoryPropertiesHashMap
    class(CategoryInterface), pointer :: jresult
    class(CategoryPropertiesFactoryInterface), pointer :: j_categoryPropertiesFactoryInterface
    class(LogConfigTypeFactory), pointer :: jtemp9
    class(LogConfigTypeFactory), pointer :: jtemp10
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        continue ! try
            associate (jstatic_N72306 => LogConfigTypes_jstatic_LOGGING())
            jtemp9 => LogConfigTypeFactory_jm_getInstance_0()
            if (jstatic_N72306%jm_contains_1(jtemp9%f_CATEGORY)) then
                call this%f_logUtil%jm_putF_3(this%f_commonStrings%f_START, this, 'getInstance(CategoryInterface, CategoryInterface, HashMap)')
            end if
            end associate
            j_categoryPropertiesFactoryInterface => CategoryPropertiesFactoryInterface_jcast(CategoryPropertiesFactory_jnew_1(j_categoryPropertiesHashMap))
            jresult => CategoryInterface_jcast(Category_jnew_3(j_rootCategoryInterface, j_parentCategoryInterface, j_categoryPropertiesFactoryInterface))
            return
  end function
end module CategoryAbstractFactory_m

