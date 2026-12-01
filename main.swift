
struct BankAccount {
    var accountHolder: String
    var accountNumber: Int
    var balance: Float

    // Add money
    mutating func addMoney(amount: Float) {
        if amount <= 0 {
            print("Amount must be greater than zero")
        } else {
            balance += amount
        }
    }

    // Remove money
    mutating func removeMoney(amount: Float) {
        if amount <= 0 {
            print("Amount must be greater than zero")
        } else if amount > balance {
            print("Insufficient balance")
        } else {
            balance -= amount
        }
    }



  
}


class Bank{
  var bankName : String = ""
  var accounts : [BankAccount] = []

  func addAccount(account : BankAccount){
    accounts.append(account)
  }

  func showAccounts(){
    for account in accounts{
      print("\(account.accountHolder) - \(account.accountNumber) - \(account.balance)")
    }
  }

 func findAccount(accountNumber : Int){
   var found = false

   for account in accounts{
     if account.accountNumber == accountNumber {
        print("Account found!")
        print("Name: \(account.accountHolder)")
        print("Account Number: \(account.accountNumber)")
        print("Balance: \(account.balance)")

        found = true
     }
     
   }
   if found == false {
     print("Account not found")
   }
 }

 
}

var bank = Bank()
bank.bankName = "MyBank"

var acc1 = BankAccount(
    accountHolder: "Ali",
    accountNumber: 1001,
    balance: 5000
)

var acc2 = BankAccount(
    accountHolder: "Murad",
    accountNumber: 1002,
    balance: 3000
)

bank.addAccount(account: acc1)
bank.addAccount(account: acc2)


while true {
    print("\n======= MY BANK =======")
    print("1. Show all accounts")
    print("2. Find account")
    print("3. Deposit money")
    print("4. Withdraw money")
    print("5. Exit")
    print("Choose an option:")

let choice = readLine()!

switch choice {
  case "1" : bank.showAccounts()
  case "2" : 
  print("Enter account number:")
  let number = Int(readLine()!)!
  bank.findAccount(accountNumber : number)
  case "5" : 
  print("Goodbye")
  break
  default : print("error")
  
}
  
}



