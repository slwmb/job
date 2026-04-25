<!--<template>-->

<!--  <div class="chat-container" id="doctorPage">-->
<!--    &lt;!&ndash; 原有聊天页面全部内容，不用改动 &ndash;&gt;-->
<!--    <div class="chat-container" id="doctorPage">-->
<!--      <div class="chat-header">-->
<!--        求职管理系统-->
<!--        <block v-if="currentUserName">-->
<!--          正在和<strong style="color: rgb(166, 237, 217);">{{ currentUserName }}</strong>沟通中-->
<!--        </block>-->
<!--        <div class="user-input-container" v-if="!currentUserName">-->
<!--          <input-->
<!--              v-model="userNameInput"-->
<!--              type="text"-->
<!--              placeholder="输入用户名"-->
<!--              class="user-input-field"-->
<!--          />-->
<!--          <button class="submit-button" @click="submitUserName()">建立连接</button>-->
<!--        </div>-->
<!--      </div>-->

<!--      <div class="chat-messages" ref="chatMessages">-->
<!--        <block v-for="(item, index) in chatList" :key="index">-->
<!--          <div class="message user" v-if="item.chatType === 'user'">-->
<!--            <div class="text">{{ item.content }}</div>-->
<!--            <div class="user-avatar">求职</div>-->
<!--          </div>-->
<!--          <div class="message bot" v-else>-->
<!--            <div class="avatar">hr</div>-->
<!--            <div class="text" v-html="item.content"></div>-->
<!--          </div>-->
<!--        </block>-->
<!--      </div>-->

<!--      <div class="chat-input">-->
<!--        <input-->
<!--            v-model="pendingMsg"-->
<!--            type="text"-->
<!--            placeholder="请输入内容..."-->
<!--            @keydown.enter="doChat"-->
<!--        />-->
<!--        <button id="btn-chat" @click="doChat()">发送</button>-->
<!--      </div>-->
<!--    </div>-->
<!--  </div>-->

<!--</template>-->

<!--<script>-->
<!--import axios from 'axios'-->
<!--// 你原来的依赖，按实际路径改-->
<!--import doctorApi from '@/api/ai.js'-->
<!--// import { scrollToBottom } from '../../js/app'-->

