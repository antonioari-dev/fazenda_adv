

## Para ter alguma interacao com alguma figura, deve-se atrelar a essa figura um no,
##que pode ser um coloreact ou um no

##para mater uma informacao fixa na tela, basta colocar no no "seguta_info"


 ## para adcionar uma imagem de um sprite que possui varias imagens, delecionae a opcao Sprite2D
## e va na aba animation, ele funciona como uma navegacao dentro da imagem, seleconando os
##pontos, podemos chegar ate a imagem que queremos em 'Frame'


##Para adcionar fisica aos elementos individualmente em um cenario: selecione o nivel do timerleyer
##onde esta o elemento que deseja criar fisica, em seguida va em no inspetor e clic em 
##'Physical layeres' e clic em 'Adiconar Elemento'. Em seguida va para o tilerset 
## e clic em 'pintar' e selecione a opçao 'adcionar propriedade', depois va ate a
##opçao 'Fisica' e pronto. Bastar desenhar a area que deseja fazer fisica. 

##Sistema de craft ou sitema para conseguir materiais para fazer alguma acao ou fazer 
##um outro material:Primeira coisa e dar dica da açao a ser executada, um exemplo 
##e colocando a perssonagem para se aproximar do item que dira o que deve ser feito;Segundo 
##seria criar as variaveis que serao os tiens necessarios para o novo item em seguida
##fazer uma condiçao que necessitara que essas variaveis de itens atendam ao requisito dessa
##condicao.

##Para cria animaçao de dialogo, atraves do animatedplay com label, apos criar
##animacao va ao label e clic em DisplayText, entao clic na chave em Visible Ratio
##Escreva na caixa do label para ver o resultado, o priemiro clic seleciona o inicio da frase,
##arraste o cursor ate o final e clic novamente na chave, animaçao sera aquilo

##Para adcionar uma imagem no inventario juntamnete com a contagem de seu valor atual
##deve-se fazer o seguinte:Primeiro- para adicionar uma imagem, deve-se criar um sprite
##dentro do "segurar_info" dentro do no que esta o inventario, ajustar o tamanho desejado.
##para colocar os valores deve-se criar uma variavel global, recomenda-se usar o nome dessa
##variavel com o mesmo nome do item criado, criar uma label para escrever essas informaçoes
##e dentro dessa label criar um script, dentro desse script, na funçao Delta, fazer uma 
##condiçao para mostrar a label e o esprit, para atender aquela dondiçao. Chamando a variavel
##global com um "text = str ('Variavleglobal')", as informaçoes serao exibidas em tempo real.

##IMPORTANTE: Para explorar arvores ou pedras para extrair materiais, por exemplo, deve: Criar uma Area2D 
##para ser aquele objeto, atrela-lo uma colisionbody e acrecente um staticbody para que ele reaga a interaçao com o perssonagem. em 
##seguida faça a animaçao correspondente desejada, como arvore caindo ou rocha quebrando. crie um script
##nesse objeto, para realizar as chamdas das animaçoes, com entrada e saida do body do perssonagem. 
##Crie a propriedade de ser trazer uma cena, exemplo do tronca da arvore cortada, no script principal.
##para a arvore crescer novamente, apos acortada crie um variavel global que adciona a informaçao que
##essa arvore foi crotada e com a alimentaçao dessa variavel use como condiçao para trazer a cena do tronco.


##para criar uma barra de xp e de nivel: Nivel pode ser uma label associada a uma 
##variavel global que sempre que uma açao especifica realizada alimentar essa variavel
##o nivel ira aumentar. Para criar uma barra de xp existe um no chmado "progressbarra"
##associei a esse no uma variavel global que a mendida que essa variavel tambem for
##sendo alimentada o xp ira aumnetar sua porcentagem














##
