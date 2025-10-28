package com.cl.service;

import com.baomidou.mybatisplus.mapper.Wrapper;
import com.baomidou.mybatisplus.service.IService;
import com.cl.utils.PageUtils;
import com.cl.entity.TushuguanliyuanEntity;
import java.util.List;
import java.util.Map;
import org.apache.ibatis.annotations.Param;
import com.cl.entity.view.TushuguanliyuanView;


/**
 * 图书管理员
 *
 * @author 
 * @email 
 * @date 2024-02-03 23:09:01
 */
public interface TushuguanliyuanService extends IService<TushuguanliyuanEntity> {

    PageUtils queryPage(Map<String, Object> params);
    
   	List<TushuguanliyuanView> selectListView(Wrapper<TushuguanliyuanEntity> wrapper);
   	
   	TushuguanliyuanView selectView(@Param("ew") Wrapper<TushuguanliyuanEntity> wrapper);
   	
   	PageUtils queryPage(Map<String, Object> params,Wrapper<TushuguanliyuanEntity> wrapper);
   	

}

