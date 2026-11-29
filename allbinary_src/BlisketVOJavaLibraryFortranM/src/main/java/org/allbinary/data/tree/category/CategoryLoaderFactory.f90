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
! package org.allbinary.data.tree.category
module CategoryLoaderFactory_m
  use JR_m
  use CategoryFactoryInterface_m
  use LogUtil_m
  use CommonStrings_m
  use LogConfigTypeFactory_m
  use LogConfigTypes_m
  use CategoryLoader_m
  use CategoryLoaderInterface_m
  implicit none

  type, extends(JObject) :: CategoryLoaderFactory
  end type


contains

  function CategoryLoaderFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(CategoryLoaderFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (CategoryLoaderFactory)
      jresult => object
    end select
  end function

  recursive function CategoryLoaderFactory_jnew_0() result(this)
    class(CategoryLoaderFactory), pointer :: this
    allocate(this)
    this%jclass = 'CategoryLoaderFactory'
        continue
  end function

  recursive function CategoryLoaderFactory_jm_getInstance_1(j_categoryFactoryInterface) result(jresult)
    class(CategoryFactoryInterface), target, optional :: j_categoryFactoryInterface
    class(CategoryLoaderInterface), pointer :: jresult
    class(LogUtil), pointer :: j_logUtil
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
        j_logUtil => LogUtil_jm_getInstance_0()
        continue ! try
            jresult => CategoryLoader_jas_CategoryLoaderInterface_jnew(CategoryLoader_jnew_1(j_categoryFactoryInterface))
            return
  end function
end module CategoryLoaderFactory_m

