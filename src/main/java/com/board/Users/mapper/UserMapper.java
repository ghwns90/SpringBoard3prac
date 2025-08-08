package com.board.Users.mapper;

import java.util.List;

import org.apache.ibatis.annotations.Mapper;

import com.board.Users.domain.UserDTO;

@Mapper
public interface UserMapper {
	
	List<UserDTO> getUserList();
	
	UserDTO getUser(UserDTO dto);

	void userDelete(UserDTO dto);

	void userAdd(UserDTO dto);	

	void userUpdate(UserDTO dto);
	
	
	
/*
	void insertMenu(MenuDTO menuDTO);

	List<MenuDTO> getMenuList();

	void deleteMenu(MenuDTO menuDTO);

	MenuDTO getMenu(MenuDTO menuDTO);

	void update(MenuDTO menuDTO);

	void insertMenu2(MenuDTO menuDTO);

*/
}
