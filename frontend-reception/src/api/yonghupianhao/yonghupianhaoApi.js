import request from '@/utils/request';

// 分页查询用户偏好
export const yonghupianhaoList = (params) => {
    return request({
        url: '/yonghupianhao/page',
        method: 'post',
        data: params,
    })
};

// 获取用户偏好详情
export const yonghupianhaoDetail = (id) => {
    return request({
        url: '/yonghupianhao/'+id,
        method: 'get',
    })
};

// 添加用户偏好
export const yonghupianhaoSave = (params) => {
    return request({
        url: '/yonghupianhao',
        method: 'post',
        data: params,
    })
};

// 更新用户偏好
export const yonghupianhaoEdit = (params) => {
    return request({
        url: '/yonghupianhao',
        method: 'put',
        data: params,
    })
};

// 删除用户偏好
export const yonghupianhaoDelete = (id) => {
    return request({
        url: '/yonghupianhao/'+id,
        method: 'delete',
    })
};

// 批量删除用户偏好
export const yonghupianhaoDeleteList = (yonghupianhaos) => {
    return request({
        url: '/yonghupianhao/deleteList',
        data:{list:yonghupianhaos},
        method: 'post',
    })
};

// 获取所有用户偏好
export const yonghupianhaoAllList = () => {
    return request({
        url: '/yonghupianhao',
        method: 'get',
    })
}; 