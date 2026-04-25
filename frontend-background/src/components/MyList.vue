<template>
  <div class="collect-grid">
    <!-- 收藏项目 -->
    <div v-for="item in list" :key="item.productId" class="collect-item">
      <!-- 删除按钮 -->
      <el-popover placement="top" trigger="click" v-if="isDelete">
        <div class="delete-popover">
          <p>确定删除这个收藏吗？</p>
          <div class="popover-actions">
            <el-button size="mini" @click="$refs[`popover-${item.id}`].doClose()">取消</el-button>
            <el-button type="danger" size="mini" @click="deleteCollect(item.id)">确定</el-button>
          </div>
        </div>
        <i 
          class="el-icon-delete delete-btn" 
          slot="reference" 
          :ref="`popover-${item.id}`">
        </i>
      </el-popover>
      
      <!-- 岗位信息 -->
      <router-link :to="`/gangweixinxidetail/`+item.id" class="item-link">
        <div class="item-image">
          <img :src="`/api/`+item.tupian" :alt="item.gangweimingcheng" />
        </div>
        <div class="item-content">
          <h3 class="item-title">{{item.gangweimingcheng}}</h3>
          <div class="item-meta">
            <span class="company-name">{{item.qiyemingcheng || '企业名称'}}</span>
            <span class="salary">{{item.xinzi || '薪资面议'}}</span>
          </div>
          <div class="item-location">
            <i class="el-icon-location"></i>
            <span>{{item.gongzuodidian || '工作地点'}}</span>
          </div>
        </div>
      </router-link>
    </div>
    
    <!-- 浏览更多 -->
    <div v-show="isMore && list.length >= 1" class="more-item">
      <router-link :to="{ path: '/gangweixinxilisttp', query: {categoryId: categoryID} }" class="more-link">
        <div class="more-content">
          <i class="el-icon-plus"></i>
          <span>浏览更多岗位</span>
        </div>
      </router-link>
    </div>
  </div>
</template>
<script>
  export default {
    name: "MyList",
    // list为父组件传过来的商品列表
    // isMore为是否显示"浏览更多"
    props: ["list", "isMore", "isDelete"],
    data() {
      return {};
    },
    computed: {
      // 通过list获取当前显示的商品的分类ID，用于"浏览更多"链接的参数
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
        let userId = this.$store.getters.getUser.id
        this.$axios
                .delete("/api/front/deleteCollect/"+id+"/"+userId, {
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
                      this.$message.success(res.data.msg || '删除成功');
                      break;
                    default:
                      // 提示删除失败信息
                      this.$message.error(res.data.msg || '删除失败');
                  }
                })
                .catch(err => {
                  this.$message.error('删除失败，请稍后重试');
                  return Promise.reject(err);
                });
      }
    }
  };
</script>
<style scoped>
.collect-grid {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
  gap: 20px;
  padding: 20px;
}

.collect-item {
  background-color: white;
  border-radius: 12px;
  overflow: hidden;
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.08);
  border: 1px solid #e2e8f0;
  transition: all 0.3s ease;
  position: relative;
  min-height: 320px;
}

.collect-item:hover {
  transform: translateY(-5px);
  box-shadow: 0 8px 24px rgba(0, 0, 0, 0.15);
}

.item-link {
  display: flex;
  flex-direction: column;
  height: 100%;
  text-decoration: none;
  color: inherit;
}

.item-image {
  width: 100%;
  height: 180px;
  overflow: hidden;
  background-color: #f8fafc;
  display: flex;
  justify-content: center;
  align-items: center;
  position: relative;
}

.item-image img {
  width: 100%;
  height: 100%;
  object-fit: cover;
  transition: transform 0.3s ease;
}

.collect-item:hover .item-image img {
  transform: scale(1.05);
}

.item-content {
  padding: 20px;
  flex-grow: 1;
  display: flex;
  flex-direction: column;
  gap: 12px;
}

