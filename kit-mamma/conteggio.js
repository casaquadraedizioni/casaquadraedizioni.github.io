(() => {
 const endpoint='https://cq-kit-mamma.casaquadraedizioni-bbc.workers.dev';
 const send=event=>{
   try {
    fetch(endpoint+'/'+event,{method:'POST',credentials:'omit',referrerPolicy:'no-referrer',keepalive:true,redirect:'error'}).catch(()=>{});
   } catch {}
 };
 const items={'kit-mamma.pdf':'kit','albero-a3.pdf':'albero','cartoline.zip':'cartoline'};
 for(const link of document.querySelectorAll('a[download]')){
   const id=items[link.getAttribute('href')];
   if(id) link.addEventListener('click',()=>send(id));
 }
 if(document.prerendering) document.addEventListener('prerenderingchange',()=>send('visita'),{once:true});
 else send('visita');
})();
