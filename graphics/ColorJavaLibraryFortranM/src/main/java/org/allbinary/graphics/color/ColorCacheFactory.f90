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
module ColorCacheFactory_m
  use JR_m
  use LogUtil_m
  use AutomaticCacheInterface_m
  use AutomaticCacheInterfaceFactory_m
  use CachePolicyFactory_m
  use CacheTypeFactory_m
  use CommonStrings_m
  use ColorCacheableFactory_m
  implicit none

  type, extends(JObject) :: ColorCacheFactory
  end type

  class(AutomaticCacheInterface), pointer, save :: ColorCacheFactory_jcell_cacheInterface => null()
  logical, save :: ColorCacheFactory_jset_cacheInterface = .false.

contains

  function ColorCacheFactory_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ColorCacheFactory), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ColorCacheFactory)
      jresult => object
    end select
  end function

  function ColorCacheFactory_jstatic_cacheInterface() result(jresult)
    class(AutomaticCacheInterface), pointer :: jresult
    if (.not. ColorCacheFactory_jset_cacheInterface) then
      ColorCacheFactory_jset_cacheInterface = .true.
      ColorCacheFactory_jcell_cacheInterface => null()
    end if
    jresult => ColorCacheFactory_jcell_cacheInterface
  end function

  subroutine ColorCacheFactory_jsetstatic_cacheInterface(jvalue)
    class(AutomaticCacheInterface), target, optional :: jvalue
    ColorCacheFactory_jset_cacheInterface = .true.
    if (present(jvalue)) then
      ColorCacheFactory_jcell_cacheInterface => jvalue
    else
      ColorCacheFactory_jcell_cacheInterface => null()
    end if
  end subroutine

  recursive function ColorCacheFactory_jnew_0() result(this)
    class(ColorCacheFactory), pointer :: this
    allocate(this)
    this%jclass = 'ColorCacheFactory'
        continue
  end function

  recursive function ColorCacheFactory_jm_getInstance_0() result(jresult)
    class(AutomaticCacheInterface), pointer :: jresult
        jresult => ColorCacheFactory_jstatic_cacheInterface()
        return
  end function
end module ColorCacheFactory_m

