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
module ColorCacheable_m
  use JR_m
  use CacheableInterface_m
  use Integer_m
  use Color_m
  implicit none

  type, extends(CacheableInterface) :: ColorCacheable
    class(JObject), pointer :: f_key => null()
    class(Color), pointer :: f_color => null()
  contains
    procedure :: jm_getKey_0 => ColorCacheable_jm_getKey_0
    procedure :: jm_getColor_0 => ColorCacheable_jm_getColor_0
    procedure :: jm_setColor_1 => ColorCacheable_jm_setColor_1
  end type


contains

  function ColorCacheable_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(ColorCacheable), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (ColorCacheable)
      jresult => object
    end select
  end function

  recursive function ColorCacheable_jnew_1(j_key) result(this)
    class(JObject), target, optional :: j_key
    class(ColorCacheable), pointer :: this
    allocate(this)
    this%jclass = 'ColorCacheable'
    
    
        this%f_key => j_key
        this%f_color => Color_jnew_1(j_key%jm_intValue_0())
  end function

  recursive function ColorCacheable_jm_getKey_0(this) result(jresult)
    class(ColorCacheable), target :: this
    class(JObject), pointer :: jresult
        jresult => this%f_key
        return
  end function

  recursive function ColorCacheable_jm_getColor_0(this) result(jresult)
    class(ColorCacheable), target :: this
    class(Color), pointer :: jresult
        jresult => this%f_color
        return
  end function

  recursive subroutine ColorCacheable_jm_setColor_1(this, j_color)
    class(ColorCacheable), target :: this
    class(Color), target, optional :: j_color
        this%f_color => j_color
  end subroutine
end module ColorCacheable_m

