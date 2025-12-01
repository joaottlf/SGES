import { api } from "/js/api.js";
import { create_header, create_entity_list, create_nav_cards, create_events_carousel } from "/js/builders.js";
import { generate_form } from "/js/form.js";

document.addEventListener("DOMContentLoaded", () => {
    const token = localStorage.getItem("token");
    if (!token) {
        window.location.href = "login.html";
    }
    const header_content = document.getElementById("header_content");
    const body_content = document.getElementById("body_content");
    show_dashboard("events");
})

async function show_dashboard(entity) {
    header_content.innerHTML = "";
    const info = JSON.parse(localStorage.getItem("user"));
    const user_name = info["name_users"];
    header_content.appendChild(create_header(
        {
            entity, 
            type: "profile",
            title: user_name,
            message: "Seja bem-vindo(a)!",
            onClick: () => show_profile(entity)
        }));

    header_content.appendChild(create_nav_cards(entity, show_dashboard));

    body_content.innerHTML = "";
    let data;
    if(entity != "validation") {
        data = await api.select(entity);
    }
    if(entity === "events") {
        const list_link = document.createElement("a");
        list_link.textContent = "VISUALIZAR TODOS OS EVENTOS";
        list_link.classList.add("list_link");

        list_link.addEventListener("click", (e) => {
            e.preventDefault();
            body_content.innerHTML = "";
            body_content.appendChild(create_entity_list(entity, data, show_form));
        });
        body_content.appendChild(list_link);
        create_events_carousel(data, show_form);
        
    } else if(entity === "validation") {
        body_content.appendChild(create_entity_list(entity, null, validate_code));
    } else {
        body_content.appendChild(create_entity_list(entity, data, show_form));
    }
}

