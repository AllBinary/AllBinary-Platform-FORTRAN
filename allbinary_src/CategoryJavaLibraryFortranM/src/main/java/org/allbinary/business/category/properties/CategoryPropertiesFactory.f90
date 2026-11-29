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
! package org.allbinary.business.category.properties
module CategoryPropertiesFactory_m
  use JR_m
  use HashMap_m
  use LogUtil_m
  use CommonStrings_m
  use Node_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use CategoryPropertiesFactoryInterface_m
  use CategoryPropertiesInterface_m
  use CategoryProperties_m
  implicit none

  type, extends(CategoryPropertiesFactoryInterface) :: CategoryPropertiesFactory
    class(LogUtil), pointer :: f_logUtil => null()
    class(CategoryPropertiesInterface), pointer :: f_categoryPropertiesInterface => null()
  contains
    procedure :: jm_getInstance_0 => CategoryPropertiesFactory_jm_getInstance_0
  end type


contains

  function CategoryPropertiesFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CategoryPropertiesFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CategoryPropertiesFactory)
      jresult => object
    end select
  end function

  recursive function CategoryPropertiesFactory_jnew_1(j_name) result(this)
    character(len=*), intent(in) :: j_name
    class(CategoryPropertiesFactory), pointer :: this
    allocate(this)
    this%jclass = 'CategoryPropertiesFactory'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
        this%f_categoryPropertiesInterface => CategoryPropertiesInterface_jcast(CategoryProperties_jnew_1(j_name))
  end function

  recursive function CategoryPropertiesFactory_jnew_1b(j_node) result(this)
    class(Node), target, optional :: j_node
    class(CategoryPropertiesFactory), pointer :: this
    allocate(this)
    this%jclass = 'CategoryPropertiesFactory'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
        this%f_categoryPropertiesInterface => CategoryPropertiesInterface_jcast(CategoryProperties_jnew_1(j_node))
  end function

  recursive function CategoryPropertiesFactory_jnew_1c(j_categoryPropertiesHashMap) result(this)
    class(HashMap), target, optional :: j_categoryPropertiesHashMap
    class(CategoryPropertiesFactory), pointer :: this
    allocate(this)
    this%jclass = 'CategoryPropertiesFactory'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
        this%f_categoryPropertiesInterface => CategoryPropertiesInterface_jcast(CategoryProperties_jnew_1(j_categoryPropertiesHashMap))
  end function

  recursive function CategoryPropertiesFactory_jm_getInstance_0(this) result(jresult)
    class(CategoryPropertiesFactory), target :: this
    class(CategoryPropertiesInterface), pointer :: jresult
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
            jresult => CategoryPropertiesInterface_jcast(this%f_categoryPropertiesInterface)
            return
  end function
end module CategoryPropertiesFactory_m

