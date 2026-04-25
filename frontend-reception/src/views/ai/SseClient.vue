<template>
  <div class="sse-test">
    <h1>SSE 客户端示例1</h1>
    <!-- 用 ref 取代 getElementById -->
    <div ref="messageContainer"></div>
    <button @click="closeSSE" style="margin-top: 20px;">关闭连接</button>
  </div>
</template>

<script>
export default {
  // 这里也同步改成 SseClient
  name: "SseClient",
  data() {
    return {
      source: null, // SSE连接对象
      userId: "",
    };
  },
  mounted() {
    // 页面加载完成自动建立连接
    this.initSSE();
  },
  methods: {
    initSSE() {
      // 生成随机用户ID
      this.userId = Math.random().toString(36).substr(2, 9);
      console.log("当前用户ID：", this.userId);

      if (window.EventSource) {
        // 建立SSE连接
        this.source = new EventSource(
            "http://localhost:8088/sse/connect?userId=" + this.userId
        );

        // 1. 连接成功
        this.source.addEventListener("open", (e) => {
          console.log("建立连接成功...");
          this.appendMessage("建立连接成功...");
        });

        // 2. 默认 message 事件
        this.source.addEventListener("message", (e) => {
          this.appendMessage(e.data);
        });

        // 3. 流式 add 事件
        this.source.addEventListener("add", (e) => {
          this.appendMessage(e.data);
        });

        // 4. 自定义 custom 事件
        this.source.addEventListener("custom", (e) => {
          this.appendMessage("自定义事件：" + e.data);
        });

        // 5. 推送完成 finish 事件
        this.source.addEventListener("finish", () => {
          console.log("当前SSE事件推送完毕...");
        });

        // 6. 错误/关闭事件
        this.source.addEventListener("error", (e) => {
          if (this.source.readyState === EventSource.CLOSED) {
            console.log("连接已关闭...");
            this.appendMessage("连接已关闭...");
          } else {
            console.log("发生错误...");
          }
        });
      } else {
        this.appendMessage("您的浏览器不支持SSE");
        console.log("您的浏览器不支持SSE");
      }
    },

    // 追加消息到页面（封装方法，告别重复innerHTML）
    appendMessage(msg) {
      const container = this.$refs.messageContainer;
      container.innerHTML += "<br>" + msg;
    },

    // 手动关闭SSE
    closeSSE() {
      if (this.source) {
        this.source.close();
        this.appendMessage("手动关闭连接");
      }
    },
  },
  // 页面销毁时自动关闭连接，防止内存泄漏
  beforeDestroy() {
    this.closeSSE();
  },
};
</script>

<style scoped>
.sse-test {
  padding: 20px;
  font-family: "Microsoft YaHei";
}
</style>