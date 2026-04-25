import request from '@/utils/request';
// list
export const gangweixinxiList = (params) => {
    return request({
        url: '/gangweixinxi/page',
        method: 'post',
        data: params,
    })
};
export const gangweixinxiDetail = (id) => {
    return request({
        url: '/gangweixinxi/'+id,
        method: 'get',
    })
};
// add
export const gangweixinxiSave = (params) => {
    return request({
        url: '/gangweixinxi',
        method: 'post',
        data: params,
    })
};
// updt
export const gangweixinxiEdit = (params) => {
    return request({
        url: '/gangweixinxi',
        method: 'put',
        data: params,
    })
};
// delete
export const gangweixinxiDelete = (id) => {
    return request({
        url: '/gangweixinxi/'+id,
        method: 'delete',
    })
};
// pldel
export const gangweixinxiDeleteList = (gangweixinxis) => {
    return request({
        url: '/gangweixinxi/deleteList',
        data:{list:gangweixinxis},
        method: 'post',
    })
};
// all
export const gangweixinxiAllList = () => {
    return request({
        url: '/gangweixinxi',
        method: 'get',
    })
};

// 智能推荐岗位
export const getJobRecommendations = (params) => {
    return request({
        url: '/gangweixinxi/recommend',
        method: 'post',
        data: params,
    })
};

// 根据岗位类别推荐
export const getRecommendationsByCategory = (params) => {
    return request({
        url: '/gangweixinxi/recommendByCategory',
        method: 'post',
        data: params,
    })
};

// 获取用户偏好
export const getUserPreference = (yonghuming) => {
    return request({
        url: '/gangweixinxi/preference/' + yonghuming,
        method: 'get',
    })
};

// 记录岗位点击
export const recordJobClick = (gangweiId, yonghuming) => {
    return request({
        url: '/gangweixinxi/click/' + gangweiId,
        method: 'post',
        params: { yonghuming }
    })
};

// 记录岗位申请
export const recordJobApply = (gangweiId, yonghuming) => {
    return request({
        url: '/gangweixinxi/apply/' + gangweiId,
        method: 'post',
        params: { yonghuming }
    })
};

