# Petgram API

Ruby on Rails API for Petgram — Instagram clone for pets 🐾

## Stack
- Rails 8 API
- PostgreSQL
- Devise + JWT auth
- ActiveStorage
- Kaminari pagination

## Setup
```bash
bundle install
rails db:create db:migrate db:seed
rails s
```

## Features
- Auth (register/login/logout)
- Posts with photos
- Likes, Comments
- Follow/Unfollow
- Notifications
- Search users
- Infinite scroll