<!--export default {-->
<!--  name: 'DoctorPage',-->
<!--  data() {-->
<!--    return {-->
<!--      botMsgId: null,-->
<!--      currentUserName: null,-->
<!--      chatList: [],-->
<!--      userNameInput: '', // 新增：绑定用户名输入框-->
<!--      pendingMsg: ''     // 新增：绑定消息输入框-->
<!--    }-->
<!--  },-->
<!--  mounted() {-->
<!--    this.scrollToBottom()-->
<!--  },-->
<!--  methods: {-->
<!--    initSSE(userName) {-->
<!--      let source = null-->
<!--      if (window.EventSource) {-->
<!--        source = new EventSource('http://localhost:8088/sse/connect?userId=' + userName)-->
<!--        console.log('连接用户=' + userName)-->
<!--        this.currentUserName = userName-->

<!--        source.addEventListener('open', (e) => {-->
<!--          console.log('建立连接...')-->
<!--        }, false)-->

<!--        source.addEventListener('add', (e) => {-->
<!--          const receiveMsg = e.data-->
<!--          let botMsgId = this.botMsgId-->

<!--          if (!botMsgId) {-->
<!--            botMsgId = this.generateRandomId(12)-->
<!--            this.botMsgId = botMsgId-->

<!--            const newBotContent = {-->
<!--              id: 'temp',-->
<!--              content: receiveMsg,-->
<!--              userName: '图书馆管理员',-->
<!--              chatType: 'bot',-->
<!--              botMsgId: botMsgId-->
<!--            }-->
<!--            this.chatList.push(newBotContent)-->
<!--          } else {-->
<!--            for (let i = 0; i < this.chatList.length; i++) {-->
<!--              const chatItem = this.chatList[i]-->
<!--              if (chatItem.botMsgId === botMsgId) {-->
<!--                chatItem.content += receiveMsg-->
<!--              }-->
<!--            }-->
<!--          }-->
<!--          this.scrollToBottom()-->
<!--        })-->

<!--        source.addEventListener('finish', () => {-->
<!--          this.botMsgId = null-->
<!--          this.scrollToBottom()-->
<!--        })-->

<!--        source.addEventListener('error', (e) => {-->
<!--          if (source.readyState === EventSource.CLOSED) {-->
<!--            console.log('连接关闭')-->
<!--          }-->
<!--          source.close()-->
<!--        })-->
<!--      } else {-->
<!--        alert('浏览器不支持SSE')-->
<!--      }-->
<!--    },-->

<!--    submitUserName() {-->
<!--      const userName = this.userNameInput.trim()-->
<!--      if (!userName) {-->
<!--        alert('请输入沟通用户名')-->
<!--        return-->
<!--      }-->
<!--      this.initSSE(userName)-->
<!--      this.getChatRecords(userName)-->

<!--      setTimeout(() => {-->
<!--        this.scrollToBottom()-->
<!--      }, 300)-->
<!--    },-->

<!--    getChatRecords(who) {-->
<!--      doctorApi.getRecords(who).then((result) => {-->
<!--        this.chatList = result-->
<!--        this.scrollToBottom()-->
<!--      })-->
<!--    },-->

<!--    doChat() {-->
<!--      if (!this.currentUserName) {-->
<!--        alert('请先输入用户名建立连接')-->
<!--        return-->
<!--      }-->

<!--      const msg = this.pendingMsg.trim()-->
<!--      if (!msg) return-->

<!--      const singleChat = {-->
<!--        currentUserName: this.currentUserName,-->
<!--        message: msg-->
<!--      }-->
<!--      doctorApi.doChat(singleChat)-->

<!--      this.chatList.push({-->
<!--        content: msg,-->
<!--        userName: this.currentUserName,-->
<!--        chatType: 'user'-->
<!--      })-->

<!--      this.pendingMsg = ''-->
<!--    },-->

<!--    generateRandomId(length) {-->
<!--      const characters = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789'-->
<!--      let result = ''-->
<!--      for (let i = 0; i < length; i++) {-->
<!--        result += characters.charAt(Math.floor(Math.random() * characters.length))-->
<!--      }-->
<!--      return result-->
<!--    },-->

<!--    scrollToBottom() {-->
<!--      const el = this.$refs.chatMessages-->
<!--      el.scrollTop = el.scrollHeight-->
<!--    }-->
<!--  }-->
<!--}-->
<!--</script>-->

<!--<style scoped>-->

<!--/* 新增最外层强制撑满屏幕 */-->
<!--#doctorPage {-->
<!--  width: 100vw;-->
<!--  height: 100vh;-->
<!--  max-width: 100% !important;-->
<!--  margin: 0 !important;-->
<!--  padding: 0 !important;-->
<!--  box-sizing: border-box;-->
<!--}-->

<!--/* 聊天内容区域100%宽度 */-->
<!--.chat-container {-->
<!--  width: 100% !important;-->
<!--  height: 100% !important;-->
<!--  margin: 0;-->
<!--  border-radius: 0; /* 去掉圆角，真正铺满全屏 */-->
<!--}-->

<!--/* 头部、消息区、输入框全部横向100% */-->
<!--.chat-header,-->
<!--.chat-messages,-->
<!--.chat-input {-->
<!--  width: 100% !important;-->
<!--  max-width: 100% !important;-->
<!--  box-sizing: border-box;-->
<!--}-->

<!--/* 你原来的内联样式 */-->
<!--.el-upload-dragger {-->
<!--  width: 260px;-->
<!--  height: 130px;-->
<!--}-->
<!--</style>-->

<!--<style>-->
<!--think {-->
<!--  color: #48a89c;-->
<!--  margin-bottom: 20px;-->
<!--}-->