async function show_form(entity, info) {
    header_content.innerHTML = "";
    header_content.appendChild(create_header({
        entity,
        type: "back",
        title: "Formulário de edição",
        message: "Visualize as informações, realize alterações ou exclua o registro.",
        onClick: () => show_dashboard(entity)
    }));

    body_content.innerHTML = "";
    const survey_container = document.createElement("div");
    body_content.appendChild(survey_container);

    const survey = new Survey.Model(generate_form(entity));

    let data = null;
    let original_values = [];

    if (info != null) {
        const response = await api.search(entity, info);
        data = response[0] || null;

        if (entity === "events" && data) {
            data.start_events = formatTime(data.start_events);
            data.end_events = formatTime(data.end_events);
            const sectors_response = await api.search("sectors", { events_id: data.id_events });
            data.sectors = sectors_response || [];
            original_values = data.sectors.map(s => ({ ...s }));
        } else if(entity === "users") {
            original_values = data.password_users;
            console.log(original_values);
        }

        survey.data = data;
    }

    survey.render(survey_container);

    if(info != null) {
        survey.addNavigationItem({
            id: "delete_button",
            title: "EXCLUIR",
            visibleIndex: 51,
            action: async () => {
                if (!confirm("Tem certeza que deseja excluir este registro?")) return;
                
                if (!survey.data[`id_${entity}`]) {
                    alert("ID não encontrado. Não foi possível excluir.");
                    return;
                }
                try {
                    const idValue = survey.data[`id_${entity}`];
                    if (entity === "events") {
                        const sectors = await api.search("sectors", { events_id: idValue });
                        if (sectors?.length > 0) {
                            await api.delete("sectors", sectors);
                        }

                        const tickets = await api.search("tickets", { events_id: idValue });
                        if (tickets?.length > 0) {
                            await api.delete("tickets", tickets);
                        }
                    } else if (entity === "sectors") {
                        const tickets = await api.search("tickets", { sectors_id: idValue });

                        if (tickets?.length > 0) {
                            await api.delete("tickets", tickets);
                        }
                    } else if (entity === "clients") {
                        const tickets = await api.search("tickets", { clients_id: idValue });

                        if (tickets?.length > 0) {
                            await api.delete("tickets", tickets);
                        }
                    }

                    const resp = await api.delete(entity, [{[`id_${entity}`] : idValue}]);
                    if (resp.error) {
                        alert(`Erro ao excluir: ${resp.error}`);
                    } else {
                        alert("Registro excluído com sucesso!");
                        show_dashboard(entity);
                    }
                } catch (err) {
                    console.error(err);
                    alert("Erro na requisição de exclusão.");
                }
            }
        });
    }
    
    survey.onComplete.add(async (sender) => {
        const sender_data = sender.data;
        const isUpdate = Boolean(sender_data[`id_${entity}`]);

        if (isUpdate) {
            if(entity === "events") {

                const newSectors = sender_data.sectors || [];
                const event_data = { ...sender_data };
                delete event_data.sectors;
        
                const events_response = await api.update("events", [event_data]);
    
                if (events_response.error) {
                    return alert(`Erro ao atualizar evento: ${events_response?.error}`);
                }
    
                const originalMap = new Map(original_values.map(s => [s.id_sectors, s]));
                const toInsert = [];
                const toUpdate = [];
                const toDelete = [];
    
                newSectors.forEach(sector => {
                    if (!sector.id_sectors) {
                        sector.events_id = sender_data.id_events;
                        toInsert.push(sector);
                    } else if (originalMap.has(sector.id_sectors)) {
                        toUpdate.push(sector);
                    }
                });
    
                original_values.forEach(orig => {
                    const exists = newSectors.some(s => s.id_sectors === orig.id_sectors);
                    if (!exists) toDelete.push({"id_sectors":orig.id_sectors});
                });
    
                let ok = true;
    
                if (toInsert.length > 0) {
                    const r = await api.insert("sectors", toInsert);
                    if (!r || r.error) ok = false;
                }
                console.log(ok);
                if (toUpdate.length > 0) {
                    const r = await api.update("sectors", toUpdate);
                    if (r.error) ok = false;
                }
                console.log(ok);
                if (toDelete.length > 0) {
                    const r = await api.delete("sectors", toDelete);
                    if (r.error) ok = false;
                }
                console.log(ok);
    
                return alert(ok ? "Evento atualizado com sucesso!" : "Falha ao atualizar o evento ou seus setores.");
            } else {
                if(entity === "users" && (original_values === sender_data.password_users)) {
                    delete sender_data.password_users;
                }
                const update_response = await api.update(entity, [sender_data]);
                if(update_response.error) {
                    return alert(`Erro ao atualizar: ${update_response?.error}`);
                } else {
                    return alert(`Atualização realizada com sucesso!`);
                }
            }
            
        } else {

            if(entity === "events"){
                const sectors_data = sender_data.sectors || [];
                const event_data = { ...sender_data };
                delete event_data.sectors;
    
                const events_response = await api.insert("events", [event_data]);
                if (!events_response || events_response.error) {
                    return alert(`Erro ao cadastrar evento: ${events_response?.error}`);
                }
    
                sectors_data.forEach(sector => {
                    sector.events_id = events_response
                });
    
                const sectors_response = await api.insert("sectors", sectors_data);
                if (!sectors_response || sectors_response.error) {
                    alert(`Evento criado, mas erro ao salvar setores: ${sectors_response.error}`);
                } else {
                    alert("Evento cadastrado com sucesso!");
                }
    
                return;
            } else {
                const insert_response = await api.insert(entity, [sender_data]);
                if (insert_response.error) {
                    return alert(`Erro ao cadastrar evento: ${insert_response?.error}`);
                }
            }
        }
    });
}



async function show_profile(entity) {
    const info = JSON.parse(localStorage.getItem("user"));
    const user_name = info["name_users"];
    
    header_content.innerHTML = "";
    header_content.appendChild(create_header({
        entity, 
        type: "back", 
        title: user_name, 
        message: "Visualize as suas informações.",
        onClick: () => show_dashboard(entity)
    }));
    body_content.innerHTML = "";
    const survey_container = document.createElement("div");
    body_content.appendChild(survey_container);

    const survey = new Survey.Model(generate_form("users"));

    let data = null;
    if (info != null) {
        const response = await api.search("users", info);
        data = response[0] || null;
        console.log(info);
        survey.data = data;
    }
    survey.render(survey_container);

    if(info != null) {
        survey.addNavigationItem({
            id: "log_out_button",
            title: "SAIR",
            visibleIndex: 51,
            action: async () => {
                localStorage.clear();
                window.location.href = "login.html";
            }
        });
    }
}

async function validate_code(code) {
    if (!code) return alert("Digite um código!");

    const response = await api.change("tickets",  code );

    if (!response || response.error) {
        alert("Erro ao validar ingresso.");
        return;
    }

    if (response.affectedRows === 0) {
        alert("Código inválido ou ingresso já utilizado.");
    } else {
        alert("Ingresso validado com sucesso!");
    }
}

function formatTime(value) {
    if (!value) return "";

    const [hours, minutes] = value.split(":");

    return `${hours.padStart(2, "0")}:${minutes.padStart(2, "0")}`;
}
