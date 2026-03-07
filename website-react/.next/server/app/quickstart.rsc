1:"$Sreact.fragment"
2:I[42724,["/_next/static/chunks/22862419c937b92e.js"],"default"]
3:I[39756,["/_next/static/chunks/ff1a16fafef87110.js","/_next/static/chunks/d2be314c3ece3fbe.js"],"default"]
4:I[37457,["/_next/static/chunks/ff1a16fafef87110.js","/_next/static/chunks/d2be314c3ece3fbe.js"],"default"]
5:I[22016,["/_next/static/chunks/22862419c937b92e.js"],""]
9:I[68027,["/_next/static/chunks/ff1a16fafef87110.js","/_next/static/chunks/d2be314c3ece3fbe.js"],"default"]
:HL["/_next/static/chunks/ece3d7796dc8b52d.css","style"]
6:T111c,<section id="quickstart" class="section">
  <div class="container">
    <h2><svg class="section-icon" width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><polygon points="13 2 3 14 12 14 11 22 21 10 12 10 13 2"/></svg> Quick Start</h2>

    <h3>Embedded (Rust)</h3>
    <pre><code class="lang-rust"><span class="kw">use</span> oxidb::OxiDb;
<span class="kw">use</span> serde_json::json;

<span class="kw">fn</span> <span class="fn">main</span>() {
    <span class="kw">let</span> db = OxiDb::open(<span class="str">"./my_data"</span>).unwrap();

    <span class="co">// Insert a document</span>
    db.insert(<span class="str">"users"</span>, json!({
        <span class="str">"name"</span>: <span class="str">"Alice"</span>,
        <span class="str">"age"</span>: <span class="num">30</span>,
        <span class="str">"department"</span>: <span class="str">"Engineering"</span>
    })).unwrap();

    <span class="co">// Query</span>
    <span class="kw">let</span> results = db.find(<span class="str">"users"</span>, json!({<span class="str">"age"</span>: {<span class="str">"$gte"</span>: <span class="num">25</span>}}), <span class="kw">None</span>).unwrap();

    <span class="co">// Update</span>
    db.update(<span class="str">"users"</span>, json!({<span class="str">"name"</span>: <span class="str">"Alice"</span>}), json!({
        <span class="str">"$set"</span>: {<span class="str">"age"</span>: <span class="num">31</span>}
    })).unwrap();
}</code></pre>

    <h3>Server Mode</h3>
    <pre><code class="lang-bash"><span class="co"># Start the server</span>
OXIDB_ADDR=127.0.0.1:4444 OXIDB_DATA=./data oxidb-server

<span class="co"># Environment variables:</span>
<span class="co">#   OXIDB_ADDR       - Bind address (default: 127.0.0.1:4444)</span>
<span class="co">#   OXIDB_DATA       - Data directory (default: ./oxidb_data)</span>
<span class="co">#   OXIDB_POOL_SIZE  - Worker threads (default: 4)</span>
<span class="co">#   OXIDB_IDLE_TIMEOUT - Connection timeout in seconds (default: 30)</span></code></pre>

    <h3>Python</h3>
    <pre><code class="lang-python"><span class="kw">from</span> oxidb <span class="kw">import</span> OxiDbClient

<span class="kw">with</span> OxiDbClient(<span class="str">"127.0.0.1"</span>, <span class="num">4444</span>) <span class="kw">as</span> db:
    db.insert(<span class="str">"users"</span>, {<span class="str">"name"</span>: <span class="str">"Alice"</span>, <span class="str">"age"</span>: <span class="num">30</span>})
    docs = db.find(<span class="str">"users"</span>, {<span class="str">"age"</span>: {<span class="str">"$gte"</span>: <span class="num">25</span>}})
    db.update(<span class="str">"users"</span>, {<span class="str">"name"</span>: <span class="str">"Alice"</span>}, {<span class="str">"$inc"</span>: {<span class="str">"age"</span>: <span class="num">1</span>}})</code></pre>

    <h3>Go</h3>
    <pre><code class="lang-go">client, _ := oxidb.ConnectDefault()