<!--.chat-container {-->
<!--  width: 95%;-->
<!--  max-width: 100%;-->
<!--  background-color: #fff;-->
<!--  border-radius: 8px;-->
<!--  box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);-->
<!--  overflow: hidden;-->
<!--}-->
<!--.chat-header {-->
<!--  background-color: #007bff;-->
<!--  color: #fff;-->
<!--  padding: 10px;-->
<!--  text-align: center;-->
<!--}-->
<!--.chat-messages {-->
<!--  height: 75vh;-->
<!--  overflow-y: auto;-->
<!--  padding: 10px;-->
<!--  border-bottom: 1px solid #ddd;-->
<!--}-->
<!--.chat-input {-->
<!--  display: flex;-->
<!--  padding: 10px;-->
<!--}-->
<!--.chat-input input {-->
<!--  flex: 1;-->
<!--  padding: 10px;-->
<!--  border: 1px solid #ddd;-->
<!--  border-radius: 4px;-->
<!--  margin-right: 10px;-->
<!--}-->
<!--.chat-input button {-->
<!--  padding: 10px 20px;-->
<!--  background-color: #007bff;-->
<!--  color: #fff;-->
<!--  border: none;-->
<!--  border-radius: 4px;-->
<!--  cursor: pointer;-->
<!--}-->
<!--.chat-input button:hover {-->
<!--  background-color: #0056b3;-->
<!--}-->
<!--.message {-->
<!--  margin-bottom: 10px;-->
<!--  display: flex;-->
<!--  align-items: flex-start;-->
<!--}-->
<!--.message.user {-->
<!--  justify-content: flex-end;-->
<!--}-->
<!--.message.bot {-->
<!--  justify-content: flex-start;-->
<!--}-->
<!--.message .avatar {-->
<!--  width: 40px;-->
<!--  height: 40px;-->
<!--  border-radius: 50%;-->
<!--  margin-right: 10px;-->
<!--  background-color: #ccc;-->
<!--  display: flex;-->
<!--  justify-content: center;-->
<!--  align-items: center;-->
<!--  color: white;-->
<!--  font-weight: bold;-->
<!--}-->
<!--.message .user-avatar {-->
<!--  width: 40px;-->
<!--  height: 40px;-->
<!--  border-radius: 50%;-->
<!--  margin-left: 10px;-->
<!--  background-color: #d4caca;-->
<!--  display: flex;-->
<!--  justify-content: center;-->
<!--  align-items: center;-->
<!--  color: white;-->
<!--  font-weight: bold;-->
<!--}-->
<!--.message.user .user-avatar {-->
<!--  background-color: #d130e3;-->
<!--}-->
<!--.message.bot .avatar {-->
<!--  background-color: #45e365;-->
<!--}-->
<!--.message .text {-->
<!--  max-width: 70%;-->
<!--  padding: 10px;-->
<!--  border-radius: 8px;-->
<!--  background-color: #a8eaaf;-->
<!--  word-wrap: break-word; /* 添加此行 */-->
<!--  overflow-wrap: break-word; /* 添加此行 */-->
<!--}-->
<!--.message.user .text {-->
<!--  background-color: #dcfcdd;-->
<!--}-->
<!--.message.bot .text {-->
<!--  background-color: #f2f1f1; /* 修改为淡灰色 */-->
<!--}-->

<!--.user-input-container {-->
<!--  display: flex;-->
<!--  align-items: center;-->
<!--  justify-content: center;-->
<!--  margin-top: 10px;-->
<!--}-->

<!--.user-input-field {-->
<!--  flex: 1;-->
<!--  padding: 10px;-->
<!--  border: 1px solid #ddd;-->
<!--  border-radius: 4px;-->
<!--  margin-right: 10px;-->
<!--}-->

<!--.submit-button {-->
<!--  padding: 10px 20px;-->
<!--  background-color: #007bff;-->
<!--  color: #fff;-->
<!--  border: none;-->
<!--  border-radius: 4px;-->
<!--  cursor: pointer;-->
<!--}-->

<!--.submit-button:hover {-->
<!--  background-color: #0056b3;-->
<!--}-->

