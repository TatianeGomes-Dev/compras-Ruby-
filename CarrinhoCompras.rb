carrinho = []
puts "======================================="
puts "DIGITE O NOME DO PRODUTO PARA CADASTRAR ou sair para finalizar "

nome = gets.chomp

while nome.downcase != "sair"
    puts "Digite o valor do produto: "
    valor = gets.chomp.to_f

    carrinho << { nome: nome, valor: valor }

    puts "Produto #{nome} cadastrado com sucesso."

    puts "Digite o nome do próximo produto (ou sair para finalizar.): "
    nome = gets.chomp
    

end
puts "====================="
puts "Produtos Cadastrados:"
puts "====================="
total = 0


carrinho.each do |produto| #|produto| variavel temporaria para percorrer o .each
    puts "Produto: #{produto[:nome]} -- R$ #{ '%.2f' % produto[:valor]}"
    total += produto[:valor]
   
end 

puts "Valor total:>>>> R$ #{total.round(2)} <<<<<" #PROFESSOR : round(2) nao funciona