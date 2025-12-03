def convert_minutes(total_minutes):
    hours = total_minutes // 60
    mins = total_minutes % 60

    if hours > 0 and mins > 0:
        return f"{hours} hrs {mins} minutes"
    elif hours > 0:
        return f"{hours} hrs"
    else:
        return f"{mins} minutes"


print(convert_minutes(130))   
print(convert_minutes(110))  
