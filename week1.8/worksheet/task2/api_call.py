import requests

url = "https://dummyjson.com/products/search"
response = requests.get(url, params={"q": "apple"})
response.raise_for_status()
output = []
data = response.json()
for product in data["products"]:
    output.append(product["title"])
print(output.__len__())