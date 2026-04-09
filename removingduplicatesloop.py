def remove_duplicates(text):
    result = ""

    for char in text:
        if char not in result:
            result += char
    
    return result
    
text = input("Enter string: ")
print(remove_duplicates(text))
