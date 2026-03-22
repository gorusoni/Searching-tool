  GNU nano 8.7                                                                                                                                                                                                                                                                                                           search.sh                                                                                                                                                                                                                                                                                                                    
clear

figlet -c "Searching Tool"

echo "Author name:- Gourav Soni"

read -p "Enter what you want to search(domain/IP) : " domain 
echo "1. Doamin search"
echo "2. IP search"
read -p "Enter a nummber : " type
                echo "1. Nmap scan"
                echo "2. subdomain finder"
                echo "3. Reverse-ip"
                echo "4. Nikto "
                echo "5. Web Response"
                echo "6. System update"
                echo "7. what web "
                echo "8. A for all"

read -p "Enter an option to Continue With: " option
case $type  in
1)
        case $option in
        1)
                nmap -sV -p- -v -A "$domain"
                ;;
        2)
                sublist3r -d " $domain"
                ;;
        3)
                reverse "$domain"
                ;;
        4)
               nikto -h "$domain"
                ;;
        5) 
                curl "$domain"
                ;;
        6)
               sudo apt-get update -y

                ;;
        7)
               whatweb "$domain"
                ;;
        8)
                nmap -sV -p- -v -A" $domain"
                sublist3r -d "$domain"
                reverse "$domain"
                nikto -h "$domain"
                curl "$domain"
                whatweb "$domain"
                ;;
        *)
                echo "Ivalid stage"
                exit
                ;;
esac
;;

2)
        case $option in
        1)
                nmap -sV -p- -v -A "$domain"
                ;;
        2)
                sublist3r -d  "$domain"
                ;;
        3)
                reverse "$domain"
                ;;
        4)
                nikto -h "$domain"
                ;;
        5)
               apt-get update -y

                ;;
        6)
                nmap -sV -p- -v -A" $doamin"
                sublist3r -d "$domain"
                reverse "$domain"
                nikto -h "$domain"
                sudo apt-get update -y
                ;;
        *)
                echo "Invalid state" ;;
esac
;;

*)
        echo "Invalid selection"
;;
esac




