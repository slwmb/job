<template>
  <div class="job-list">
    <div class="job-item" v-for="item in list" :key="item.id">
      <el-popover placement="top" v-if="isDelete">
        <p>确定删除吗？</p>
        <div style="text-align: right; margin: 10px 0 0">
          <el-button type="primary" size="mini" @click="deleteCollect(item.id)">确定</el-button>
        </div>
        <i class="el-icon-close delete-btn" slot="reference"></i>
      </el-popover>
      
      <router-link :to="`/gangweixinxidetail/`+item.id" class="job-link">
        <div class="job-time">
          <span class="time-text">{{ item.addtime | timeAgo }}</span>
        </div>
        <div class="job-logo">
          <img :src="`/api/`+item.tupian" :alt="item.gangweimingcheng" />
        </div>
        <div class="job-info">
          <h3 class="job-name">{{ item.gangweimingcheng }}</h3>
          <p class="job-requirement">需求人数：{{ item.xuqiurenshu }}人</p>
        </div>
        <div class="job-details">
          <div class="salary">
            <i class="el-icon-money" style="color: #2563eb;"></i>
            <span>{{ item.xinzi }}</span>
          </div>
          <div class="location">
            <i class="el-icon-location" style="color: #2563eb;"></i>
            <span>{{ item.gongzuodidian }}</span>
          </div>
        </div>
        <div class="job-actions">
          <span class="detail-btn">Detail</span>
        </div>
      </router-link>
    </div>
    
    <div class="more-item" v-show="isMore && list.length>=1">
      <router-link :to="{ path: '/goods', query: {categoryId:categoryId} }" class="more-link">
        <i class="el-icon-plus"></i>
        <span>浏览更多岗位</span>
      </router-link>
    </div>
  </div>
</template>
<script>
export default {
  name: "gangweixinxilisttp",
  props: ["list", "isMore", "isDelete"],
  filters: {
    timeAgo(time) {
      if (!time) return '';
      const now = new Date();
      const postTime = new Date(time);
      const diffInSeconds = Math.floor((now - postTime) / 1000);

      if (diffInSeconds < 60) {
        return `${diffInSeconds}秒前`;
      } else if (diffInSeconds < 3600) {
        return `${Math.floor(diffInSeconds / 60)}分钟前`;
      } else if (diffInSeconds < 86400) {
        return `${Math.floor(diffInSeconds / 3600)}小时前`;
      } else {
        return `${Math.floor(diffInSeconds / 86400)}天前`;
      }
    }
  },
  data() {
    return {};
  },
  computed: {
    categoryID: function() {
      let categoryID = [];
      if (this.list != "") {
        for (let i = 0; i < this.list.length; i++) {
          const id = this.list[i].categoryId;
          if (!categoryID.includes(id)) {
            categoryID.push(id);
          }
        }
      }
      return categoryID;
    }
  },
  methods: {
    deleteCollect(id) {
      this.$axios
        .delete("/api/front/deleteCollect/"+id, {
        })
        .then(res => {
          switch (res.data.code) {
            case "0":
              // 删除成功
              // 删除删除列表中的该商品信息
              for (let i = 0; i < this.list.length; i++) {
                const temp = this.list[i];
                if (temp.id == id) {
                  this.list.splice(i, 1);
                }
              }
              // 提示删除成功信息
              this.notifySucceed(res.data.msg);
              break;
            default:
              // 提示删除失败信息
              this.notifyError(res.data.msg);
          }
        })
        .catch(err => {
          return Promise.reject(err);
        });
    }
  }
};
</script>
<style scoped>
/* 岗位列表布局 */
.job-list {
  display: flex;
  flex-direction: column;
  gap: 15px;
}

/* 岗位项目 */
.job-item {
  display: flex;
  align-items: center;
  background: white;
  border-radius: 12px;
  overflow: hidden;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.06);
  transition: all 0.3s ease;
  padding: 20px;
  border: 1px solid #e2e8f0;
  position: relative;
}

.job-item:hover {
  transform: translateY(-2px);
  box-shadow: 0 4px 16px rgba(0, 0, 0, 0.1);
  border-color: #2563eb;
}

/* 删除按钮 */
.delete-btn {
  position: absolute;
  top: 12px;
  right: 12px;
  width: 24px;
  height: 24px;
  background: rgba(239, 68, 68, 0.9);
  color: white;
  border-radius: 50%;
  display: flex;
  align-items: center;
  justify-content: center;
  cursor: pointer;
  opacity: 0;
  transition: all 0.3s ease;
  z-index: 10;
}

