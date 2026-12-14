import {normalize} from './domain.cjs';
export const BASE='https://digitalinnovationone.github.io/fake-data-api-lamborghini';
export async function fetchCars(){const controller=new AbortController();const timer=setTimeout(()=>controller.abort(),10000);try{const response=await fetch(`${BASE}/api/lamborghini.json`,{signal:controller.signal});if(!response.ok)throw Error(`HTTP ${response.status}`);return normalize(await response.json());}finally{clearTimeout(timer);}}
