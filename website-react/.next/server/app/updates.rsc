1:"$Sreact.fragment"
2:I[42724,["/_next/static/chunks/22862419c937b92e.js"],"default"]
3:I[39756,["/_next/static/chunks/ff1a16fafef87110.js","/_next/static/chunks/d2be314c3ece3fbe.js"],"default"]
4:I[37457,["/_next/static/chunks/ff1a16fafef87110.js","/_next/static/chunks/d2be314c3ece3fbe.js"],"default"]
5:I[22016,["/_next/static/chunks/22862419c937b92e.js"],""]
9:I[68027,["/_next/static/chunks/ff1a16fafef87110.js","/_next/static/chunks/d2be314c3ece3fbe.js"],"default"]
:HL["/_next/static/chunks/ece3d7796dc8b52d.css","style"]
6:Tb24,<section id="updates" class="section">
  <div class="container">
    <h2><svg class="section-icon" width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M11 4H4a2 2 0 00-2 2v14a2 2 0 002 2h14a2 2 0 002-2v-7"/><path d="M18.5 2.5a2.121 2.121 0 013 3L12 15l-4 1 1-4 9.5-9.5z"/></svg> Update Operators</h2>

    <h3>Field Operators</h3>
    <div class="table-wrap">
      <table>
        <thead><tr><th>Operator</th><th>Description</th><th>Example</th></tr></thead>
        <tbody>
          <tr><td><code>$set</code></td><td>Set field value</td><td><code>{"$set": {"name": "Bob", "address.city": "NYC"}}</code></td></tr>
          <tr><td><code>$unset</code></td><td>Remove field</td><td><code>{"$unset": {"temp_field": ""}}</code></td></tr>
          <tr><td><code>$inc</code></td><td>Increment number</td><td><code>{"$inc": {"age": 1, "score": -5}}</code></td></tr>
          <tr><td><code>$mul</code></td><td>Multiply number</td><td><code>{"$mul": {"price": 1.1}}</code></td></tr>
          <tr><td><code>$min</code></td><td>Set to min of current and given</td><td><code>{"$min": {"low_score": 50}}</code></td></tr>
          <tr><td><code>$max</code></td><td>Set to max of current and given</td><td><code>{"$max": {"high_score": 99}}</code></td></tr>
          <tr><td><code>$rename</code></td><td>Rename field</td><td><code>{"$rename": {"old_name": "new_name"}}</code></td></tr>
          <tr><td><code>$currentDate</code></td><td>Set to current timestamp</td><td><code>{"$currentDate": {"updated_at": true}}</code></td></tr>
        </tbody>
      </table>
    </div>

    <h3>Array Operators</h3>
    <div class="table-wrap">
      <table>
        <thead><tr><th>Operator</th><th>Description</th><th>Example</th></tr></thead>
        <tbody>
          <tr><td><code>$push</code></td><td>Append to array</td><td><code>{"$push": {"tags": "new-tag"}}</code></td></tr>
          <tr><td><code>$pull</code></td><td>Remove from array</td><td><code>{"$pull": {"tags": "old-tag"}}</code></td></tr>
          <tr><td><code>$addToSet</code></td><td>Add if not present</td><td><code>{"$addToSet": {"tags": "unique-tag"}}</code></td></tr>
          <tr><td><code>$pop</code></td><td>Remove first (-1) or last (1)</td><td><code>{"$pop": {"queue": -1}}</code></td></tr>
        </tbody>
      </table>
    </div>

    <p>Multiple operators can be combined in a single update:</p>
    <pre><code class="lang-json">{<span class="str">"$set"</span>: {<span class="str">"status"</span>: <span class="str">"active"</span>}, <span class="str">"$inc"</span>: {<span class="str">"login_count"</span>: <span class="num">1</span>}, <span class="str">"$currentDate"</span>: {<span class="str">"last_login"</span>: <span class="kw">true</span>}}</code></pre>
  </div>
