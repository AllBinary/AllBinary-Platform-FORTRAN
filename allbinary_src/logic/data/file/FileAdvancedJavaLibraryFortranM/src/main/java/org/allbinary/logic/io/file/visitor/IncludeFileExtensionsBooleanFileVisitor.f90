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
! package org.allbinary.logic.io.file.visitor
module IncludeFileExtensionsBooleanFileVisitor_m
  use JR_m
  use AbFile_m
  use BasicArrayList_m
  use Boolean_m
  use BooleanFileVisitor_m
  implicit none

  type, extends(BooleanFileVisitor) :: IncludeFileExtensionsBooleanFileVisitor
  contains
    procedure :: jm_visit_1 => IncludeFileExtensionsBooleanFileVisitor_jm_visit_1
    procedure :: jm_visit_2 => IncludeFileExtensionsBooleanFileVisitor_jm_visit_2
  end type


contains

  function IncludeFileExtensionsBooleanFileVisitor_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(IncludeFileExtensionsBooleanFileVisitor), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (IncludeFileExtensionsBooleanFileVisitor)
      jresult => object
    end select
  end function

  recursive function IncludeFileExtensionsBooleanFileVisitor_jnew_1(j_filterStringBasicArrayList) result(this)
    class(BasicArrayList), target, optional :: j_filterStringBasicArrayList
    class(IncludeFileExtensionsBooleanFileVisitor), pointer :: this
    allocate(this)
    this%jclass = 'IncludeFileExtensionsBooleanFileVisitor'
        continue ! super()
  end function

  recursive function IncludeFileExtensionsBooleanFileVisitor_jm_visit_1(this, j_anyType) result(jresult)
    class(IncludeFileExtensionsBooleanFileVisitor), target :: this
    class(AbFile), target, optional :: j_anyType
    logical :: jresult
    class(BasicArrayList), pointer :: jtemp1
        jtemp1 => this%jm_getFilterStringBasicArrayList_0()
        if ((jtemp1%jm_size_0() == 0)) then
            jresult = .false.
            return
        end if
        jresult = this%BooleanFileVisitor%jm_visit_1(j_anyType)
        return
  end function

  recursive function IncludeFileExtensionsBooleanFileVisitor_jm_visit_2(this, j_file, j_fileNameString) result(jresult)
    class(IncludeFileExtensionsBooleanFileVisitor), target :: this
    class(AbFile), target, optional :: j_file
    character(len=*), intent(in) :: j_fileNameString
    logical :: jresult
    character(len=:), allocatable :: j_fileNameAndExtension
    integer(4) :: j_startIndex
    character(len=:), allocatable :: j_fileName
        j_fileNameAndExtension = j_file%jm_getPath_0()
        if ((len(j_fileNameAndExtension) > len(j_fileNameString))) then
            j_startIndex = (len(j_fileNameAndExtension) - len(j_fileNameString))
            j_fileName = JR_substring(j_fileNameAndExtension, j_startIndex)
            if ((JR_compareTo(j_fileName, j_fileNameString) == 0)) then
                jresult = .true.
                return
            end if
        end if
        jresult = .false.
        return
  end function
end module IncludeFileExtensionsBooleanFileVisitor_m

