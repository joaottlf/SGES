import { api } from "/js/api.js";

export async function load_event_charts(event_id) {
    const container = document.getElementById("charts_container") || document.createElement("div");
    container.id = "charts_container";
    container.innerHTML = "";
    container.style.display = "grid";
    container.style.gridTemplateColumns = "repeat(2, 1fr)";
    container.style.gap = "20px";
    container.style.padding = "20px";
    
    document.getElementById("body_content").appendChild(container);

    try {
        const data = await api.charts(event_id);

        if (!data) {
            container.innerHTML = "<p>Não foi possível carregar os gráficos.</p>";
            return;
        }

        renderBarChart(
            container,
            "lotacao_setores",
            data.lotacao_setores,
            "sector",
            "sold",
            "Lotação por Setor"
        );

        renderPieChart(
            container,
            "status_ingressos",
            data.status_ingressos,
            "status",
            "total",
            "Distribuição de Status dos Ingressos"
        );

        renderBarChart(
            container,
            "vendas_vendedores",
            data.vendas_vendedores,
            "seller",
            "total_sold",
            "Ingressos Vendidos por Vendedor"
        );

        renderBarChart(
            container,
            "validacoes_validadores",
            data.validacoes_validadores,
            "validator",
            "total_validated",
            "Ingressos Validados por Validador"
        );
    } catch (error) {
        console.error("Erro ao carregar gráficos:", error);
        container.innerHTML = "<p>Erro ao carregar gráficos.</p>";
    }
}


function renderBarChart(container, id, dataset, xKey, yKey, title) {
    if (!dataset || dataset.length === 0) {
        const msg = document.createElement("p");
        msg.textContent = `Sem dados para ${title}.`;
        container.appendChild(msg);
        return;
    }

    const div = document.createElement("div");
    div.id = id;
    div.style.width = "100%";
    div.style.height = "400px";
    container.appendChild(div);

    const trace = {
        x: dataset.map(item => item[xKey]),
        y: dataset.map(item => item[yKey]),
        type: "bar"
    };

    Plotly.newPlot(div, [trace], { title });
}


function renderPieChart(container, id, dataset, labelKey, valueKey, title) {
    if (!dataset || dataset.length === 0) {
        const msg = document.createElement("p");
        msg.textContent = `Sem dados para ${title}.`;
        container.appendChild(msg);
        return;
    }

    const div = document.createElement("div");
    div.id = id;
    div.style.width = "100%";
    div.style.height = "400px";
    container.appendChild(div);

    const trace = {
        labels: dataset.map(item => item[labelKey]),
        values: dataset.map(item => item[valueKey]),
        type: "pie"
    };

    Plotly.newPlot(div, [trace], { title });
}
