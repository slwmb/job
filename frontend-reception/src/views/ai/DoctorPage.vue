<template>
  <div class="chat-container" id="doctorPage">
    <div class="chat-header">
      求职管理系统
      <block v-if="currentUserName">
        正在和<strong style="color: rgb(166, 237, 217);">{{ currentUserName }}</strong>沟通中
      </block>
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
      <block v-for="(item, index) in chatList" :key="index">
        <div class="message user" v-if="item.chatType === 'user'">
          <div class="text">{{ item.content }}</div>
          <div class="user-avatar">求职</div>
        </div>
        <div class="message bot" v-else>
          <div class="avatar">hr</div>
          <div class="text" v-html="item.content"></div>
        </div>
      </block>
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
import axios from 'axios'
// 你原来的依赖，按实际路径改
import doctorApi from '../../api/ai/ai.js'
// import { scrollToBottom } from '../../js/app'

export default {
  name: 'DoctorPage',
  data() {
    return {
      botMsgId: null,
      currentUserName: null,
      chatList: [],
      userNameInput: '', // 新增：绑定用户名输入框
      pendingMsg: ''     // 新增：绑定消息输入框
    }
  },
  mounted() {
    this.scrollToBottom()
  },
  methods: {
    initSSE(userName) {
      let source = null
      if (window.EventSource) {
        source = new EventSource('http://localhost:8088/sse/connect?userId=' + userName)
        console.log('连接用户=' + userName)
        this.currentUserName = userName

        source.addEventListener('open', (e) => {
          console.log('建立连接...')
        }, false)

        source.addEventListener('add', (e) => {
          const receiveMsg = e.data
          let botMsgId = this.botMsgId

          if (!botMsgId) {
            botMsgId = this.generateRandomId(12)
            this.botMsgId = botMsgId

            const newBotContent = {
              id: 'temp',
              content: receiveMsg,
              userName: '图书馆管理员',
              chatType: 'bot',
              botMsgId: botMsgId
            }
            this.chatList.push(newBotContent)
          } else {
            for (let i = 0; i < this.chatList.length; i++) {
              const chatItem = this.chatList[i]
              if (chatItem.botMsgId === botMsgId) {
                chatItem.content += receiveMsg
              }
            }
          }
          this.scrollToBottom()
        })

        source.addEventListener('finish', () => {
          this.botMsgId = null
          this.scrollToBottom()
        })

        source.addEventListener('error', (e) => {
          if (source.readyState === EventSource.CLOSED) {
            console.log('连接关闭')
          }
          source.close()
        })
      } else {
        alert('浏览器不支持SSE')
      }
    },

    submitUserName() {
      const userName = this.userNameInput.trim()
      if (!userName) {
        alert('请输入沟通用户名')
        return
      }
      this.initSSE(userName)
      this.getChatRecords(userName)

      setTimeout(() => {
        this.scrollToBottom()
      }, 300)
    },

    getChatRecords(who) {
      doctorApi.getRecords(who).then((result) => {
        this.chatList = result
        this.scrollToBottom()
      })
    },

    doChat() {
      if (!this.currentUserName) {
        alert('请先输入用户名建立连接')
        return
      }

      const msg = this.pendingMsg.trim()
      if (!msg) return

      const singleChat = {
        currentUserName: this.currentUserName,
        message: msg
      }
      doctorApi.doChat(singleChat)

      this.chatList.push({
        content: msg,
        userName: this.currentUserName,
        chatType: 'user'
      })

      this.pendingMsg = ''
    },

    generateRandomId(length) {
      const characters = 'ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz0123456789'
      let result = ''
      for (let i = 0; i < length; i++) {
        result += characters.charAt(Math.floor(Math.random() * characters.length))
      }
      return result
    },

    scrollToBottom() {
      const el = this.$refs.chatMessages
      el.scrollTop = el.scrollHeight
    }
  }
}
</script>

<style scoped>
/* 你原来的内联样式 */
.el-upload-dragger {
  width: 260px;
  height: 130px;
}
</style>

<style>
/* 全局样式（如果需要影响子组件就不要加 scoped） */
@import "../../css/doctor/doctor.css";
</style>