<!--/* 最外层直接铺满整个浏览器 */-->
<!--#doctorPage {-->
<!--  position: fixed;-->
<!--  top: 0;-->
<!--  left: 0;-->
<!--  right: 0;-->
<!--  bottom: 0;-->
<!--  width: 100%;-->
<!--  height: 100%;-->
<!--  margin: 0;-->
<!--  padding: 0;-->
<!--  background: #fff;-->
<!--}-->

<!--.chat-container {-->
<!--  width: 100%;-->
<!--  height: 100%;-->
<!--  margin: 0;-->
<!--  border-radius: 0;-->
<!--}-->

<!--.chat-header {-->
<!--  width: 100%;-->
<!--}-->

<!--.chat-messages {-->
<!--  width: 100%;-->
<!--}-->

<!--.chat-input {-->
<!--  width: 100%;-->
<!--}-->
<!--</style>-->

<!--<template>-->
<!--  <div class="chat-container" id="doctorPage">-->
<!--    <div class="chat-header">-->
<!--      求职管理系统-->
<!--      <block v-if="currentUserName">-->
<!--        正在和<strong style="color: rgb(166, 237, 217);">{{ currentUserName }}</strong>沟通中-->
<!--      </block>-->
<!--      <div class="user-input-container" v-if="!currentUserName">-->
<!--        <input-->
<!--            v-model="userNameInput"-->
<!--            type="text"-->
<!--            placeholder="输入用户名"-->
<!--            class="user-input-field"-->
<!--        />-->
<!--        <button class="submit-button" @click="submitUserName()">建立连接</button>-->
<!--      </div>-->
<!--    </div>-->

<!--    <div class="chat-messages" ref="chatMessages">-->
<!--      <block v-for="(item, index) in chatList" :key="index">-->
<!--        <div class="message user" v-if="item.chatType === 'user'">-->
<!--          <div class="text">{{ item.content }}</div>-->
<!--          <div class="user-avatar">求职</div>-->
<!--        </div>-->
<!--        <div class="message bot" v-else>-->
<!--          <div class="avatar">hr</div>-->
<!--          <div class="text" v-html="item.content"></div>-->
<!--        </div>-->
<!--      </block>-->
<!--    </div>-->

<!--    <div class="chat-input">-->
<!--      <input-->
<!--          v-model="pendingMsg"-->
<!--          type="text"-->
<!--          placeholder="请输入内容..."-->
<!--          @keydown.enter="doChat"-->
<!--      />-->
<!--      <button id="btn-chat" @click="doChat()">发送</button>-->
<!--    </div>-->
<!--  </div>-->
<!--</template>-->

<!--<script>-->
<!--export default {-->
<!--  name: 'DoctorPage',-->
<!--  data() {-->
<!--    return {-->
<!--      botMsgId: null,-->
<!--      currentUserName: null,-->
<!--      chatList: [],-->
<!--      userNameInput: '',-->
<!--      pendingMsg: ''-->
<!--    }-->
<!--  },-->
<!--  mounted() {-->
<!--    this.scrollToBottom()-->
<!--  },-->
<!--  methods: {-->
<!--    // 提交用户名-->
<!--    submitUserName() {-->
<!--      const userName = this.userNameInput.trim()-->
<!--      if (!userName) {-->
<!--        alert('请输入沟通用户名')-->
<!--        return-->
<!--      }-->
<!--      this.currentUserName = userName-->
<!--      this.getChatRecords(userName)-->
<!--    },-->

<!--    // ==============================-->
<!--    // 完全按你项目格式写的 POST 请求-->
<!--    // ==============================-->
<!--    getChatRecords(who) {-->
<!--      this.$axios-->
<!--          .post('http://127.0.0.1:8888/aiconnection/list', {-->
<!--            userName: who-->
<!--          })-->
<!--          .then(res => {-->
<!--            if (res.data.code === '0') {-->
<!--              this.chatList = res.data.data-->
<!--              this.scrollToBottom()-->
<!--            }-->
<!--          })-->
<!--          .catch(err => {-->
<!--            return Promise.reject(err)-->
<!--          })-->
<!--    },-->

<!--    // ==============================-->
<!--    // 发送消息 POST（格式完全统一）-->
<!--    // ==============================-->
<!--    doChat() {-->
<!--      if (!this.currentUserName) {-->
<!--        alert('请先输入用户名建立连接')-->
<!--        return-->
<!--      }-->

<!--      const msg = this.pendingMsg.trim()-->
<!--      if (!msg) return-->

<!--      // 先加入用户消息-->
<!--      this.chatList.push({-->
<!--        content: msg,-->
<!--        userName: this.currentUserName,-->
<!--        chatType: 'user'-->
<!--      })-->
<!--      this.pendingMsg = ''-->

<!--      // 发送 POST 请求-->
<!--      this.$axios-->
<!--          .post('http://127.0.0.1:8888/aiconnection/list', {-->
<!--            userName: this.currentUserName,-->
<!--            message: msg-->
<!--          })-->
<!--          .then(res => {-->
<!--            if (res.data.code === '0') {-->
<!--              // AI 回复-->
<!--              this.chatList.push({-->
<!--                content: res.data.data.content,-->
<!--                chatType: 'bot',-->
<!--                userName: 'hr'-->
<!--              })-->
<!--              this.scrollToBottom()-->
<!--            }-->
<!--          })-->
<!--          .catch(err => {-->
<!--            return Promise.reject(err)-->
<!--          })-->
<!--    },-->

<!--    scrollToBottom() {-->
<!--      const el = this.$refs.chatMessages-->
<!--      if (el) el.scrollTop = el.scrollHeight-->
<!--    }-->
<!--  }-->
<!--}-->
<!--</script>-->

