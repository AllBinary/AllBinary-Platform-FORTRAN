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
! package org.allbinary.logic.communication.smtp.queue
module FileEmailQueue_m
  use JR_m
  use DomDocumentQueueInterface_m
  implicit none

  type, extends(JObject) :: FileEmailQueue
    class(DomDocumentQueueInterface), pointer :: f_domDocumentQueueInterface => null()
  end type


contains

  function FileEmailQueue_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(FileEmailQueue), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (FileEmailQueue)
      jresult => object
    end select
  end function

  recursive function FileEmailQueue_jnew_0() result(this)
    class(FileEmailQueue), pointer :: this
    allocate(this)
    this%jclass = 'FileEmailQueue'
    
        continue
  end function
end module FileEmailQueue_m

