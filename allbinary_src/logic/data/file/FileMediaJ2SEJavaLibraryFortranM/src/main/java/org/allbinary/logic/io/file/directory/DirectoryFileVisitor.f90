! 
! AllBinary Open License Version 1 
! Copyright (c) 2002 AllBinary 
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
module DirectoryFileVisitor_m
  use JR_m
  use File_m
  use FileFilter_m
  use VisitorInterface_m
  use Boolean_m
  implicit none

  type, extends(VisitorInterface) :: DirectoryFileVisitor
  contains
    procedure :: jm_accept_1 => DirectoryFileVisitor_jm_accept_1
    procedure :: jm_visit_1 => DirectoryFileVisitor_jm_visit_1
  end type


contains

  function DirectoryFileVisitor_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(DirectoryFileVisitor), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (DirectoryFileVisitor)
      jresult => object
    end select
  end function

  recursive function DirectoryFileVisitor_jnew_0() result(this)
    class(DirectoryFileVisitor), pointer :: this
    allocate(this)
    this%jclass = 'DirectoryFileVisitor'
        continue
  end function

  recursive function DirectoryFileVisitor_jm_accept_1(this, j_arg0) result(jresult)
    class(DirectoryFileVisitor), target :: this
    class(File), target, optional :: j_arg0
    logical :: jresult
        jresult = JR_unboxBoolean(this%jm_visit_1(j_arg0))%jm_booleanValue_0()
        return
  end function

  recursive function DirectoryFileVisitor_jm_visit_1(this, j_anyType) result(jresult)
    class(DirectoryFileVisitor), target :: this
    class(JObject), target, optional :: j_anyType
    class(JObject), pointer :: jresult
    class(File), pointer :: j_file
    integer(4) :: j_index
    class(File), pointer :: j_aFile
        j_file => File_jcast(j_anyType)
        j_index = 1
        j_aFile => j_file%jm_getParentFile_0()
        do while (associated((j_aFile => j_aFile%jm_getParentFile_0())))
            j_index = j_index + 1
        end do
        if ((j_file%jm_isDirectory_0() .and. (j_index < 5))) then
            jresult => .true.
            return
        end if
        jresult => .false.
        return
  end function
end module DirectoryFileVisitor_m

