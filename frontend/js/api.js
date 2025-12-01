const BASE_URL = "http://localhost:5501/";

async function request(path, { method = "GET", data = null } = {}) {
    try {
        const options = { method, headers: {} };
        if (data != null) {
            options.headers["Content-Type"] = "application/json";
            options.body = JSON.stringify(data);
        }
        const response = await fetch(`${BASE_URL}${path}`, options);
        if(!response.ok) {
            throw new Error(response.statusText);
        }
        return response.status === 204 ? null : await response.json();
    } catch (error) {
        console.error(`Erro API - ${method} | ${path} : ${error}`);
    }
}

export const api = {
    select : (entity)=> request(`api/${entity}`),
    insert : (entity, data)=> request(`api/${entity}`, { method: "POST", data: data }),
    update : (entity, data)=> request(`api/${entity}`, { method: "PUT", data: data }),
    delete : (entity, data)=> request(`api/${entity}`, { method: "DELETE", data: data }),
    search : (entity, data)=> request(`search/${entity}`, { method: "POST", data: data }),
    change : (entity, data)=> request(`search/${entity}`, { method: "PUT", data: data }),
    charts : (event_id) => request(`charts/${event_id}`)
};