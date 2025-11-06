import asyncdispatch, httpclient, json, strutils, std/times

const api = "https://one-joke-a-day.gregoryalary.xyz/api"
var headers = newHttpHeaders({
  "Connection": "keep-alive", 
  "Host": "one-joke-a-day.gregoryalary.xyz", 
  "Content-Type": "application/x-www-form-urlencoded", 
  "accept": "application/json, text/plain, */*", 
  "user-agent": "okhttp/4.12.0"
})

proc get_joke*(date: string = ""): Future[JsonNode] {.async.} =
  let client = newAsyncHttpClient()
  client.headers = headers
  var actualDate = date
  if actualDate == "":
    let currentDate = now()
    actualDate = currentDate.format("yyyy-MM-dd")
  
  try:
    let response = await client.get(api & "/joke/" & actualDate)
    let body = await response.body
    result = parseJson(body)
  finally:
    client.close()
