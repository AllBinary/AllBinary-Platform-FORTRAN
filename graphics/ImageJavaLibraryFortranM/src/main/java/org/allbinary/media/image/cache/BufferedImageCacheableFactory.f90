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
! package org.allbinary.media.image.cache
module BufferedImageCacheableFactory_m
  use JR_m
  use CacheableInterface_m
  use CacheableInterfaceFactoryInterface_m
  use BufferedImageCacheable_m
  use BufferedImageInfo_m
  implicit none

  type, extends(CacheableInterfaceFactoryInterface) :: BufferedImageCacheableFactory
  contains
    procedure :: jm_getInstance_1 => BufferedImageCacheableFactory_jm_getInstance_1
  end type


contains

  function BufferedImageCacheableFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BufferedImageCacheableFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BufferedImageCacheableFactory)
      jresult => object
    end select
  end function

  recursive function BufferedImageCacheableFactory_jnew_0() result(this)
    class(BufferedImageCacheableFactory), pointer :: this
    allocate(this)
    this%jclass = 'BufferedImageCacheableFactory'
        continue
  end function

  recursive function BufferedImageCacheableFactory_jm_getInstance_1(this, j_key) result(jresult)
    class(BufferedImageCacheableFactory), target :: this
    class(JObject), target, optional :: j_key
    class(CacheableInterface), pointer :: jresult
        jresult => BufferedImageCacheable_jnew_1(BufferedImageInfo_jcast(j_key))
        return
  end function
end module BufferedImageCacheableFactory_m

