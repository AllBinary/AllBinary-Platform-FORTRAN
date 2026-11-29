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
! package org.allbinary.graphics.color
module ColorCacheableFactory_m
  use JR_m
  use CacheableInterface_m
  use CacheableInterfaceFactoryInterface_m
  use ColorCacheable_m
  implicit none

  type, extends(CacheableInterfaceFactoryInterface) :: ColorCacheableFactory
  contains
    procedure :: jm_getInstance_1 => ColorCacheableFactory_jm_getInstance_1
  end type


contains

  function ColorCacheableFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ColorCacheableFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ColorCacheableFactory)
      jresult => object
    end select
  end function

  recursive function ColorCacheableFactory_jnew_0() result(this)
    class(ColorCacheableFactory), pointer :: this
    allocate(this)
    this%jclass = 'ColorCacheableFactory'
        continue
  end function

  recursive function ColorCacheableFactory_jm_getInstance_1(this, j_key) result(jresult)
    class(ColorCacheableFactory), target :: this
    class(JObject), target, optional :: j_key
    class(CacheableInterface), pointer :: jresult
        jresult => ColorCacheable_jnew_1(j_key)
        return
  end function
end module ColorCacheableFactory_m

