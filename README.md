Por que o StatefulWidget? Porque a tela precisa mudar de visual e atualizar as informações dinamicamente após uma ação.
O que muda na tela? O texto (ou número) que exibe o valor atualizado após o clique.
Qual variável mudou? A variável que guarda o estado (como o _counter ou _contador).
O que o setState() faz? Ele avisa o Flutter: "Os dados mudaram, redesenhe a tela agora!".
E se não usar o setState()? O valor muda na memória, mas a tela fica travada no valor antigo. Parece que o botão quebrou.