<script setup>
import { ref, onMounted } from 'vue'
import grpcWebPb from './proto/helloworld_grpc_web_pb.js'
import { HelloRequest } from './proto/helloworld_pb.js'

const { GreeterClient } = grpcWebPb

const message = ref('Loading...')

onMounted(() => {
  const client = new GreeterClient('http://localhost:8081', null, null)
  
  const request = new HelloRequest()
  request.setName('World')

  client.sayHello(request, {}, (err, response) => {
    if (err) {
      console.error(err)
      message.value = 'Error: ' + err.message
      return
    }
    message.value = response.getMessage()
  })
})
</script>

<template>
  <div class="container">
    <h1>gRPC-Web Hello World</h1>
    <p>Message from Backend: <strong>{{ message }}</strong></p>
  </div>
</template>

<style scoped>
.container {
  font-family: Arial, sans-serif;
  text-align: center;
  margin-top: 50px;
}
</style>
