This project is a temple for creation roguelike with Love2D.

The library Evolved is used for most of the thinks.

Structure

Vendor : External Libary
Lib : Stand Alone object and usefull function to use the game
Ecs : The ecs architecture
 - Fragment used in the application (Tag, Components), they are spawn to be available for entities
 - Systems they are entities with specials fragement, the general rules is don't spawn directly entities


 # Entities

 Entities defined in folders "entities" (globaly or by scene) must not be spawn directly but returned by a function to be able to add fragments without modify the original entity.

 We can call that a "factory" for entities or an entity creator.


 # Animation
 Duration
 elapsed
 on_update
 on_done

