# 开箱即用 ArgoCD

## 目录说明

- `argocd-pkg-3.2.1`  
  ArgoCD 原生安装包

- `argocd-install-apps`  
  用于告诉 ArgoCD 部署哪些 app 应用，**非实际业务部署**

- `argocd`  
  实际应用的部署包，应放置在独立的仓库，如在本仓库集成则需要修改 `apps_path` 参数（推荐独立仓库）

- `common-template`  
  通用 tpl 定义，用于每个项目的镜像相关 include 使用（不使用 global 的 values 定义不需要，具体使用查看目录的 `readme.txt`）

---

## values 说明

### argocd-pkg-3.2.1

- `values_mytest.yaml`：自定义 values，根据注释修改就可以使用，NodePort 模式  
- `values_k3s.yaml`：Ingress 模式

### argocd-install-apps

- `values_mytest.yaml`：指定需要的 app、项目以及实际部署 app 的 chart 包  

> 注意：这里主要告诉 ArgoCD 去哪里拉取项目对应的部署包，非在本集群安装，而是部署包中定义的集群中。  
> `repoURL` 中定义的是真正的部署包位置。

---

## argocd 目录

- `argocd-apps`：核心业务部署 values 定义，所有项目的部署与否的入口和控制  
- `values.yaml`：定义了本地项目的仓库地址  
- `values` 目录：定义的就是 `argocd-install-apps` 中项目定义引用的 values 文件，每个 values 文件中定义的 `cluster_server` 为实际部署的集群，根据实际情况修改  
- `values-mytest.yaml`：支持多仓库模式  
- `values-mytest-global.yaml`：统一定义 `images` 和 `replicaCount`，覆盖 chart 包中的 values 定义（需要搭配 `common-template`）  
- `values-default.yaml`：支持多仓库、远程仓库、本地目录部署模式  

---

## alibaba-cloud-csi-driver（阿里 csi 驱动）

- `values-nonecs.yaml`：本地或者 ECS 使用，其中的 `ak` 和 `sk` 定义在 `secret` 目录中

---

## csi-driver-nfs（NFS 驱动）

- `values.yaml`：原生未做修改

---

## csi-storage（存储创建）

- `values.yaml`：包含创建本地、NFS 示例

---

## ingress-nginx  
（官方 ingress 包，非 nginx 官方，nginx 官方名 `nginx-ingress`）

- `values_mytest.yaml`：根据实际情况修改

---

## kite（K8s 的控制面板）

具体详情查看 <https://zxh326.github.io/kite>

- `values_mytest.yaml`

---

## kube-prometheus-stack（Prometheus 部署）

- `values_mytest.yaml`

---

## metallb（LB 部署）

- `values.yaml`：原生不做修改（具体使用请一定查看文件中说明，需要修改 ipvs）

---

## metallb-ippool（LB 中的 IP 定义）

IP 定义和 namespace 没关系，如需要关联限制请看官方说明。

- `values_mytest.yaml`：支持多 IP 段创建，修改 namespace 指定 metallb 安装的 namespace

---

## secret（密钥创建）

为了防止 ArgoCD 面板可以看到明文，因此这个目录建议独立到其它仓库中。

- `values_mytest.yaml`：目前包含 `csi-storage` 和 `kube-prometheus-stack` 需要的密钥

---

## 添加集群（手动执行）

```bash
# 添加集群
argocd cluster add mytest
```
mytest 为定义的集群名字，需要在自己的 ~/.kube/config 中配置

---
## ArgoCD 命令行下载
GitHub Release 页面：https://github.com/argoproj/argo-cd/releases
```bash
登录 ArgoCD
argocd login 172.24.15.51:30080 --username admin --password 12345678
```
---
常见错误：Token 过期  
`FATA[0002] rpc error: code = Unauthenticated desc = invalid session: Token is expired`  
需要重新登录 ArgoCD：`argocd login 172.24.15.51:30080 --username admin --password 12345678`