<!--<style scoped>-->
<!--#doctorPage {-->
<!--  width: 100vw;-->
<!--  height: 100vh;-->
<!--  max-width: 100% !important;-->
<!--  margin: 0 !important;-->
<!--  padding: 0 !important;-->
<!--  box-sizing: border-box;-->
<!--}-->
<!--.chat-container {-->
<!--  width: 100% !important;-->
<!--  height: 100% !important;-->
<!--  margin: 0;-->
<!--  border-radius: 0;-->
<!--  background: #fff;-->
<!--}-->
<!--.chat-header,-->
<!--.chat-messages,-->
<!--.chat-input {-->
<!--  width: 100% !important;-->
<!--  max-width: 100% !important;-->
<!--  box-sizing: border-box;-->
<!--}-->
<!--</style>-->

<!--<style>-->
<!--/* 你的原有样式，保持不变 */-->
<!--think {-->
<!--  color: #48a89c;-->
<!--  margin-bottom: 20px;-->
<!--}-->
<!--.chat-header {-->
<!--  background-color: #007bff;-->
<!--  color: #fff;-->
<!--  padding: 10px;-->
<!--  text-align: center;-->
<!--}-->
<!--.chat-messages {-->
<!--  height: calc(100vh - 130px);-->
<!--  overflow-y: auto;-->
<!--  padding: 10px;-->
<!--  border-bottom: 1px solid #ddd;-->
<!--}-->
<!--.chat-input {-->
<!--  display: flex;-->
<!--  padding: 10px;-->
<!--}-->
<!--.chat-input input {-->
<!--  flex: 1;-->
<!--  padding: 10px;-->
<!--  border: 1px solid #ddd;-->
<!--  border-radius: 4px;-->
<!--  margin-right: 10px;-->
<!--}-->
<!--.chat-input button {-->
<!--  padding: 10px 20px;-->
<!--  background-color: #007bff;-->
<!--  color: #fff;-->
<!--  border: none;-->
<!--  border-radius: 4px;-->
<!--  cursor: pointer;-->
<!--}-->
<!--.chat-input button:hover {-->
<!--  background-color: #0056b3;-->
<!--}-->
<!--.message {-->
<!--  margin-bottom: 10px;-->
<!--  display: flex;-->
<!--  align-items: flex-start;-->
<!--}-->
<!--.message.user {-->
<!--  justify-content: flex-end;-->
<!--}-->
<!--.message.bot {-->
<!--  justify-content: flex-start;-->
<!--}-->
<!--.message .avatar {-->
<!--  width: 40px;-->
<!--  height: 40px;-->
<!--  border-radius: 50%;-->
<!--  margin-right: 10px;-->
<!--  background: #45e365;-->
<!--  display: flex;-->
<!--  justify-content: center;-->
<!--  align-items: center;-->
<!--  color: white;-->
<!--  font-weight: bold;-->
<!--}-->
<!--.message .user-avatar {-->
<!--  width: 40px;-->
<!--  height: 40px;-->
<!--  border-radius: 50%;-->
<!--  margin-left: 10px;-->
<!--  background: #d130e3;-->
<!--  display: flex;-->
<!--  justify-content: center;-->
<!--  align-items: center;-->
<!--  color: white;-->
<!--  font-weight: bold;-->
<!--}-->
<!--.message .text {-->
<!--  max-width: 70%;-->
<!--  padding: 10px;-->
<!--  border-radius: 8px;-->
<!--  background: #a8eaaf;-->
<!--  word-wrap: break-word;-->
<!--}-->
<!--.message.user .text {-->
<!--  background: #dcfcdd;-->
<!--}-->
<!--.message.bot .text {-->
<!--  background: #f2f1f1;-->
<!--}-->
<!--.user-input-container {-->
<!--  display: flex;-->
<!--  align-items: center;-->
<!--  justify-content: center;-->
<!--  margin-top: 10px;-->
<!--}-->
<!--.user-input-field {-->
<!--  flex: 1;-->
<!--  padding: 10px;-->
<!--  border: 1px solid #ddd;-->
<!--  border-radius: 4px;-->
<!--  margin-right: 10px;-->
<!--}-->
<!--.submit-button {-->
<!--  padding: 10px 20px;-->
<!--  background: #007bff;-->
<!--  color: #fff;-->
<!--  border: none;-->
<!--  border-radius: 4px;-->
<!--  cursor: pointer;-->
<!--}-->
<!--.submit-button:hover {-->
<!--  background: #0056b3;-->
<!--}-->
<!--</style>-->


