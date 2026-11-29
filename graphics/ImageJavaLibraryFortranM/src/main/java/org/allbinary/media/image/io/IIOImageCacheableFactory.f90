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
! package org.allbinary.media.image.io
module IIOImageCacheableFactory_m
  use JR_m
  use CacheableInterface_m
  use CacheableInterfaceFactoryInterface_m
  use IIOImageCacheable_m
  implicit none

  type, extends(CacheableInterfaceFactoryInterface) :: IIOImageCacheableFactory
  contains
    procedure :: jm_getInstance_1 => IIOImageCacheableFactory_jm_getInstance_1
  end type


contains

  function IIOImageCacheableFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(IIOImageCacheableFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (IIOImageCacheableFactory)
      jresult => object
    end select
  end function

  recursive function IIOImageCacheableFactory_jnew_0() result(this)
    class(IIOImageCacheableFactory), pointer :: this
    allocate(this)
    this%jclass = 'IIOImageCacheableFactory'
        continue
  end function

  recursive function IIOImageCacheableFactory_jm_getInstance_1(this, j_key) result(jresult)
    class(IIOImageCacheableFactory), target :: this
    class(JObject), target, optional :: j_key
    class(CacheableInterface), pointer :: jresult
        jresult => IIOImageCacheable_jnew_1(j_key)
        return
  end function
end module IIOImageCacheableFactory_m