.item-title {
  font-size: 16px;
  font-weight: 600;
  color: #1e293b;
  margin: 0;
  line-height: 1.4;
  text-overflow: ellipsis;
  white-space: nowrap;
  overflow: hidden;
}

.item-meta {
  display: flex;
  justify-content: space-between;
  align-items: center;
  font-size: 13px;
  color: #64748b;
}

.company-name {
  color: #475569;
  font-weight: 500;
  text-overflow: ellipsis;
  white-space: nowrap;
  overflow: hidden;
  max-width: 60%;
}

.salary {
  color: #2563eb;
  font-weight: 600;
  font-size: 14px;
}

.item-location {
  font-size: 13px;
  color: #94a3b8;
  display: flex;
  align-items: center;
  gap: 6px;
}

.item-location i {
  color: #2563eb;
  font-size: 14px;
}

.delete-btn {
  position: absolute;
  top: 15px;
  right: 15px;
  color: #ef4444;
  cursor: pointer;
  font-size: 18px;
  z-index: 10;
  background: rgba(255, 255, 255, 0.9);
  border-radius: 50%;
  width: 32px;
  height: 32px;
  display: flex;
  align-items: center;
  justify-content: center;
  transition: all 0.3s ease;
  opacity: 0;
}

.collect-item:hover .delete-btn {
  opacity: 1;
}

.delete-btn:hover {
  color: #dc2626;
  background: white;
  transform: scale(1.1);
}

.delete-popover {
  padding: 15px;
  text-align: center;
}

.delete-popover p {
  margin: 0 0 15px 0;
  color: #1e293b;
  font-size: 14px;
}

.popover-actions {
  display: flex;
  gap: 10px;
  justify-content: center;
}

.more-item {
  grid-column: 1 / -1;
  text-align: center;
  background: linear-gradient(135deg, #f8fafc 0%, #e2e8f0 100%);
  border-radius: 12px;
  border: 2px dashed #cbd5e1;
  transition: all 0.3s ease;
  min-height: 120px;
  display: flex;
  align-items: center;
  justify-content: center;
}

.more-item:hover {
  background: linear-gradient(135deg, #e2e8f0 0%, #cbd5e1 100%);
  border-color: #94a3b8;
}

.more-link {
  text-decoration: none;
  color: #64748b;
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 10px;
  padding: 20px;
  transition: all 0.3s ease;
}

.more-link:hover {
  color: #2563eb;
}

.more-content {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 10px;
}

.more-content i {
  font-size: 32px;
  color: #94a3b8;
  transition: all 0.3s ease;
}

.more-link:hover .more-content i {
  color: #2563eb;
  transform: scale(1.1);
}

.more-content span {
  font-size: 16px;
  font-weight: 500;
}

/* 响应式设计 */
@media (max-width: 768px) {
  .collect-grid {
    grid-template-columns: repeat(auto-fill, minmax(250px, 1fr));
    gap: 15px;
    padding: 15px;
  }
  
  .item-content {
    padding: 15px;
    gap: 10px;
  }
  
  .item-title {
    font-size: 15px;
  }
  
  .item-meta {
    font-size: 12px;
  }
  
  .salary {
    font-size: 13px;
  }
  
  .item-location {
    font-size: 12px;
  }
  
  .delete-btn {
    top: 10px;
    right: 10px;
    width: 28px;
    height: 28px;
    font-size: 16px;
  }
}

@media (max-width: 480px) {
  .collect-grid {
    grid-template-columns: 1fr;
    gap: 15px;
    padding: 10px;
  }
  
  .collect-item {
    min-height: 280px;
  }
  
  .item-image {
    height: 160px;
  }
  
  .item-content {
    padding: 12px;
    gap: 8px;
  }
  
  .item-title {
    font-size: 14px;
  }
  
  .item-meta {
    font-size: 11px;
  }
  
  .salary {
    font-size: 12px;
  }
  
  .item-location {
    font-size: 11px;
  }
  
  .more-item {
    min-height: 100px;
  }
  
  .more-content i {
    font-size: 28px;
  }
  
  .more-content span {
    font-size: 14px;
  }
}
</style>

