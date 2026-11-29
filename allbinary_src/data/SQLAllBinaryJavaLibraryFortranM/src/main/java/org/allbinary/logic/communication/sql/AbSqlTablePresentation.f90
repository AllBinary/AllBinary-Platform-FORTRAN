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
! package org.allbinary.logic.communication.sql
module AbSqlTablePresentation_m
  use JR_m
  use DbConnectionInfo_m
  use AbSqlBasic_m
  implicit none

  type, extends(AbSqlBasic) :: AbSqlTablePresentation
  end type


contains

  function AbSqlTablePresentation_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(AbSqlTablePresentation), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (AbSqlTablePresentation)
      jresult => object
    end select
  end function

  recursive function AbSqlTablePresentation_jnew_1(j_databaseConnectionInfoInterface) result(this)
    class(DbConnectionInfo), target, optional :: j_databaseConnectionInfoInterface
    class(AbSqlTablePresentation), pointer :: this
    allocate(this)
    this%jclass = 'AbSqlTablePresentation'
        continue ! super()
  end function
end module AbSqlTablePresentation_m

