
包使用方法
#所有引用的项目需要在Chart.yaml中定义一下内容
dependencies:
  - name: common-template
    repository: file://../common-template
    version: 1.x.x

#version: 1.x.x 可以写1.x.x也可以写实际的1.0.0

#然后执行关联下载命令
helm dependency build
更新
helm dependency update

说明

v1.0.2
global的image定义独立出repository和tag

v1.0.1
当tag为空或不存在则赋值为latest

v1.0.0
支持image和replicas，sdk的image使用特殊定制,自动根据定义的region来填写阿里的镜像地址
使用方法
使用sdk镜像
image: {{ include "sdk.image" . }}
通用镜像
image: {{ include "common.image" . }}
通用部署数量
replicas: {{ include "common.replicas" . }}

image的定义如下

常规定义
image:
  repository: nginx
  tag: 1.25-alpine

全局global定义
sdk
global:
  image:
    #sdk定制，这里值写标签
    xd-manager: dev-1f037592

  replicaCount:
    xd-manager: 1

通用
global:
  image:
    #通用模式，这里是完整的地址+标签组合
    app1: nginx:1.27-alpine
    shelltools: test.cn-beijing.cr.aliyuncs.com/ops/base:tools-v2

  replicaCount:
    app1: 0
    shelltools: 1

部署数量定义参数为：
replicaCount: 1