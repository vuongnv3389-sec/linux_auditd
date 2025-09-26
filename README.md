## 1. Description:
Tài liệu hướng dẫn cài đặt và cấu hình dịch vụ auditd trên các bản phân phối Linux (Oracle, CentOS, RHEL, Ubuntu, Debian), hỗ trợ nhiều phiên bản khác nhau. Về cơ bản, cách cài đặt dịch vụ auditd trên các hệ điều hành sẽ tương tự nhau. Theo mặc định nó sẽ được cài đặt sẵn trên một số hệ điều hành CentOS, RedHat, Oracle nhưng chưa được cài đặt trên các hệ điều hành Debian, Ubuntu. Do vậy, trong bộ script tự động cài đặt và cấu hình dịch vụ auditd trên các may chủ Linux, tài liệu cũng đã bổ sung thêm các bộ cài đặt offline (không cài đặt từ Internet) dành riêng cho các hệ điều hành này. Trong bộ script sẽ chứa các tệp tin được liệt kê bên dưới. 

## 2. Struture:
Danh sách các tệp tin trong thư mục cài đặt có ý nghĩa như bên dưới:
| No. | Tên script/tệp tin                        | Chức năng                                                                                                                                                 |
|:---:|-------------------------------------------|------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|
|  1  | Tệp centos_audit.rules                    | Chứa các rule đã xây dựng sẵn cho các hệ điều hành CentOS, RedHat, Oracle từ phiên bản 7.x trở lên, cho phép sinh các logs cần thiết phục vụ việc giám sát an toàn thông tin trên máy chủ          |
|  2  | Tệp centos4_audit.rules                   | Chứa các rule đã xây dựng sẵn cho các hệ điều hành CentOS, RedHat, Oracle từ phiên bản 4.x, cho phép sinh các logs cần thiết phục vụ việc giám sát an toàn thông tin trên máy chủ                                                                                                                                                                  |
|  3  | Tệp centos6_audit.rules                   | Chứa các rule đã xây dựng sẵn cho các hệ điều hành CentOS, RedHat, Oracle phiên bản 6.x, cho phép sinh các logs cần thiết phục vụ việc giám sát an toàn thông tin trên máy chủ                                                                                                                                                                                               |
|  4  | Tệp rhel6_audit.rules                     | Chứa các rule đã xây dựng sẵn cho các hệ điều hành RedHat phiên bản 6.x, cho phép sinh các logs cần thiết phục vụ việc giám sát an toàn thông tin trên máy chủ                                                                                                                                                   |
|  5  | Tệp ubuntu_audit.rules                    | Chứa các rule đã xây dựng sẵn cho các hệ điều hành từ phiên bản Ubuntu 20 hoặc Debian 10 trở lên, cho phép sinh các logs cần thiết phục vụ việc giám sát an toàn thông tin trên máy chủ                                                                                                                                              |
|  6  | Tệp ubuntu16_18_audit.rules               | Chứa các rule đã xây dựng sẵn cho hệ điều hành  Ubuntu 18.04 cho phép sinh các logs cần thiết phục vụ việc giám sát an toàn thông tin trên máy chủ                                                                                                                                                                                      |
|  7  | Tệp fedora20_audit.rules                  | Chứa các rule đã xây dựng sẵn cho hệ điều hành  Fedora 20 cho phép sinh các logs cần thiết phục vụ việc giám sát an toàn thông tin trên máy chủ                                                                                                                                                                                      |
|  8  | Tệp suse12_audit.rules, suse12_sp5_audit.rules                    | Chứa các rule đã xây dựng sẵn cho hệ điều hành  SUSE 12.x cho phép sinh các logs cần thiết phục vụ việc giám sát an toàn thông tin trên máy chủ                                                                                                                                                                                      |
|  9  | Tệp rsyslog_auditd.conf                   | Chứa cấu hình dịch vụ rsyslog cho phép đẩy audit logs về hệ thống SIEM-RSA. Mặc định sử dụng giao thức UDP trên cổng 514. Có thể thay đổi sử dụng giao thức TCP trên cổng 514.                                                                                                                                |
|  10 | Tệp rsyslog6_auditd.conf                  | Chứa cấu hình dịch vụ rsyslog cho phép đẩy audit logs về hệ thống SIEM. Mặc định sử dụng giao thức UDP trên cổng 514. Có thể thay đổi sử dụng giao thức TCP trên cổng 514. Sử dụng cho các bản rsyslog cũ.                                                                                                                               |
|  11 | Tệp syslogng_auditd.conf                  | Chứa cấu hình dịch vụ syslog-ng cho phép đẩy audit logs về hệ thống SIEM. Mặc định sử dụng giao thức UDP trên cổng 514. Có thể thay đổi sử dụng giao thức TCP trên cổng 514.                                                                                                                               |
|  12 | Tệp rsyslog.te, rsyslog.pp, rsyslog.mod, rsyslog6.pp   | Chứa cấu hình SELinux cho phép dịch vụ rsyslog truy cập và đọc các tệp audit logs                                                                                                                                                                                                                                                                                                                                                                                                                    |
|  13 | Tệp linux_auditd.sh          | Chứa script cho phép kiểm tra trạng thái dịch vụ auditd, tự động cấu hình audit rule cho phép sinh các logs cần thiết phục vụ việc giám sát an toàn thông tin trên máy chủ, cấu hình dịch vụ rsyslog đẩy audit logs về hệ thống SIEM. Các script này cho phép cấu hình trên nhiều nền tảng hệ điều hành như CentOS, RedHat, Oracle từ phiên bản 4.x trở lên và Ubuntu từ phiên bản 16.04 trở lên.                                                                                                                                     |                                                                                                                                                                                                                                                    |

Các script thực thi (*.sh) được viết bằng bash shell trên linux, được xây dựng dưới dạng các mô-đun cho phép dễ dàng quản lý và cập nhật. Trong các script đều chứa các đoạn mã nguồn cho phép tự động kiểm tra thông tin phiên bản hệ điều hành và thực thi các mô-đun tương ứng. 

Đối với một số máy chủ khi chạy script để cấu hình selinux cho phép dịch vụ rsyslog đọc tệp audit log bị thông báo lỗi, cần kiểm tra lại tệp rsyslog.te. Tực hiện cài đặt thêm một số thư viện như checkpolicy-2.5-8.el7.x86_64.rpm và policycoreutils-python-2.5-34.el7.x86_64.rpm được tải từ kho lưu trữ các package cho linux tại địa chỉ sau: https://centos.pkgs.org/. Sau đó sử dụng các thư viện trên để tiến hành biên dịch lại tệp rsyslog.pp từ tệp rsyslog.te và thực hiện cài đặt như ban đầu. 

## 3. Execution:
Để thực hiện cấu hình, người quản trị thực hiện các thao tác sau: 

**Bước 1:** Thiết lập IP của SIEM / Log Collector 

`Cập nhật giá trị biến siem_ip trong script linux_auditd.sh`

**Bước 2:** Cấp quyền thực thi cho script cài đặt 

`$ cd linux_auditd_v3.7.1`

`$ chmod +x *.sh`

**Bước 3:** Chuyển Windows-style line endings sang Unix-style 

`$ sed -i 's/\r$//' *.sh`

**Bước 4:** Chạy script cấu hình 

`$ sudo ./linux_auditd.sh`
