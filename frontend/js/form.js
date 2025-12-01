const label_map = {
    events: [
        {
            type: "text",
            name: "name_events",
            title: "Nome do evento:",
            isRequired: true
        },
        {
            type: "text",
            name: "date_events",
            title: "Data do evento:",
            isRequired: true,
            inputType: "date"
        },
        {
            type: "text",
            name: "start_events",
            title: "Horário de início:",
            isRequired: true,
            inputType: "time"
        },
        {
            type: "text",
            name: "end_events",
            title: "Horário de finalização:",
            isRequired: true,
            inputType: "time"
        },
        {
            type: "text",
            name: "capacity_events",
            title: "Capacidade total do evento:",
            isRequired: true,
            inputType: "number",
            validators: [
                {
                    type: "expression",
                    expression: "{sum_sectors_capacity} == {self}",
                    text: "A soma da capacidade dos setores deve ser exatamente igual à Capacidade Total do evento."
                    }
            ]
        },
        {
            type: "paneldynamic",
            name: "sectors",
            title: "Setores do Evento",
            templateElements: [
                {
                    type: "text",
                    name: "name_sectors",
                    title: "Nome do Setor:",
                    isRequired: true
                },
                {
                    type: "text",
                    name: "capacity_sectors",
                    title: "Capacidade do Setor:",
                    inputType: "number",
                    isRequired: true
                }
            ],
            panelCount: 1,
            minPanelCount: 1,
            panelAddText: "Adicionar novo setor",
            panelRemoveText: "Remover setor"
        }
    ],
    users: [
        {
            type: "text",
            name: "name_users",
            title: "Nome completo:",
            isRequired: true
        },
        {
            type: "text",
            name: "cpf_users",
            title: "CPF:",
            isRequired: true
        },
        {
            type: "text",
            name: "email_users",
            title: "E-mail:",
            isRequired: true
        },
        {
            type: "dropdown",
            name: "type_users",
            title: "Tipo de usuário:",
            isRequired: true,
            choices: [
                {value: "administrator", text: "Administrador"},
                {value: "validator", text: "Validador"},
                {value: "seller", text: "Vendedor"}
            ]
        },
        {
            type: "text",
            name: "password_users",
            title: "Senha do usuário:",
            isRequired: true
        }
    ],
    clients: [
        {
            type: "text",
            name: "name_clients",
            title: "Nome completo:",
            isRequired: true
        },
        {
            type: "text",
            name: "cpf_clients",
            title: "CPF:",
            isRequired: true
        },
        {
            type: "text",
            name: "email_clients",
            title: "E-mail:",
            isRequired: true
        }
    ],
    tickets: [
        {
            type: "text",
            name: "code_tickets",
            title: "Código:",
            isRequired: true,
            visibleIf: "{id_tickets} != null"
        },
        {
            type: "dropdown",
            name: "status_tickets",
            title: "Status:",
            isRequired: true,
            choices: [
                {value: "available", text: "Disponível"},
                {value: "canceled", text: "Cancelado"},
                {value: "validated", text: "Validado"}
            ],
            visibleIf: "{id_tickets} != null"
        },
        {
            type: "dropdown",
            name: "clients_id",
            title: "E-mail do cliente:",
            isRequired: true,
            choicesByUrl: {
                url: "http://localhost:5501/api/clients",
                valueName: "id_clients",
                titleName: "email_clients"
            }
        },
        {
            type: "dropdown",
            name: "events_id",
            title: "Nome do evento:",
            isRequired: true,
            choicesByUrl: {
                url: "http://localhost:5501/api/events",
                valueName: "id_events",
                titleName: "name_events"
            }
        },
        {
            type: "dropdown",
            name: "sectors_id",
            title: "nome do setor:",
            isRequired: true,
            choicesByUrl: {
                url: "http://localhost:5501/api/sectors",
                valueName: "id_sectors",
                titleName: "name_sectors"
            }
        },
        {
            type: "dropdown",
            name: "users_id",
            title: "E-mail do vendedor:",
            isRequired: true,
            choicesByUrl: {
                url: "http://localhost:5501/api/users",
                valueName: "id_users",
                titleName: "email_users"
            }
        },
        {
            type: "dropdown",
            name: "validator_id",
            title: "E-mail do validador:",
            isRequired: true,
            choicesByUrl: {
                url: "http://localhost:5501/api/users",
                valueName: "id_users",
                titleName: "email_users"
            },
            visibleIf: "{id_tickets} != null"
        }
    ]
}

export function generate_form(entity) {
    const form = {
        pages: [
            { name: "Formulário" },
            { elements: label_map[entity] }
        ],
        calculatedValues: [
            {
                name: "sum_sectors_capacity",
                expression: "sumInArray({sectors}, 'capacity_sectors')"
            }
        ],
        checkErrorsMode: "onComplete"
    }

    return form;
}