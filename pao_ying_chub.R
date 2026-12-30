# Homework

# 1. Pao Ying Chub
sample(1:3, size=1)
sample(c("🧸", "🎀", "💖"), size=1)

#start

pao_ying_hup <- function() {
  
  print("💥 Hello! Welcome to pao ying chub game!💥")
  print("🎮 Game rules:")
  print("h = hammer🔨, s = scissors✂️, p = paper🧻")
  print("You can play 5 rounds.")
  print("Type 'exit' to end the game.😆")
  
  game_round <- 0
  
  your_win <- 0
  your_tie <- 0
  your_loss <- 0
  
  com_win <- 0
  com_tie <- 0
  com_loss <- 0
  
  while (game_round < 5) {
    
    user_hand <- readline("👉 Choose your hand: ")
    
    # Exit the game
    if (user_hand == "exit") {
      break
    }
    
    # Check valid input
    if (!(user_hand %in% c("h", "s", "p"))) {
      print("Invalid choice! Try again.")
      next
    }
    
    com_hand <- sample(c("h", "s", "p"), 1)
    
    print(paste("🤖 Computer chooses:", com_hand))
    
    # User wins
    if ((user_hand == "h" & com_hand == "s") |
        (user_hand == "s" & com_hand == "p") |
        (user_hand == "p" & com_hand == "h")) {
      
      your_win <- your_win + 1
      com_loss <- com_loss + 1
      print("🎉 You win!")
      
      # Computer wins
    } else if ((user_hand == "h" & com_hand == "p") |
               (user_hand == "s" & com_hand == "h") |
               (user_hand == "p" & com_hand == "s")) {
      
      your_loss <- your_loss + 1
      com_win <- com_win + 1
      print("🤫 You lose!")
      
      # Tie
    } else if (user_hand == com_hand) {
      
      your_tie <- your_tie + 1
      com_tie <- com_tie + 1
      print("👀 It's a tie!")
    }
    
    game_round <- game_round + 1
    
    print(paste("Round:", game_round, "/ 5"))
  }
  
  # Final scores
  print("👾===== FINAL SCORE =====👾")
  print("-- 👀 Your Score --")
  print(paste("Your wins:", your_win, "| Your ties:", your_tie, "| Your losses:", your_loss   ))
  print("-- 🤖 Computer Score --")
  print(paste("Computer wins:", com_win, "| Computer ties:", com_tie, "| Computer losses:", com_loss))
  print("End Game! See you next time!🎁 ")
}

# Start the game
pao_ying_hup()






# 2. Pizza Order

# ==================================
# MINMINZ'S PIZZA DELIVERY 🍕
# ==================================

# 1. Payment function
pay <- function(total_price) {
  
  print("===== PAYMENT PROCESS =====")
  print(paste("Your total payment is: $", total_price))
  
  print("Choose your payment method:")
  print("1. QR Code")
  print("2. Credit Card")
  print("3. Mobile Banking")
  
  repeat {
    
    payment <- readline("How do you want to pay? (1/2/3): ")
    
    if (!(payment %in% c("1", "2", "3"))) {
      print("Invalid choice! Try again.")
      next
    }
    
    if (payment == "1") {
      print("We sent you the QR code!")
      print("Payment successful! Please wait for your meal!")
      
    } else if (payment == "2") {
      print("Credit Card payment successful!")
      print("Please wait for your meal!")
      
    } else if (payment == "3") {
      print("Mobile Banking payment successful!")
      print("Please wait for your meal!")
    }
    
    break
  }
  
  print("Thank you for ordering with Minminz's Pizza! 🍕🥰 ")
}


# 2. Ordering function
order_pizza <- function() {
  
  print("Hello! Welcome to Minminz's Pizza Delivery! 🍕🍕")
  print("We offer fresh food made with premium ingredients!")
  
  print("===== OUR MENU =====")
  print("1. Pizza: $6")
  print("2. French Fries: $3")
  print("3. Coke: $1")
  print("Type '0' to complete your order.")
  
  # Number of orders
  nums_pizza <- 0
  nums_frenchfries <- 0
  nums_coke <- 0
  
  # Prices
  price_pizza <- 0
  price_frenchfries <- 0
  price_coke <- 0
  
  # Ordering loop
  repeat {
    
    your_order <- readline(
      "What do you want to order? (1/2/3 or 0 to finish): "
    )
    
    # Complete order
    if (your_order == "0") {
      break
    }
    
    # Invalid input
    if (!(your_order %in% c("1", "2", "3"))) {
      print("Invalid choice! Try again.")
      next
    }
    
    # Add items
    if (your_order == "1") {
      
      nums_pizza <- nums_pizza + 1
      price_pizza <- price_pizza + 6
      
    } else if (your_order == "2") {
      
      nums_frenchfries <- nums_frenchfries + 1
      price_frenchfries <- price_frenchfries + 3
      
    } else if (your_order == "3") {
      
      nums_coke <- nums_coke + 1
      price_coke <- price_coke + 1
    }
    
    # Calculate totals
    total_order <- nums_pizza + nums_frenchfries + nums_coke
    total_price <- price_pizza + price_frenchfries + price_coke
    
    print(paste("Total orders:", total_order))
    print(paste("Total price: $", total_price))
    
    print("===== ORDER DETAILS =====")
    print(paste("🍕 Pizza:", nums_pizza, "pcs. | $", price_pizza))
    print(paste("🍟 French Fries:", nums_frenchfries, "pcs. | $", price_frenchfries))
    print(paste("🥤 Coke:", nums_coke, "pcs. | $", price_coke))
  }
  
  # Final bill
  total_order <- nums_pizza + nums_frenchfries + nums_coke
  total_price <- price_pizza + price_frenchfries + price_coke
  
  print("===== ORDER COMPLETED =====")
  print(paste("💥 Total items:", total_order))
  print(paste("💵 Total amount: $", total_price))
  
  # Check if customer ordered anything
  if (total_order == 0) {
    print("You haven't ordered anything. See you next time!🍕")
  } else {
    # Automatically proceed to payment
    pay(total_price)
  }
}


# 3. Start the program
order_pizza()