<template>
  <div class="chat-container" id="doctorPage">
    <div class="chat-header">
      求职管理系统
      <!-- 这里把 block 改成 div -->
      <div v-if="currentUserName">
        正在和<strong style="color: rgb(166, 237, 217);">{{ currentUserName }}</strong>沟通中
      </div>
      <div class="user-input-container" v-if="!currentUserName">
        <input
            v-model="userNameInput"
            type="text"
            placeholder="输入用户名"
            class="user-input-field"
        />
        <button class="submit-button" @click="submitUserName()">建立连接</button>
      </div>
    </div>

    <div class="chat-messages" ref="chatMessages">
      <!-- 这里把 block 改成 div -->
      <div v-for="(item, index) in chatList" :key="index">
        <div class="message user" v-if="item.chatType === 'user'">
          <div class="text">{{ item.content }}</div>
          <div class="user-avatar">求职</div>
        </div>
        <div class="message bot" v-else>
          <div class="avatar">hr</div>
          <div class="text" v-html="item.content"></div>
        </div>
      </div>
    </div>

    <div class="chat-input">
      <input
          v-model="pendingMsg"
          type="text"
          placeholder="请输入内容..."
          @keydown.enter="doChat"
      />
      <button id="btn-chat" @click="doChat()">发送</button>
    </div>
  </div>
</template>

