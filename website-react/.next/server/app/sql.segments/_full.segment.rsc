1:"$Sreact.fragment"
2:I[42724,["/_next/static/chunks/22862419c937b92e.js"],"default"]
3:I[39756,["/_next/static/chunks/ff1a16fafef87110.js","/_next/static/chunks/d2be314c3ece3fbe.js"],"default"]
4:I[37457,["/_next/static/chunks/ff1a16fafef87110.js","/_next/static/chunks/d2be314c3ece3fbe.js"],"default"]
5:I[22016,["/_next/static/chunks/22862419c937b92e.js"],""]
9:I[68027,["/_next/static/chunks/ff1a16fafef87110.js","/_next/static/chunks/d2be314c3ece3fbe.js"],"default"]
:HL["/_next/static/chunks/ece3d7796dc8b52d.css","style"]
6:T83c,<section id="sql" class="section">
  <div class="container">
    <h2><svg class="section-icon" width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><polyline points="4 17 10 11 4 5"/><line x1="12" y1="19" x2="20" y2="19"/></svg> SQL Support</h2>
    <p class="section-desc">Standard SQL alongside JSON queries. Collections are tables.</p>

    <pre><code class="lang-sql"><span class="kw">SELECT</span> name, age, department
<span class="kw">FROM</span> users
<span class="kw">WHERE</span> age >= <span class="num">25</span> <span class="kw">AND</span> department = <span class="str">'Engineering'</span>
<span class="kw">ORDER BY</span> age <span class="kw">DESC</span>
<span class="kw">LIMIT</span> <span class="num">10</span>;

<span class="kw">INSERT INTO</span> users (name, age) <span class="kw">VALUES</span> (<span class="str">'Alice'</span>, <span class="num">30</span>);

<span class="kw">UPDATE</span> users <span class="kw">SET</span> age = <span class="num">31</span> <span class="kw">WHERE</span> name = <span class="str">'Alice'</span>;

<span class="kw">DELETE FROM</span> users <span class="kw">WHERE</span> status = <span class="str">'inactive'</span>;

<span class="co">-- Aggregation</span>
<span class="kw">SELECT</span> department, <span class="fn">COUNT</span>(*), <span class="fn">AVG</span>(salary)
<span class="kw">FROM</span> users
<span class="kw">GROUP BY</span> department;

<span class="co">-- Joins</span>
<span class="kw">SELECT</span> u.name, o.total
<span class="kw">FROM</span> users u
<span class="kw">JOIN</span> orders o <span class="kw">ON</span> u._id = o.user_id;

<span class="co">-- Index management</span>
<span class="kw">CREATE INDEX</span> idx_email <span class="kw">ON</span> users(email);
<span class="kw">DROP INDEX</span> idx_email <span class="kw">ON</span> users;

<span class="co">-- Database management</span>
<span class="kw">CREATE DATABASE</span> myapp;
<span class="kw">USE</span> myapp;
<span class="kw">SHOW DATABASES</span>;</code></pre>
  </div>
