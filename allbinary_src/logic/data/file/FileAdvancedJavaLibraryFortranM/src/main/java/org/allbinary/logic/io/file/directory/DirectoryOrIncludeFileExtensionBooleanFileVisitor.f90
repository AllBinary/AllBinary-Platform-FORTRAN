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
module DirectoryOrIncludeFileExtensionBooleanFileVisitor_m
  use JR_m
  use AbFile_m
  use IncludeFileExtensionsBooleanFileVisitor_m
  use BasicArrayList_m
  use Boolean_m
  use String_m
  implicit none

  type, extends(IncludeFileExtensionsBooleanFileVisitor) :: DirectoryOrIncludeFileExtensionBooleanFileVisitor
    character(len=:), allocatable :: f_includesString
  contains
    procedure :: jm_visit_1 => DirectoryOrIncludeFileExtensionBooleanFileVisitor_jm_visit_1
  end type


contains

  function DirectoryOrIncludeFileExtensionBooleanFileVisitor_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(DirectoryOrIncludeFileExtensionBooleanFileVisitor), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (DirectoryOrIncludeFileExtensionBooleanFileVisitor)
      jresult => object
    end select
  end function

  recursive function DirectoryOrIncludeFileExtensionBooleanFileVisitor_jnew_1(j_filterStringBasicArrayList) result(this)
    class(BasicArrayList), target, optional :: j_filterStringBasicArrayList
    class(DirectoryOrIncludeFileExtensionBooleanFileVisitor), pointer :: this
    allocate(this)
    this%jclass = 'DirectoryOrIncludeFileExtensionBooleanFileVisitor'
    this%f_includesString = ''
    
        continue ! super()
        this%f_includesString = null()
  end function

  recursive function DirectoryOrIncludeFileExtensionBooleanFileVisitor_jnew_2(j_filterStringBasicArrayList, j_includesString) result(this)
    class(BasicArrayList), target, optional :: j_filterStringBasicArrayList
    character(len=*), intent(in) :: j_includesString
    class(DirectoryOrIncludeFileExtensionBooleanFileVisitor), pointer :: this
    allocate(this)
    this%jclass = 'DirectoryOrIncludeFileExtensionBooleanFileVisitor'
    this%f_includesString = ''
    
        continue ! super()
        this%f_includesString = j_includesString
  end function

  recursive function DirectoryOrIncludeFileExtensionBooleanFileVisitor_jm_visit_1(this, j_anyType) result(jresult)
    class(DirectoryOrIncludeFileExtensionBooleanFileVisitor), target :: this
    class(AbFile), target, optional :: j_anyType
    logical :: jresult
    character(len=:), allocatable :: jtemp1
    logical :: jsc_N68122
        if (j_anyType%jm_isDirectory_0()) then
            jresult = .true.
            return
        end if
        jsc_N68122 = .false.
        if (.not. jsc_N68122) then
            jtemp1 = j_anyType%jm_getAbsolutePath_0()
            jsc_N68122 = (JR_indexOf(jtemp1, this%f_includesString) >= 0)
        end if
        if (jsc_N68122) then
            jresult = this%IncludeFileExtensionsBooleanFileVisitor%jm_visit_1(j_anyType)
            return
        else
            jresult = .false.
            return
        end if
  end function
end module DirectoryOrIncludeFileExtensionBooleanFileVisitor_m

