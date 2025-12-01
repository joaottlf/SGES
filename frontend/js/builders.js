import { load_event_charts } from "/js/charts.js";


export function create_header(options = {}) {
    const {
        entity,
        type = "profile",
        title = "Nome do usuário",
        message = "Seja bem-vindo(a)!",
        onClick = null
    } = options;

    const header_content = document.createElement("div");

    const header_link = document.createElement("a");
    header_link.textContent = title;
    header_link.classList.add("header_link", "fs-2", "d-flex", "align-items-center", "justify-content-center", "py-2", "flex-row-reverse", "text-decoration-none", "text-white");

    const header_icon = document.createElement("img");
    header_icon.src = type === "profile" ? `/icons/profileIcon.svg` : `/icons/backIcon.svg`;
    header_icon.classList.add("header_icon");

    const header_message = document.createElement("p");
    header_message.textContent = message || "Seja bem-vindo(a)!";
    header_message.classList.add("header_message", "text-center", "py-1", "text-white");
    header_message.style.setProperty("--selected-color", entities[entity][1]);

    header_link.appendChild(header_icon);
    header_content.appendChild(header_link);
    header_content.appendChild(header_message);

    if (onClick) {
        header_link.addEventListener("click", (event) => {
            event.preventDefault();
            onClick();
        });
    }

    return header_content;
}

export function create_nav_cards(entity, onClick) {
    const cards_container = document.createElement("nav");
    cards_container.classList.add("d-flex", "align-items-center", "justify-content-center", "gap-4");
    
    Object.entries(entities).forEach(([key, value]) => {
        const card = document.createElement("div");
        card.classList.add("nav_card", "d-flex", "p-2", "align-items-center", "justify-content-center", "rounded-3", "flex-row-reverse", "gap-1", "fs-4");
        card.textContent = value[0];
        card.onclick = () => onClick(key);

        const card_icon = document.createElement("img");
        card_icon.src = `/icons/${key}Icon-disabled.svg`;
        card_icon.classList.add("nav_card_icon");

        if(entity === key) {
            card.style.setProperty("--dark-shadow", "#FFFFFF");
            card.style.setProperty("--selected-color", value[1]);
            card_icon.src = `/icons/${entity}Icon.svg`;
        }

        card.appendChild(card_icon);
        cards_container.appendChild(card);
    });
    return cards_container;
}

export function create_entity_list(entity, data, onClick) {
    if(entity === "validation") {
        if (entity === "validation") {
            const code_form = document.createElement("form");
            code_form.classList.add(
                "d-flex",
                "flex-column",
                "justify-content-center",
                "align-items-center",
                "mt-5",
                "mx-auto",
                "gap-3"
            );
            code_form.style.maxWidth = "40vw";

            code_form.innerHTML = `
                <div class="error" id="error_message"></div>
                <label for = "code">Código do ingresso</label>
                <input class="input-validation" type="text" id="code" placeholder="Ex: A1B2C3" required>
                <button class="button-validation" type="submit">VALIDAR</button>
            `;

            code_form.addEventListener("submit", (e) => {
                e.preventDefault();
                const code = {"code_tickets" : `"${document.getElementById("code").value.trim()}"`};
                onClick(code);
            });

            return code_form;
        }

    } else {
        const entity_list = document.createElement("ul");
        entity_list.classList.add("d-flex", "flex-column", "align-items-center", "mt-4", "gap-2");
        const register_button = document.createElement("button");
        register_button.classList.add("button");
        register_button.textContent = "CADASTRAR";
        register_button.onclick = () => onClick(entity, null);
        entity_list.appendChild(register_button);

        data.forEach(item => {
            const entity_item = document.createElement("li");
            entity_item.textContent = item[`name_${entity}`] || item['code_tickets'];
            entity_item.classList.add("entity_item", "d-flex", "align-items-center", "justify-content-between", "p-2", "rounded-3", "fs-5");
            entity_item.onclick = () => onClick(entity, {[`id_${entity}`] : item[`id_${entity}`]});

            const entity_item_icon = document.createElement("img");
            entity_item_icon.src = "/icons/entityItemIcon.svg";
            entity_item_icon.classList.add("entity_item_icon");
            entity_item.appendChild(entity_item_icon);

            entity_list.appendChild(entity_item);
        });
        return entity_list;
    }
}

export function create_events_carousel(data, onClick) {
    const carousel_container = document.createElement("div");
    carousel_container.classList.add("carousel_container");
    carousel_container.innerHTML = `
        <img src="/icons/previousIcon.svg" class="carousel_button" id="event-prev">
        <div class="slide_container">
            <div class="slide_track"></div>
        </div>
        <img src="/icons/nextIcon.svg" class="carousel_button" id="event-next">
    `;
    body_content.appendChild(carousel_container);

    const slide_track = carousel_container.querySelector(".slide_track");
    const prevButton = carousel_container.querySelector("#event-prev");
    const nextButton = carousel_container.querySelector("#event-next");

    const sortedData = [...data].sort((a, b) => new Date(a.date_events) - new Date(b.date_events));
    const limitedData = sortedData.slice(0, 5);

    limitedData.forEach((event) => {
        const slide = document.createElement("div");
        slide.classList.add("slide");
        slide.innerHTML = `
            <h5>${event.name_events}</h5>
            <p>Data: ${new Date(event.date_events).toLocaleDateString()}</p>
            <p>Horário: ${event.start_events} - ${event.end_events}</p>
        `;
        const detailsButton = document.createElement("button");
        detailsButton.textContent = "Ver detalhes";
        detailsButton.addEventListener("click", () => {
            onClick("events", { id_events: event.id_events });
        });
        slide.appendChild(detailsButton);
        slide_track.appendChild(slide);
    });

    const slides = slide_track.querySelectorAll(".slide");
    let currentIndex = 0;

    function updateCarousel() {
        const offset = -currentIndex * 80;
        slide_track.style.transform = `translateX(${offset}vw)`;

        prevButton.src = currentIndex === 0 
            ? "/icons/previousIcon-disabled.svg" 
            : "/icons/previousIcon.svg";

        nextButton.src = currentIndex === slides.length - 1 
            ? "/icons/nextIcon-disabled.svg" 
            : "/icons/nextIcon.svg";

        prevButton.style.pointerEvents = currentIndex === 0 ? "none" : "auto";
        nextButton.style.pointerEvents = currentIndex === slides.length - 1 ? "none" : "auto";

        const currentEvent = limitedData[currentIndex];
        load_event_charts(currentEvent.id_events);
    }

    prevButton.addEventListener("click", () => {
        if (currentIndex > 0) {
            currentIndex--;
            updateCarousel();
        }
    });

    nextButton.addEventListener("click", () => {
        if (currentIndex < slides.length - 1) {
            currentIndex++;
            updateCarousel();
        }
    });

    updateCarousel();
}


const entities = {
    events: ["Eventos", "#a2ca02"],
    users: ["Usuários", "#1331a1"],
    clients: ["Clientes", "#f8b62f"],
    tickets: ["Ingressos", "#f31366"],
    validation: ["Validação", "#f44528"]
}
