#!/bin/bash

menu () {
	select opcao in "Criar diretorio" "Criar arquivo" "Editar Arquivo" "Ler Arquivo"  "Mover" "Copiar" "Sair"
	do
		case "$REPLY" in
			1)
				criar_diretorio
				;;
			2)
				criar_arquivo
				;;
			3)
				editar_Arquivo
				;;
			4)
				ler_Arquivo
				;;
			5)
				mover
				;;
			6)
				copiar
				;;
			7)
				echo "Saindo...."
				break
				;;
			*)
				echo "Opção invalida"
				;;
		esac
	done
}

criar_diretorio () {

	read -p "Qual o nome do diretorio: " dire

	[[ -z "$dire" ]] && dire="temporario"

	if [[ -e "$dire" ]]; then
		echo "Diretorio já existe"
		registro "ERROR" "Tentativa de criar diretorio existente"
	else
		mkdir "$dire"
		registro "INFO" "Diretorio Criado"
	fi
}

criar_arquivo () {

	read -p "Qual o nome do arquivo: " nome
	read -p "Qual a extensão: " ext

        [[ -z "$nome" ]] && nome="temporario"
	[[ -z "$ext" ]] && ext=".txt"

	arquivo="$nome.$ext"

        if [[ -e "$arquivo" ]]; then
                echo "Arquivo já existe"
                registro "ERROR" "Tentativa de criar arquivo existente"
        else
                touch "$arquivo"
                registro "INFO" "Arquivo Criado"
        fi

}

editar_arquivo () {

	read -p "Qual o arquivo que deseja editar ex. exemplo.txt" nome

	[[ -z "$nome" ]] && registro "ERROR" "Prompt vazio(mensagem de erro temporaria até eu pensar em algo)"

	if  [[ -e "$nome" ]]; then
		nano "$nome"
		registro "INFO" "Arquivo Alterado"
	else
		echo "Arquivo não existe"
		registro "ERROR" "Tentativa de editar arquivo não existente"
	fi 
}

ler_arquiv () {
echo ""
}

mover () {
echo ""
}

copiar () {
echo ""
}

registro() {
    echo "---------------------------------------------------" >> registro.log
    echo "$(date '+%Y-%m-%d %H:%M:%S') | [$1] $2" >> registro.log
    echo "Usuário: $(whoami)" >> registro.log
    echo >> registro.log
}


menu
