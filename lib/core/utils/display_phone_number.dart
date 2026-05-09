String  displayPhoneNumber(String phoneNumber) {
    if (phoneNumber.startsWith('+') && phoneNumber.length > 4) {
      return '${phoneNumber.substring(0, 4)} ${phoneNumber.substring(4)}';
    }
    return phoneNumber;
  }