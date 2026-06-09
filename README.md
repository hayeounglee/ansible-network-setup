
## 🌐 ansible-network-setup

> **Dialog TUI**로 네트워크 설정값을 입력받아 **Ansible vars 파일을 자동 생성**하고 플레이북을 실행하는 스크립트
> 

---

### 개요

터미널에서 `dialog` 창을 통해 네트워크 설정값을 입력하면,
자동으로 Ansible vars 파일(`vars/network_vars.yml`)을 생성하고
플레이북(`set_network.yml`)을 실행해 네트워크를 설정합니다.

```bash
dialog 창에서 값 입력
        ↓
vars/network_vars.yml 자동 생성
        ↓
ansible-playbook 자동 실행
        ↓
네트워크 설정 적용 완료
```

---

### 파일 구조

```bash
ansible-network-setup/
├── network_setup_dialog.sh   # dialog TUI 스크립트
├── set_network.yml           # Ansible 플레이북
├── inventory                 # 인벤토리 파일
├── ansible.cfg               # Ansible 설정
└── vars/
    └── network_vars.yml      # 자동 생성 (직접 수정 가능)
```

---

### 사전 요구사항

```bash
# dialog 설치
sudo dnf install dialog -y

# Ansible 설치 확인
ansible --version
```

---

### 사용법

```bash
cd ~/network_setup
./network_setup_dialog.sh
```


### 실행결과
<img width="831" height="590" alt="image" src="https://github.com/user-attachments/assets/6969590f-53cd-4a64-825b-3aaf413d12f5" />

<img width="853" height="413" alt="image" src="https://github.com/user-attachments/assets/3da006d1-f542-4273-8d95-ccc54939a5f8" />

<img width="850" height="371" alt="image" src="https://github.com/user-attachments/assets/b0c91759-73cc-4c4c-8350-3f0d0edbd115" />