<span class="kw">defer</span> client.Close()

client.UseOxiWire() <span class="co">// enable binary protocol (fastest)</span>

client.Insert(<span class="str">"users"</span>, <span class="kw">map</span>[<span class="ty">string</span>]<span class="kw">any</span>{
    <span class="str">"name"</span>: <span class="str">"Alice"</span>, <span class="str">"age"</span>: <span class="num">30</span>,
})

docs, _ := client.Find(<span class="str">"users"</span>, <span class="kw">map</span>[<span class="ty">string</span>]<span class="kw">any</span>{
    <span class="str">"age"</span>: <span class="kw">map</span>[<span class="ty">string</span>]<span class="kw">any</span>{<span class="str">"$gte"</span>: <span class="num">25</span>},
}, <span class="kw">nil</span>)</code></pre>

    <h3>.NET (EF Core)</h3>
    <pre><code class="lang-csharp"><span class="co">// Configure in Program.cs</span>
builder.Services.AddOxiDb(options => {
    options.UseTcp(<span class="str">"127.0.0.1"</span>, <span class="num">4444</span>);
    <span class="co">// or: options.UseEmbedded("./data");</span>
});

<span class="co">// Use with EF Core</span>
<span class="kw">var</span> users = <span class="kw">await</span> db.Users
    .Where(u => u.Age >= <span class="num">25</span>)
    .OrderBy(u => u.Name)
    .ToListAsync();</code></pre>
  </div>