</section>0:{"P":null,"b":"o8J6rcqUampktaT-yASiF","c":["","sql",""],"q":"","i":false,"f":[[["",{"children":["sql",{"children":["__PAGE__",{}]}]},"$undefined","$undefined",true],[["$","$1","c",{"children":[[["$","link","0",{"rel":"stylesheet","href":"/_next/static/chunks/ece3d7796dc8b52d.css","precedence":"next","crossOrigin":"$undefined","nonce":"$undefined"}],["$","script","script-0",{"src":"/_next/static/chunks/22862419c937b92e.js","async":true,"nonce":"$undefined"}]],["$","html",null,{"lang":"en","children":["$","body",null,{"children":[["$","$L2",null,{}],["$","$L3",null,{"parallelRouterKey":"children","error":"$undefined","errorStyles":"$undefined","errorScripts":"$undefined","template":["$","$L4",null,{}],"templateStyles":"$undefined","templateScripts":"$undefined","notFound":[[["$","title",null,{"children":"404: This page could not be found."}],["$","div",null,{"style":{"fontFamily":"system-ui,\"Segoe UI\",Roboto,Helvetica,Arial,sans-serif,\"Apple Color Emoji\",\"Segoe UI Emoji\"","height":"100vh","textAlign":"center","display":"flex","flexDirection":"column","alignItems":"center","justifyContent":"center"},"children":["$","div",null,{"children":[["$","style",null,{"dangerouslySetInnerHTML":{"__html":"body{color:#000;background:#fff;margin:0}.next-error-h1{border-right:1px solid rgba(0,0,0,.3)}@media (prefers-color-scheme:dark){body{color:#fff;background:#000}.next-error-h1{border-right:1px solid rgba(255,255,255,.3)}}"}}],["$","h1",null,{"className":"next-error-h1","style":{"display":"inline-block","margin":"0 20px 0 0","padding":"0 23px 0 0","fontSize":24,"fontWeight":500,"verticalAlign":"top","lineHeight":"49px"},"children":404}],["$","div",null,{"style":{"display":"inline-block"},"children":["$","h2",null,{"style":{"fontSize":14,"fontWeight":400,"lineHeight":"49px","margin":0},"children":"This page could not be found."}]}]]}]}]],[]],"forbidden":"$undefined","unauthorized":"$undefined"}],["$","footer",null,{"className":"footer","children":["$","div",null,{"className":"container","children":[["$","div",null,{"className":"footer-inner","children":[["$","div",null,{"className":"footer-brand","children":[["$","span",null,{"className":"logo","children":["Oxi",["$","span",null,{"children":"DB"}]]}],["$","p",null,{"children":"A fast, versatile document database."}]]}],["$","div",null,{"className":"footer-links","children":[["$","div",null,{"children":[["$","h4",null,{"children":"Resources"}],["$","a",null,{"href":"https://crates.io/crates/oxidb","children":"crates.io"}]]}],["$","div",null,{"children":[["$","h4",null,{"children":"Docs"}],["$","$L5",null,{"href":"/quickstart","children":"Quick Start"}],["$","$L5",null,{"href":"/queries","children":"Query API"}],["$","$L5",null,{"href":"/server","children":"Server"}],["$","$L5",null,{"href":"/clients","children":"Client Libraries"}]]}]]}]]}],["$","div",null,{"className":"footer-bottom","children":["$","p",null,{"children":"OxiDB v0.18.0 -- Built with Rust"}]}]]}]}]]}]}]]}],{"children":[["$","$1","c",{"children":[null,["$","$L3",null,{"parallelRouterKey":"children","error":"$undefined","errorStyles":"$undefined","errorScripts":"$undefined","template":["$","$L4",null,{}],"templateStyles":"$undefined","templateScripts":"$undefined","notFound":"$undefined","forbidden":"$undefined","unauthorized":"$undefined"}]]}],{"children":[["$","$1","c",{"children":[["$","div",null,{"dangerouslySetInnerHTML":{"__html":"$6"}}],null,"$L7"]}],{},null,false,false]},null,false,false]},null,false,false],"$L8",false]],"m":"$undefined","G":["$9",[]],"S":true}
a:I[97367,["/_next/static/chunks/ff1a16fafef87110.js","/_next/static/chunks/d2be314c3ece3fbe.js"],"OutletBoundary"]
b:"$Sreact.suspense"
d:I[97367,["/_next/static/chunks/ff1a16fafef87110.js","/_next/static/chunks/d2be314c3ece3fbe.js"],"ViewportBoundary"]
f:I[97367,["/_next/static/chunks/ff1a16fafef87110.js","/_next/static/chunks/d2be314c3ece3fbe.js"],"MetadataBoundary"]
7:["$","$La",null,{"children":["$","$b",null,{"name":"Next.MetadataOutlet","children":"$@c"}]}]
8:["$","$1","h",{"children":[null,["$","$Ld",null,{"children":"$Le"}],["$","div",null,{"hidden":true,"children":["$","$Lf",null,{"children":["$","$b",null,{"name":"Next.Metadata","children":"$L10"}]}]}],null]}]
e:[["$","meta","0",{"charSet":"utf-8"}],["$","meta","1",{"name":"viewport","content":"width=device-width, initial-scale=1"}]]
c:null
10:[["$","title","0",{"children":"SQL Support | OxiDB"}],["$","meta","1",{"name":"description","content":"Standard SQL alongside JSON queries. Collections are tables."}],["$","meta","2",{"name":"keywords","content":"database,document database,nosql,embedded database,rust,json,sql,full-text search,vector search,transactions"}],["$","meta","3",{"property":"og:title","content":"OxiDB - Fast Versatile Document Database"}],["$","meta","4",{"property":"og:description","content":"A fast, versatile document database."}],["$","meta","5",{"property":"og:url","content":"https://oxidb.baltavista.com/"}],["$","meta","6",{"property":"og:site_name","content":"OxiDB"}],["$","meta","7",{"property":"og:type","content":"website"}],["$","meta","8",{"name":"twitter:card","content":"summary"}],["$","meta","9",{"name":"twitter:title","content":"OxiDB - Fast Versatile Document Database"}],["$","meta","10",{"name":"twitter:description","content":"A fast, versatile document database."}]]
