# To-Do
# [x] DADO UM GRID row x col
# [x] SEED - valido um padrão conhecido através de um SEED
# [x] "PERCORRER" AS GERAÇÕES
# [x] INVESTIGAR VIZINHOS
# [x] APLICAR AS REGRAS
#   - Qualquer célula viva com menos de duas células vizinhas vivas morre, como se por subpopulação.
#   - Qualquer célula viva com dois ou três vizinhos vivos vive para a próxima geração.
#   - Qualquer célula viva com mais de três células vizinhas vivas morre, como se fosse por superpopulação.
#   - Qualquer célula morta com exatamente três vizinhas vivas se torna uma célula viva, como se fosse por reprodução.
# [x] GERAR UM NOVO GRID
# --- novas tasks
# [ ] code review com Gemini
#   - deixar o code mais clean! mais "ruby-like"
# [ ] revisar para deixar mais "ruby-like"
#   - talvez class ou module (Game, Seed, Tick - generations, ...)
# [ ] TESTE? -> após o freestyle!
#   - tests unitários

SIZE = 5
DEAD = '.'
ALIVE = 'o'
GENERATIONS = 10

def count_neighbors(grid, row_idx, col_idx)
  # check grid limits
  alive_neighbors = 0

  (-1..1).each do |row_offset|
    (-1..1).each do |col_offset|
      nr = row_idx + row_offset
      nc = col_idx + col_offset

      next if row_offset == 0 && col_offset == 0

      next if nr < 0 || nr >= SIZE || nc < 0 || nc >= SIZE

      alive_neighbors += 1 if grid[nr][nc] == ALIVE
    end
  end

  alive_neighbors
end

grid = Array.new(SIZE) { Array.new(SIZE, DEAD) }

grid[1][2] = 'o'
grid[2][2] = 'o'
grid[3][2] = 'o'

current_gen = 1
GENERATIONS.times do
  # clear terminal
  system('clear')

  new_grid = Array.new(SIZE) { Array.new(SIZE, DEAD) }

  # imprimir a geração atual
  print "gen: #{current_gen}/#{GENERATIONS}\n"

  # imprimir o grid atual
  grid.each_with_index do |row, _row_idx|
    row.each_with_index do |col, _col_idx|
      print "#{col} "
    end
    puts
  end

  # contar vizinhos &&
  # aplicar as regras &&
  # popular um novo grid
  alive_neighbors = 0
  grid.each_with_index do |row, row_idx|
    row.each_with_index do |col, col_idx|
      alive_neighbors = count_neighbors(grid, row_idx, col_idx)
      if col == ALIVE && alive_neighbors < 2
        # Qualquer célula viva com menos de duas células vizinhas vivas morre, como se por subpopulação.
        new_grid[row_idx][col_idx] = DEAD
      elsif col == ALIVE && [2, 3].include?(alive_neighbors)
        # Qualquer célula viva com dois ou três vizinhos vivos vive para a próxima geração.
        new_grid[row_idx][col_idx] = ALIVE
      elsif col == ALIVE && alive_neighbors > 3
        # Qualquer célula viva com mais de três células vizinhas vivas morre, como se fosse por superpopulação.
        new_grid[row_idx][col_idx] = DEAD
      elsif col == DEAD && alive_neighbors == 3
        # Qualquer célula morta com exatamente três vizinhas vivas se torna uma célula viva, como se fosse por reprodução.
        new_grid[row_idx][col_idx] = ALIVE
      end
    end
  end

  grid = new_grid

  # incrementar geração
  current_gen += 1

  # sleep
  sleep 0.3
end
