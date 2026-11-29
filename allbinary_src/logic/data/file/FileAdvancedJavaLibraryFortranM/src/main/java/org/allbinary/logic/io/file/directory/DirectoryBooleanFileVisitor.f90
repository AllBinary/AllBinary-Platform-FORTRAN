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
! package org.allbinary.logic.io.file.directory
module DirectoryBooleanFileVisitor_m
  use JR_m
  use AbFile_m
  use VisitorInterface_m
  use Boolean_m
  implicit none

  type, extends(VisitorInterface) :: DirectoryBooleanFileVisitor
  contains
    procedure :: jm_visit_1 => DirectoryBooleanFileVisitor_jm_visit_1
    procedure :: jm_visit_1b => DirectoryBooleanFileVisitor_jm_visit_1b
  end type


contains

  function DirectoryBooleanFileVisitor_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(DirectoryBooleanFileVisitor), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (DirectoryBooleanFileVisitor)
      jresult => object
    end select
  end function

  recursive function DirectoryBooleanFileVisitor_jnew_0() result(this)
    class(DirectoryBooleanFileVisitor), pointer :: this
    allocate(this)
    this%jclass = 'DirectoryBooleanFileVisitor'
        continue
  end function

  recursive function DirectoryBooleanFileVisitor_jm_visit_1(this, j_anyType) result(jresult)
    class(DirectoryBooleanFileVisitor), target :: this
    class(JObject), target, optional :: j_anyType
    class(JObject), pointer :: jresult
        jresult => this%jm_visit_1b(AbFile_jcast(j_anyType))
        return
  end function

  recursive function DirectoryBooleanFileVisitor_jm_visit_1b(this, j_anyType) result(jresult)
    class(DirectoryBooleanFileVisitor), target :: this
    class(AbFile), target, optional :: j_anyType
    logical :: jresult
        if (j_anyType%jm_isDirectory_0()) then
            jresult = .true.
            return
        end if
        jresult = .false.
        return
  end function
end module DirectoryBooleanFileVisitor_m

