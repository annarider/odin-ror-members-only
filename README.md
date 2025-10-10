# README

This README would normally document whatever steps are necessary to get the
application up and running.

Things you may want to cover:

* Ruby version: 
ruby 3.4.2 (2025-02-15 revision d2930f8e7a) +PRISM [arm64-darwin24]

* System dependencies
Use Devise for authentication

* Configuration

* Database creation

* Database initialization

* Data Model
User (Devise generated)
username:string
email:string
password:password_digest 
has_many posts

Post
title:text
body:text

belongs_to user

* How to run the test suite

* Services (job queues, cache servers, search engines, etc.)

* Deployment instructions
