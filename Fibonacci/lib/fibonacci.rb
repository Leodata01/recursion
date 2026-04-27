def fibs(number)
  fibonacci = [0,1,1]
  return fibonacci if number <= 3 

  (2...number - 1 ).each do |i|
    fibonacci << fibonacci[i] + fibonacci[i-1]
  end
  fibonacci
end

def fibs_rec(number)
  fibo = [0,1,1]
  return fibo if number <= 3

  fibo = fibs_rec(number - 1)
  fibo << fibo[-1] + fibo[-2]

   
end

p fibs(8)

p fibs_rec(8)