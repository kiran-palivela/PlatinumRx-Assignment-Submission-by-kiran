def convert_minutes(minutes):
    hrs = minutes // 60
    mins = minutes % 60

    if hrs > 0 and mins > 0:
        return f"{hrs} hr{'s' if hrs > 1 else ''} {mins} minute{'s' if mins > 1 else ''}"
    elif hrs > 0:
        return f"{hrs} hr{'s' if hrs > 1 else ''}"
    else:
        return f"{mins} minute{'s' if mins > 1 else ''}"


# Example usage
print(convert_minutes(130))  # 2 hrs 10 minutes
print(convert_minutes(110))  # 1 hr 50 minutes

