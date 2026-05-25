class GameCharacter
  attr_reader :health
 
  def initialize(health)
    @health = health
  end
 
  def takeHit(damage)
    raise NotImplementedError, "takeHit must be implemented by a subclass"
  end
 
  def attack
    1
  end
end
 
class Wizard < GameCharacter
  def initialize(health, spellDamage)
    super(health)
    @spellDamage = spellDamage
  end
 
  def takeHit(damage)
    @health =0
    false
  end
 
  def attack
    @spellDamage
  end
end
 
class Warrior < GameCharacter
  def initialize(health, shield)
    super(health)
    @shield = shield
  end
 
  def takeHit(damage)
    absorbed = damage - @shield
    absorbed = 0 if absorbed < 0
    @health -= absorbed
    @health > 0
  end
end
 
# Test code
characters = []
 
2.times do |i|
  print "Enter a wizard (1) or a warrior (2): "
  choice = gets.chomp.to_i
 
  if choice == 1
    print "Enter health: "
    health = gets.chomp.to_i
    print "Enter spell damage: "
    spell_damage = gets.chomp.to_i
    characters << Wizard.new(health, spell_damage)
  else
    print "Enter health: "
    health = gets.chomp.to_i
    print "Enter shield strength: "
    shield = gets.chomp.to_i
    characters << Warrior.new(health, shield)
  end
end
 
puts "The battle begins!"
 
attacker_idx = 0
defender_idx = 1
alive = true
 
while alive
  attacker = characters[attacker_idx]
  defender = characters[defender_idx]
 
  damage = attacker.attack
  puts "Character #{attacker_idx + 1} attacks for #{damage} damage"
 
  survived = defender.takeHit(damage)
 
  if survived
    puts "Character #{defender_idx + 1} has #{defender.health} health points left"
  else
    puts "Character #{defender_idx + 1} has 0 health points left"
    puts "Character #{defender_idx + 1} died"
    puts "Character #{attacker_idx + 1} wins"
    alive = false
  end
 
  attacker_idx, defender_idx = defender_idx, attacker_idx
end