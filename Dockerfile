# 選擇一個 Kong 的基礎映像檔
FROM kong:latest

# 將您的宣告式配置複製到容器中
# 假設您的配置檔名為 kong.yml
COPY kong.yml /usr/local/kong/declarative/kong.yml

# 設置 Kong 以 DB-less 模式運行，並指定配置文件
ENV KONG_DATABASE=off
ENV KONG_DECLARATIVE_CONFIG=/usr/local/kong/declarative/kong.yml

# 如果您有自定義插件，也在此處進行安裝