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
! package org.allbinary.business.category.properties.root.store.theme
module RootStoreThemeCategoryPropertiesFactory_m
  use JR_m
  use HashMap_m
  use CategoryPropertiesFactoryInterface_m
  use CategoryPropertiesInterface_m
  use LogUtil_m
  use AbPath_m
  use TransformInfoInterface_m
  use CommonStrings_m
  use Node_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use RootStoreThemeCategoryProperties_m
  implicit none

  type, extends(CategoryPropertiesFactoryInterface) :: RootStoreThemeCategoryPropertiesFactory
    class(LogUtil), pointer :: f_logUtil => null()
    class(CategoryPropertiesInterface), pointer :: f_categoryPropertiesInterface => null()
  contains
    procedure :: jm_getInstance_0 => RootStoreThemeCategoryPropertiesFactory_jm_getInstance_0
  end type


contains

  function RootStoreThemeCategoryPropertiesFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(RootStoreThemeCategoryPropertiesFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (RootStoreThemeCategoryPropertiesFactory)
      jresult => object
    end select
  end function

  recursive function RootStoreThemeCategoryPropertiesFactory_jnew_1(j_transformInfoInterface) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(RootStoreThemeCategoryPropertiesFactory), pointer :: this
    allocate(this)
    this%jclass = 'RootStoreThemeCategoryPropertiesFactory'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
        this%f_categoryPropertiesInterface => CategoryPropertiesInterface_jcast(RootStoreThemeCategoryProperties_jnew_1(j_transformInfoInterface))
  end function

  recursive function RootStoreThemeCategoryPropertiesFactory_jnew_2(j_transformInfoInterface, j_abPath) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(AbPath), target, optional :: j_abPath
    class(RootStoreThemeCategoryPropertiesFactory), pointer :: this
    allocate(this)
    this%jclass = 'RootStoreThemeCategoryPropertiesFactory'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
        this%f_categoryPropertiesInterface => CategoryPropertiesInterface_jcast(RootStoreThemeCategoryProperties_jnew_2(j_transformInfoInterface, j_abPath))
  end function

  recursive function RootStoreThemeCategoryPropertiesFactory_jnew_2b(j_transformInfoInterface, j_node) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(Node), target, optional :: j_node
    class(RootStoreThemeCategoryPropertiesFactory), pointer :: this
    allocate(this)
    this%jclass = 'RootStoreThemeCategoryPropertiesFactory'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
        this%f_categoryPropertiesInterface => CategoryPropertiesInterface_jcast(RootStoreThemeCategoryProperties_jnew_2(j_transformInfoInterface, j_node))
  end function

  recursive function RootStoreThemeCategoryPropertiesFactory_jnew_2c(j_transformInfoInterface, j_categoryPropertiesHashMap) result(this)
    class(TransformInfoInterface), target, optional :: j_transformInfoInterface
    class(HashMap), target, optional :: j_categoryPropertiesHashMap
    class(RootStoreThemeCategoryPropertiesFactory), pointer :: this
    allocate(this)
    this%jclass = 'RootStoreThemeCategoryPropertiesFactory'
    this%f_logUtil => LogUtil_jm_getInstance_0()
    
        this%f_categoryPropertiesInterface => CategoryPropertiesInterface_jcast(RootStoreThemeCategoryProperties_jnew_2(j_transformInfoInterface, j_categoryPropertiesHashMap))
  end function

  recursive function RootStoreThemeCategoryPropertiesFactory_jm_getInstance_0(this) result(jresult)
    class(RootStoreThemeCategoryPropertiesFactory), target :: this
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
end module RootStoreThemeCategoryPropertiesFactory_m

