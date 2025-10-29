# IMPLEMENTAR AS REGRAS
# - Qualquer célula viva com menos de duas células vizinhas vivas morre, como se por subpopulação.
# - Qualquer célula viva com dois ou três vizinhos vivos vive para a próxima geração.
# - Qualquer célula viva com mais de três células vizinhas vivas morre, como se fosse por superpopulação.
# - Qualquer célula morta com exatamente três vizinhas vivas se torna uma célula viva, como se fosse por reprodução.

# DADO UM GRID row x col
# SEED - valido um padrão conhecido através de um SEED
# TESTE?
# INVESTIGAR VIZINHOS
# APLICAR AS REGRAS
# GERAR UM NOVO GRID

SIZE = 5
LIVE = 'o'
DEAD = '.'

grid = Array.new(SIZE) { Array.new(SIZE, DEAD) }

grid.each_with_index do |row, _row_idx|
  row.each_with_index do |col, _col_idx|
    print "#{col} "
  end
  puts
end

# SIZE.times do
#   SIZE.times do
#     print "#{DEAD} "
#   end
#   puts
# end
