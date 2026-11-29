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
! package org.allbinary.logic.io.file.filter
module BasicFileFilterUtil_m
  use JR_m
  use FileFilter_m
  use IncludeFileExtensionsBooleanFileVisitor_m
  use BasicArrayList_m
  use BasicArrayListD_m
  use VisitorFileFilter_m
  implicit none

  type, extends(JObject) :: BasicFileFilterUtil
  end type


contains

  function BasicFileFilterUtil_jcast(object) result(jresult)
    class(JObject), pointer, intent(in) :: object
    class(BasicFileFilterUtil), pointer :: jresult
    jresult => null()
    if (.not. associated(object)) return
    select type (object)
    class is (BasicFileFilterUtil)
      jresult => object
    end select
  end function

  recursive function BasicFileFilterUtil_jnew_0() result(this)
    class(BasicFileFilterUtil), pointer :: this
    allocate(this)
    this%jclass = 'BasicFileFilterUtil'
        continue
  end function

  recursive function BasicFileFilterUtil_jm_getInstance_1(j_extension) result(jresult)
    character(len=*), intent(in) :: j_extension
    class(FileFilter), pointer :: jresult
    class(BasicArrayList), pointer :: j_vector
    class(IncludeFileExtensionsBooleanFileVisitor), pointer :: j_includeFileExtensionsBooleanFileVisitor
    class(JObject), pointer :: jdiscardRef
    character(len=:), allocatable :: jdiscardString
    integer(4) :: jdiscardInt
    integer(8) :: jdiscardLong
    real(4) :: jdiscardFloat
    real(8) :: jdiscardDouble
    logical :: jdiscardBoolean
    integer(4), allocatable :: jdiscardIntArray(:)
        j_vector => BasicArrayListD_jnew_0()
        jdiscardBoolean = j_vector%jm_add_1(JR_boxString(j_extension))
        j_includeFileExtensionsBooleanFileVisitor => IncludeFileExtensionsBooleanFileVisitor_jnew_1(j_vector)
        jresult => FileFilter_jcast(VisitorFileFilter_jnew_1(j_includeFileExtensionsBooleanFileVisitor))
        return
  end function
end module BasicFileFilterUtil_m