<script>
export default {
  name: 'DoctorPage',
  data() {
    return {
      botMsgId: null,
      currentUserName: null,
      chatList: [],
      userNameInput: '',
      pendingMsg: ''
    }
  },
  mounted() {
    this.scrollToBottom()
  },
  methods: {
    // 提交用户名
    submitUserName() {
      const userName = this.userNameInput.trim()
      if (!userName) {
        alert('请输入沟通用户名')
        return
      }
      this.currentUserName = userName
      this.getChatRecords(userName)
    },

    // ==============================
    // 完全按你项目格式写的 POST 请求
    // ==============================
    getChatRecords(who) {
      this.$axios
          .post('http://127.0.0.1:8888/aiconnection/list', {
            userName: who
          })
          .then(res => {
            if (res.data.code === '0') {
              // this.chatList = res.data.data
              this.chatList = res.data.data || []
              this.scrollToBottom()
            }
          })
          .catch(err => {
            return Promise.reject(err)
          })
    },

    // ==============================
    // 发送消息 POST（格式完全统一）
    // ==============================
    doChat() {
      if (!this.currentUserName) {
        alert('请先输入用户名建立连接')
        return
      }

      const msg = this.pendingMsg.trim()
      if (!msg) return

      // 先加入用户消息
      this.chatList.push({
        content: msg,
        userName: this.currentUserName,
        chatType: 'user'
      })
      this.pendingMsg = ''

      // 发送 POST 请求
      this.$axios
          .post('http://127.0.0.1:8888/aiconnection/list', {
            userName: this.currentUserName,
            message: msg
          })
          .then(res => {
            if (res.data.code === '0') {
              // AI 回复
              this.chatList.push({
                // content: res.data.data.content,
                content: res.data.data,
                chatType: 'bot',
                userName: 'hr'
              })
              console.log(this.chatList)
              this.scrollToBottom()
            }
          })
          .catch(err => {
            return Promise.reject(err)
          })
    },

    scrollToBottom() {
      const el = this.$refs.chatMessages
      if (el) el.scrollTop = el.scrollHeight
    }
  }
}
</script>

<style scoped>
#doctorPage {
  width: 100vw;
  height: 100vh;
  max-width: 100% !important;
  margin: 0 !important;
  padding: 0 !important;
  box-sizing: border-box;
}
.chat-container {
  width: 100% !important;
  height: 100% !important;
  margin: 0;
  border-radius: 0;
  background: #fff;
}
.chat-header,
.chat-messages,
.chat-input {
  width: 100% !important;
  max-width: 100% !important;
  box-sizing: border-box;
}
</style>

<style>
/* 你的原有样式，保持不变 */
think {
  color: #48a89c;
  margin-bottom: 20px;
}
.chat-header {
  background-color: #007bff;
  color: #fff;
  padding: 10px;
  text-align: center;
}
.chat-messages {
  height: calc(100vh - 130px);
  overflow-y: auto;
  padding: 10px;
  border-bottom: 1px solid #ddd;
}
.chat-input {
  display: flex;
  padding: 10px;
}
.chat-input input {
  flex: 1;
  padding: 10px;
  border: 1px solid #ddd;
  border-radius: 4px;
  margin-right: 10px;
}
.chat-input button {
  padding: 10px 20px;
  background-color: #007bff;
  color: #fff;
  border: none;
  border-radius: 4px;
  cursor: pointer;
}
.chat-input button:hover {
  background-color: #0056b3;
}
.message {
  margin-bottom: 10px;
  display: flex;
  align-items: flex-start;
}
.message.user {
  justify-content: flex-end;
}
.message.bot {
  justify-content: flex-start;
}
.message .avatar {
  width: 40px;
  height: 40px;
  border-radius: 50%;
  margin-right: 10px;
  background: #45e365;
  display: flex;
  justify-content: center;
  align-items: center;
  color: white;
  font-weight: bold;
}
.message .user-avatar {
  width: 40px;
  height: 40px;
  border-radius: 50%;
  margin-left: 10px;
  background: #d130e3;
  display: flex;
  justify-content: center;
  align-items: center;
  color: white;
  font-weight: bold;
}
.message .text {
  max-width: 70%;
  padding: 10px;
  border-radius: 8px;
  background: #a8eaaf;
  word-wrap: break-word;
}
.message.user .text {
  background: #dcfcdd;
}
.message.bot .text {
  background: #f2f1f1;
}
.user-input-container {
  display: flex;
  align-items: center;
  justify-content: center;
  margin-top: 10px;
}
.user-input-field {
  flex: 1;
  padding: 10px;
  border: 1px solid #ddd;
  border-radius: 4px;
  margin-right: 10px;
}
.submit-button {
  padding: 10px 20px;
  background: #007bff;
  color: #fff;
  border: none;
  border-radius: 4px;
  cursor: pointer;
}
.submit-button:hover {
  background: #0056b3;
}
</style>