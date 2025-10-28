package com.cl.dao;

import com.cl.entity.TushuguanliyuanEntity;
import com.baomidou.mybatisplus.mapper.BaseMapper;
import java.util.List;
import java.util.Map;
import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.plugins.pagination.Pagination;

import org.apache.ibatis.annotations.Param;
import com.cl.entity.view.TushuguanliyuanView;


/**
 * 图书管理员
 * 
 * @author 
 * @email 
 * @date 2024-02-03 23:09:01
 */
public interface TushuguanliyuanDao extends BaseMapper<TushuguanliyuanEntity> {
	
	List<TushuguanliyuanView> selectListView(@Param("ew") Wrapper<TushuguanliyuanEntity> wrapper);

	List<TushuguanliyuanView> selectListView(Pagination page,@Param("ew") Wrapper<TushuguanliyuanEntity> wrapper);
	
	TushuguanliyuanView selectView(@Param("ew") Wrapper<TushuguanliyuanEntity> wrapper);
	

}
