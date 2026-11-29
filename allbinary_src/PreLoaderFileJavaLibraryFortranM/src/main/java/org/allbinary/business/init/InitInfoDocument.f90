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
! package org.allbinary.business.init
module InitInfoDocument_m
  use JR_m
  use Document_m
  implicit none

  type, extends(JObject) :: InitInfoDocument
    class(Document), pointer :: f_initInfoDocument => null()
  end type


contains

  function InitInfoDocument_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(InitInfoDocument), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (InitInfoDocument)
      jresult => object
    end select
  end function

  recursive function InitInfoDocument_jnew_0() result(this)
    class(InitInfoDocument), pointer :: this
    allocate(this)
    this%jclass = 'InitInfoDocument'
    
        continue
  end function
end module InitInfoDocument_m