.job-item:hover .delete-btn {
  opacity: 1;
}

.delete-btn:hover {
  background: #dc2626;
  transform: scale(1.1);
}

/* 岗位链接 */
.job-link {
  text-decoration: none;
  color: inherit;
  display: flex;
  align-items: center;
  width: 100%;
}

/* 时间显示 */
.job-time {
  width: 100px;
  text-align: center;
  margin-right: 20px;
}

.time-text {
  display: inline-block;
  background: #f1f5f9;
  color: #64748b;
  padding: 6px 12px;
  border-radius: 6px;
  font-size: 12px;
  font-weight: 500;
}

/* 企业logo */
.job-logo {
  width: 50px;
  height: 50px;
  border-radius: 50%;
  overflow: hidden;
  margin-right: 20px;
  flex-shrink: 0;
}

.job-logo img {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

/* 岗位信息 */
.job-info {
  flex: 1;
  margin-right: 20px;
}

.job-name {
  font-size: 16px;
  font-weight: 600;
  color: #1e293b;
  margin-bottom: 4px;
  line-height: 1.3;
}

.job-requirement {
  font-size: 13px;
  color: #64748b;
  margin: 0;
}

/* 岗位详情 */
.job-details {
  display: flex;
  flex-direction: row;
  gap: 30px;
  margin-right: 20px;
  min-width: 250px;
  margin-left: -20px;
}

.salary, .location {
  display: flex;
  align-items: center;
  font-size: 13px;
  font-weight: 500;
  min-width: 80px;
}

.salary {
  color: #059669;
  flex-shrink: 0;
}

.salary i {
  color: #2563eb;
  font-size: 16px;
  margin-right: 4px;
  width: 16px;
  text-align: center;
}

.location {
  color: #64748b;
  flex: 1;
}

.location i {
  color: #2563eb;
  font-size: 16px;
  margin-right: 4px;
  width: 16px;
  text-align: center;
}

/* 操作按钮 */
.job-actions {
  flex-shrink: 0;
}

.detail-btn {
  display: inline-block;
  background: #2563eb;
  color: white;
  padding: 8px 16px;
  border-radius: 6px;
  text-decoration: none;
  font-size: 13px;
  font-weight: 500;
  transition: all 0.3s ease;
}

.detail-btn:hover {
  background: #1d4ed8;
  transform: translateY(-1px);
}

/* 更多按钮 */
.more-item {
  display: flex;
  align-items: center;
  justify-content: center;
  background: white;
  border-radius: 12px;
  border: 2px dashed #cbd5e1;
  padding: 30px;
  transition: all 0.3s ease;
  margin-top: 10px;
}

.more-item:hover {
  border-color: #2563eb;
  background: #f8fafc;
}

.more-link {
  text-decoration: none;
  color: #64748b;
  display: flex;
  align-items: center;
  gap: 12px;
  transition: all 0.3s ease;
}

.more-link:hover {
  color: #2563eb;
}

.more-link i {
  font-size: 20px;
  color: #cbd5e1;
  transition: all 0.3s ease;
}

.more-link:hover i {
  color: #2563eb;
  transform: scale(1.1);
}

.more-link span {
  font-size: 16px;
  font-weight: 500;
}

/* 响应式设计 */
@media (max-width: 768px) {
  .job-item {
    flex-direction: column;
    align-items: flex-start;
    padding: 15px;
    gap: 15px;
  }

  .job-time {
    width: 100%;
    text-align: left;
    margin-bottom: 0;
  }

  .job-logo {
    width: 60px;
    height: 60px;
    margin-right: 0;
    margin-bottom: 0;
  }

  .job-info {
    margin-right: 0;
    width: 100%;
  }

  .job-details {
    margin-right: 0;
    flex-direction: row;
    gap: 20px;
    align-items: center;
    width: 100%;
    justify-content: flex-start;
    min-width: auto;
    margin-left: 0;
  }

  .salary, .location {
    min-width: auto;
  }

  .location {
    flex: 1;
  }

  .job-actions {
    margin-left: 0;
    width: 100%;
    text-align: center;
  }
}

@media (max-width: 480px) {
  .job-details {
    flex-direction: column;
    gap: 10px;
    align-items: flex-start;
  }
  
  .salary, .location {
    min-width: auto;
  }
}
</style>