</section>0:{"P":null,"b":"o8J6rcqUampktaT-yASiF","c":["","updates",""],"q":"","i":false,"f":[[["",{"children":["updates",{"children":["__PAGE__",{}]}]},"$undefined","$undefined",true],[["$","$1","c",{"children":[[["$","link","0",{"rel":"stylesheet","href":"/_next/static/chunks/ece3d7796dc8b52d.css","precedence":"next","crossOrigin":"$undefined","nonce":"$undefined"}],["$","script","script-0",{"src":"/_next/static/chunks/22862419c937b92e.js","async":true,"nonce":"$undefined"}]],["$","html",null,{"lang":"en","children":["$","body",null,{"children":[["$","$L2",null,{}],["$","$L3",null,{"parallelRouterKey":"children","error":"$undefined","errorStyles":"$undefined","errorScripts":"$undefined","template":["$","$L4",null,{}],"templateStyles":"$undefined","templateScripts":"$undefined","notFound":[[["$","title",null,{"children":"404: This page could not be found."}],["$","div",null,{"style":{"fontFamily":"system-ui,\"Segoe UI\",Roboto,Helvetica,Arial,sans-serif,\"Apple Color Emoji\",\"Segoe UI Emoji\"","height":"100vh","textAlign":"center","display":"flex","flexDirection":"column","alignItems":"center","justifyContent":"center"},"children":["$","div",null,{"children":[["$","style",null,{"dangerouslySetInnerHTML":{"__html":"body{color:#000;background:#fff;margin:0}.next-error-h1{border-right:1px solid rgba(0,0,0,.3)}@media (prefers-color-scheme:dark){body{color:#fff;background:#000}.next-error-h1{border-right:1px solid rgba(255,255,255,.3)}}"}}],["$","h1",null,{"className":"next-error-h1","style":{"display":"inline-block","margin":"0 20px 0 0","padding":"0 23px 0 0","fontSize":24,"fontWeight":500,"verticalAlign":"top","lineHeight":"49px"},"children":404}],["$","div",null,{"style":{"display":"inline-block"},"children":["$","h2",null,{"style":{"fontSize":14,"fontWeight":400,"lineHeight":"49px","margin":0},"children":"This page could not be found."}]}]]}]}]],[]],"forbidden":"$undefined","unauthorized":"$undefined"}],["$","footer",null,{"className":"footer","children":["$","div",null,{"className":"container","children":[["$","div",null,{"className":"footer-inner","children":[["$","div",null,{"className":"footer-brand","children":[["$","span",null,{"className":"logo","children":["Oxi",["$","span",null,{"children":"DB"}]]}],["$","p",null,{"children":"A fast, versatile document database."}]]}],["$","div",null,{"className":"footer-links","children":[["$","div",null,{"children":[["$","h4",null,{"children":"Resources"}],["$","a",null,{"href":"https://crates.io/crates/oxidb","children":"crates.io"}]]}],["$","div",null,{"children":[["$","h4",null,{"children":"Docs"}],["$","$L5",null,{"href":"/quickstart","children":"Quick Start"}],["$","$L5",null,{"href":"/queries","children":"Query API"}],["$","$L5",null,{"href":"/server","children":"Server"}],["$","$L5",null,{"href":"/clients","children":"Client Libraries"}]]}]]}]]}],["$","div",null,{"className":"footer-bottom","children":["$","p",null,{"children":"OxiDB v0.18.0 -- Built with Rust"}]}]]}]}]]}]}]]}],{"children":[["$","$1","c",{"children":[null,["$","$L3",null,{"parallelRouterKey":"children","error":"$undefined","errorStyles":"$undefined","errorScripts":"$undefined","template":["$","$L4",null,{}],"templateStyles":"$undefined","templateScripts":"$undefined","notFound":"$undefined","forbidden":"$undefined","unauthorized":"$undefined"}]]}],{"children":[["$","$1","c",{"children":[["$","div",null,{"dangerouslySetInnerHTML":{"__html":"$6"}}],null,"$L7"]}],{},null,false,false]},null,false,false]},null,false,false],"$L8",false]],"m":"$undefined","G":["$9",[]],"S":true}
a:I[97367,["/_next/static/chunks/ff1a16fafef87110.js","/_next/static/chunks/d2be314c3ece3fbe.js"],"OutletBoundary"]
b:"$Sreact.suspense"
d:I[97367,["/_next/static/chunks/ff1a16fafef87110.js","/_next/static/chunks/d2be314c3ece3fbe.js"],"ViewportBoundary"]
f:I[97367,["/_next/static/chunks/ff1a16fafef87110.js","/_next/static/chunks/d2be314c3ece3fbe.js"],"MetadataBoundary"]
7:["$","$La",null,{"children":["$","$b",null,{"name":"Next.MetadataOutlet","children":"$@c"}]}]
8:["$","$1","h",{"children":[null,["$","$Ld",null,{"children":"$Le"}],["$","div",null,{"hidden":true,"children":["$","$Lf",null,{"children":["$","$b",null,{"name":"Next.Metadata","children":"$L10"}]}]}],null]}]
e:[["$","meta","0",{"charSet":"utf-8"}],["$","meta","1",{"name":"viewport","content":"width=device-width, initial-scale=1"}]]
c:null
10:[["$","title","0",{"children":"Update Operators | OxiDB"}],["$","meta","1",{"name":"description","content":"A fast, versatile document database. JSON & SQL queries, ACID transactions, full-text & vector search, Raft replication, encryption at rest."}],["$","meta","2",{"name":"keywords","content":"database,document database,nosql,embedded database,rust,json,sql,full-text search,vector search,transactions"}],["$","meta","3",{"property":"og:title","content":"OxiDB - Fast Versatile Document Database"}],["$","meta","4",{"property":"og:description","content":"A fast, versatile document database."}],["$","meta","5",{"property":"og:url","content":"https://oxidb.baltavista.com/"}],["$","meta","6",{"property":"og:site_name","content":"OxiDB"}],["$","meta","7",{"property":"og:type","content":"website"}],["$","meta","8",{"name":"twitter:card","content":"summary"}],["$","meta","9",{"name":"twitter:title","content":"OxiDB - Fast Versatile Document Database"}],["$","meta","10",{"name":"twitter:description","content":"A fast, versatile document database."}]]
