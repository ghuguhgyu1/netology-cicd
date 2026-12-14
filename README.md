# Практическое задание «Что такое DevOps. CI/CD»

Репозиторий содержит минимальное Go-приложение, unit-тест, Dockerfile и declarative Jenkinsfile. Pipeline последовательно запускает тесты, собирает Docker-образ, собирает Go-бинарник и загружает его в raw-hosted репозиторий Nexus.

## 1. Freestyle job

В Jenkins создайте Freestyle Project и подключите этот репозиторий:

- Repository URL: https://github.com/ghuguhgyu1/netology-cicd.git
- Branch: */main
- Build step — Execute shell:

~~~sh
go test ./...
docker build -t hello-world:$BUILD_NUMBER .
~~~

На Jenkins-агенте должны быть установлены Go и Docker CLI, а пользователь Jenkins должен иметь доступ к Docker daemon.

## 2. Declarative Pipeline

Создайте Pipeline job с определением Pipeline script from SCM, укажите Git-репозиторий выше и путь Jenkinsfile.

## 3. Публикация бинарника в Nexus

1. Установите Nexus Repository Manager и создайте репозиторий типа raw (hosted) с именем raw-releases.
2. В Jenkins добавьте Secret text credential с ID nexus-url — базовый URL Nexus без завершающего слеша.
3. Добавьте Username with password credential с ID nexus-raw для учётной записи Nexus.
4. Запустите Pipeline. Файл hello-world-${BUILD_NUMBER} будет отправлен в raw-репозиторий.

Секреты и пароли в исходный код не записываются. Задание со звёздочкой про версионирование отдельно не выполнялось.