</section>0:{"P":null,"b":"o8J6rcqUampktaT-yASiF","c":["","quickstart",""],"q":"","i":false,"f":[[["",{"children":["quickstart",{"children":["__PAGE__",{}]}]},"$undefined","$undefined",true],[["$","$1","c",{"children":[[["$","link","0",{"rel":"stylesheet","href":"/_next/static/chunks/ece3d7796dc8b52d.css","precedence":"next","crossOrigin":"$undefined","nonce":"$undefined"}],["$","script","script-0",{"src":"/_next/static/chunks/22862419c937b92e.js","async":true,"nonce":"$undefined"}]],["$","html",null,{"lang":"en","children":["$","body",null,{"children":[["$","$L2",null,{}],["$","$L3",null,{"parallelRouterKey":"children","error":"$undefined","errorStyles":"$undefined","errorScripts":"$undefined","template":["$","$L4",null,{}],"templateStyles":"$undefined","templateScripts":"$undefined","notFound":[[["$","title",null,{"children":"404: This page could not be found."}],["$","div",null,{"style":{"fontFamily":"system-ui,\"Segoe UI\",Roboto,Helvetica,Arial,sans-serif,\"Apple Color Emoji\",\"Segoe UI Emoji\"","height":"100vh","textAlign":"center","display":"flex","flexDirection":"column","alignItems":"center","justifyContent":"center"},"children":["$","div",null,{"children":[["$","style",null,{"dangerouslySetInnerHTML":{"__html":"body{color:#000;background:#fff;margin:0}.next-error-h1{border-right:1px solid rgba(0,0,0,.3)}@media (prefers-color-scheme:dark){body{color:#fff;background:#000}.next-error-h1{border-right:1px solid rgba(255,255,255,.3)}}"}}],["$","h1",null,{"className":"next-error-h1","style":{"display":"inline-block","margin":"0 20px 0 0","padding":"0 23px 0 0","fontSize":24,"fontWeight":500,"verticalAlign":"top","lineHeight":"49px"},"children":404}],["$","div",null,{"style":{"display":"inline-block"},"children":["$","h2",null,{"style":{"fontSize":14,"fontWeight":400,"lineHeight":"49px","margin":0},"children":"This page could not be found."}]}]]}]}]],[]],"forbidden":"$undefined","unauthorized":"$undefined"}],["$","footer",null,{"className":"footer","children":["$","div",null,{"className":"container","children":[["$","div",null,{"className":"footer-inner","children":[["$","div",null,{"className":"footer-brand","children":[["$","span",null,{"className":"logo","children":["Oxi",["$","span",null,{"children":"DB"}]]}],["$","p",null,{"children":"A fast, versatile document database."}]]}],["$","div",null,{"className":"footer-links","children":[["$","div",null,{"children":[["$","h4",null,{"children":"Resources"}],["$","a",null,{"href":"https://crates.io/crates/oxidb","children":"crates.io"}]]}],["$","div",null,{"children":[["$","h4",null,{"children":"Docs"}],["$","$L5",null,{"href":"/quickstart","children":"Quick Start"}],["$","$L5",null,{"href":"/queries","children":"Query API"}],["$","$L5",null,{"href":"/server","children":"Server"}],["$","$L5",null,{"href":"/clients","children":"Client Libraries"}]]}]]}]]}],["$","div",null,{"className":"footer-bottom","children":["$","p",null,{"children":"OxiDB v0.18.0 -- Built with Rust"}]}]]}]}]]}]}]]}],{"children":[["$","$1","c",{"children":[null,["$","$L3",null,{"parallelRouterKey":"children","error":"$undefined","errorStyles":"$undefined","errorScripts":"$undefined","template":["$","$L4",null,{}],"templateStyles":"$undefined","templateScripts":"$undefined","notFound":"$undefined","forbidden":"$undefined","unauthorized":"$undefined"}]]}],{"children":[["$","$1","c",{"children":[["$","div",null,{"dangerouslySetInnerHTML":{"__html":"$6"}}],null,"$L7"]}],{},null,false,false]},null,false,false]},null,false,false],"$L8",false]],"m":"$undefined","G":["$9",[]],"S":true}
a:I[97367,["/_next/static/chunks/ff1a16fafef87110.js","/_next/static/chunks/d2be314c3ece3fbe.js"],"OutletBoundary"]
b:"$Sreact.suspense"
d:I[97367,["/_next/static/chunks/ff1a16fafef87110.js","/_next/static/chunks/d2be314c3ece3fbe.js"],"ViewportBoundary"]
f:I[97367,["/_next/static/chunks/ff1a16fafef87110.js","/_next/static/chunks/d2be314c3ece3fbe.js"],"MetadataBoundary"]
7:["$","$La",null,{"children":["$","$b",null,{"name":"Next.MetadataOutlet","children":"$@c"}]}]
8:["$","$1","h",{"children":[null,["$","$Ld",null,{"children":"$Le"}],["$","div",null,{"hidden":true,"children":["$","$Lf",null,{"children":["$","$b",null,{"name":"Next.Metadata","children":"$L10"}]}]}],null]}]
e:[["$","meta","0",{"charSet":"utf-8"}],["$","meta","1",{"name":"viewport","content":"width=device-width, initial-scale=1"}]]
c:null
10:[["$","title","0",{"children":"Quick Start | OxiDB"}],["$","meta","1",{"name":"description","content":"A fast, versatile document database. JSON & SQL queries, ACID transactions, full-text & vector search, Raft replication, encryption at rest."}],["$","meta","2",{"name":"keywords","content":"database,document database,nosql,embedded database,rust,json,sql,full-text search,vector search,transactions"}],["$","meta","3",{"property":"og:title","content":"OxiDB - Fast Versatile Document Database"}],["$","meta","4",{"property":"og:description","content":"A fast, versatile document database."}],["$","meta","5",{"property":"og:url","content":"https://oxidb.baltavista.com/"}],["$","meta","6",{"property":"og:site_name","content":"OxiDB"}],["$","meta","7",{"property":"og:type","content":"website"}],["$","meta","8",{"name":"twitter:card","content":"summary"}],["$","meta","9",{"name":"twitter:title","content":"OxiDB - Fast Versatile Document Database"}],["$","meta","10",{"name":"twitter:description","content":"A fast, versatile document database."}]]
