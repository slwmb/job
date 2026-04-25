<template>
  <div class="company-grid">
    <div class="company-card" v-for="item in list" :key="item.id">
      <el-popover placement="top" v-if="isDelete">
        <p>确定删除吗？</p>
        <div style="text-align: right; margin: 10px 0 0">
          <el-button type="primary" size="mini" @click="deleteCollect(item.id)">确定</el-button>
        </div>
        <i class="el-icon-close delete-btn" slot="reference"></i>
      </el-popover>
      
      <router-link :to="`/qiyexinxidetail/`+item.id" class="company-link">
        <div class="company-image">
          <img :src="`/api/`+item.qiyezhaopian" :alt="item.qiyemingcheng" />
        </div>
        <div class="company-content">
          <h3 class="company-name">{{item.qiyemingcheng}}</h3>
          <div class="company-meta">
            <span class="company-id">
              <i class="el-icon-office-building"></i>
              企业号：{{item.qiyehao || '暂无'}}
            </span>
          </div>
        </div>
      </router-link>
    </div>
    
    <div class="more-card" v-show="isMore && list.length>=1">
      <router-link :to="{ path: '/goods', query: {categoryId:categoryId} }" class="more-link">
        <i class="el-icon-plus"></i>
        <span>浏览更多企业</span>
      </router-link>
    </div>
  </div>
</template>
<script>
export default {
  name: "qiyexinxilisttp",
  props: ["list", "isMore", "isDelete"],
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
/* 企业网格布局 */
.company-grid {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(280px, 1fr));
  gap: 24px;
  padding: 0;
  margin: 0;
  list-style: none;
}

/* 企业卡片 */
.company-card {
  background: white;
  border-radius: 12px;
  overflow: hidden;
  box-shadow: 0 2px 8px rgba(0, 0, 0, 0.06);
  border: 1px solid #e2e8f0;
  transition: all 0.3s ease;
  position: relative;
}

.company-card:hover {
  transform: translateY(-4px);
  box-shadow: 0 8px 24px rgba(0, 0, 0, 0.12);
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

.company-card:hover .delete-btn {
  opacity: 1;
}

.delete-btn:hover {
  background: #dc2626;
  transform: scale(1.1);
}

/* 企业链接 */
.company-link {
  text-decoration: none;
  color: inherit;
  display: block;
}

/* 企业图片 */
.company-image {
  height: 200px;
  overflow: hidden;
  background: #f8fafc;
  display: flex;
  align-items: center;
  justify-content: center;
}

.company-image img {
  width: 100%;
  height: 100%;
  object-fit: cover;
  transition: transform 0.3s ease;
}

.company-card:hover .company-image img {
  transform: scale(1.05);
}

/* 企业内容 */
.company-content {
  padding: 20px;
}

.company-name {
  font-size: 16px;
  font-weight: 600;
  color: #1e293b;
  margin: 0 0 12px 0;
  line-height: 1.4;
  overflow: hidden;
  text-overflow: ellipsis;
  white-space: nowrap;
}

.company-meta {
  display: flex;
  flex-direction: column;
  gap: 8px;
}

.company-id {
  display: flex;
  align-items: center;
  gap: 6px;
  font-size: 13px;
  color: #64748b;
}

.company-id i {
  color: #2563eb;
  font-size: 14px;
  width: 14px;
  text-align: center;
}

/* 更多卡片 */
.more-card {
  background: white;
  border-radius: 12px;
  border: 2px dashed #cbd5e1;
  display: flex;
  align-items: center;
  justify-content: center;
  min-height: 280px;
  transition: all 0.3s ease;
}

.more-card:hover {
  border-color: #2563eb;
  background: #f8fafc;
}

.more-link {
  text-decoration: none;
  color: #64748b;
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 12px;
  padding: 20px;
  transition: all 0.3s ease;
}

.more-link:hover {
  color: #2563eb;
}

.more-link i {
  font-size: 32px;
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
  .company-grid {
    grid-template-columns: repeat(auto-fill, minmax(250px, 1fr));
    gap: 16px;
  }
  
  .company-content {
    padding: 16px;
  }
  
  .company-name {
    font-size: 15px;
  }
  
  .company-meta {
    gap: 6px;
  }
  
  .company-id {
    font-size: 12px;
  }
}

@media (max-width: 480px) {
  .company-grid {
    grid-template-columns: 1fr;
    gap: 16px;
  }
  
  .more-card {
    min-height: 200px;
  }
}
</style>
