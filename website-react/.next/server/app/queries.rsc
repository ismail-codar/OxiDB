1:"$Sreact.fragment"
2:I[42724,["/_next/static/chunks/22862419c937b92e.js"],"default"]
3:I[39756,["/_next/static/chunks/ff1a16fafef87110.js","/_next/static/chunks/d2be314c3ece3fbe.js"],"default"]
4:I[37457,["/_next/static/chunks/ff1a16fafef87110.js","/_next/static/chunks/d2be314c3ece3fbe.js"],"default"]
5:I[22016,["/_next/static/chunks/22862419c937b92e.js"],""]
9:I[68027,["/_next/static/chunks/ff1a16fafef87110.js","/_next/static/chunks/d2be314c3ece3fbe.js"],"default"]
:HL["/_next/static/chunks/ece3d7796dc8b52d.css","style"]
6:Td5b,<section id="queries" class="section">
  <div class="container">
    <h2><svg class="section-icon" width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><circle cx="11" cy="11" r="8"/><line x1="21" y1="21" x2="16.65" y2="16.65"/></svg> Query Operators</h2>
    <p class="section-desc">MongoDB-compatible query language with JSON syntax. Dot notation for nested fields.</p>

    <h3>Comparison</h3>
    <div class="table-wrap">
      <table>
        <thead><tr><th>Operator</th><th>Description</th><th>Example</th></tr></thead>
        <tbody>
          <tr><td><code>$eq</code></td><td>Equals</td><td><code>{"age": {"$eq": 30}}</code> or just <code>{"age": 30}</code></td></tr>
          <tr><td><code>$ne</code></td><td>Not equal</td><td><code>{"status": {"$ne": "inactive"}}</code></td></tr>
          <tr><td><code>$gt</code></td><td>Greater than</td><td><code>{"age": {"$gt": 25}}</code></td></tr>
          <tr><td><code>$gte</code></td><td>Greater than or equal</td><td><code>{"age": {"$gte": 25}}</code></td></tr>
          <tr><td><code>$lt</code></td><td>Less than</td><td><code>{"salary": {"$lt": 100000}}</code></td></tr>
          <tr><td><code>$lte</code></td><td>Less than or equal</td><td><code>{"salary": {"$lte": 100000}}</code></td></tr>
          <tr><td><code>$in</code></td><td>Match any in array</td><td><code>{"country": {"$in": ["US", "UK", "JP"]}}</code></td></tr>
          <tr><td><code>$exists</code></td><td>Field exists</td><td><code>{"email": {"$exists": true}}</code></td></tr>
          <tr><td><code>$regex</code></td><td>Regular expression</td><td><code>{"name": {"$regex": "^A", "$options": "i"}}</code></td></tr>
        </tbody>
      </table>
    </div>

    <h3>Logical</h3>
    <div class="table-wrap">
      <table>
        <thead><tr><th>Operator</th><th>Description</th><th>Example</th></tr></thead>
        <tbody>
          <tr><td><code>$and</code></td><td>All conditions match</td><td><code>{"$and": [{"age": {"$gte": 25}}, {"status": "active"}]}</code></td></tr>
          <tr><td><code>$or</code></td><td>Any condition matches</td><td><code>{"$or": [{"city": "Tokyo"}, {"city": "Paris"}]}</code></td></tr>
        </tbody>
      </table>
    </div>

    <h3>Find Options</h3>
    <pre><code class="lang-json">{
  <span class="str">"sort"</span>: {<span class="str">"age"</span>: <span class="num">-1</span>, <span class="str">"name"</span>: <span class="num">1</span>},
  <span class="str">"skip"</span>: <span class="num">20</span>,
  <span class="str">"limit"</span>: <span class="num">10</span>
}</code></pre>
    <p>Sort values: <code>1</code> ascending, <code>-1</code> descending. When an index covers the sort field, sort is O(limit) instead of O(n log n).</p>

    <h3>Nested Fields</h3>
    <pre><code class="lang-json"><span class="co">// Dot notation for nested access</span>
{<span class="str">"address.city"</span>: <span class="str">"Tokyo"</span>}
{<span class="str">"address.zip"</span>: {<span class="str">"$regex"</span>: <span class="str">"^0"</span>}}</code></pre>

    <h3>Type Ordering</h3>
    <p>Cross-type comparisons follow a consistent ordering:</p>
    <p><code>Null &lt; Bool &lt; Number &lt; DateTime &lt; String</code></p>
    <p>Date strings (ISO 8601, RFC 3339, YYYY-MM-DD) are auto-detected and stored as epoch milliseconds.</p>
  </div>
</section>0:{"P":null,"b":"o8J6rcqUampktaT-yASiF","c":["","queries",""],"q":"","i":false,"f":[[["",{"children":["queries",{"children":["__PAGE__",{}]}]},"$undefined","$undefined",true],[["$","$1","c",{"children":[[["$","link","0",{"rel":"stylesheet","href":"/_next/static/chunks/ece3d7796dc8b52d.css","precedence":"next","crossOrigin":"$undefined","nonce":"$undefined"}],["$","script","script-0",{"src":"/_next/static/chunks/22862419c937b92e.js","async":true,"nonce":"$undefined"}]],["$","html",null,{"lang":"en","children":["$","body",null,{"children":[["$","$L2",null,{}],["$","$L3",null,{"parallelRouterKey":"children","error":"$undefined","errorStyles":"$undefined","errorScripts":"$undefined","template":["$","$L4",null,{}],"templateStyles":"$undefined","templateScripts":"$undefined","notFound":[[["$","title",null,{"children":"404: This page could not be found."}],["$","div",null,{"style":{"fontFamily":"system-ui,\"Segoe UI\",Roboto,Helvetica,Arial,sans-serif,\"Apple Color Emoji\",\"Segoe UI Emoji\"","height":"100vh","textAlign":"center","display":"flex","flexDirection":"column","alignItems":"center","justifyContent":"center"},"children":["$","div",null,{"children":[["$","style",null,{"dangerouslySetInnerHTML":{"__html":"body{color:#000;background:#fff;margin:0}.next-error-h1{border-right:1px solid rgba(0,0,0,.3)}@media (prefers-color-scheme:dark){body{color:#fff;background:#000}.next-error-h1{border-right:1px solid rgba(255,255,255,.3)}}"}}],["$","h1",null,{"className":"next-error-h1","style":{"display":"inline-block","margin":"0 20px 0 0","padding":"0 23px 0 0","fontSize":24,"fontWeight":500,"verticalAlign":"top","lineHeight":"49px"},"children":404}],["$","div",null,{"style":{"display":"inline-block"},"children":["$","h2",null,{"style":{"fontSize":14,"fontWeight":400,"lineHeight":"49px","margin":0},"children":"This page could not be found."}]}]]}]}]],[]],"forbidden":"$undefined","unauthorized":"$undefined"}],["$","footer",null,{"className":"footer","children":["$","div",null,{"className":"container","children":[["$","div",null,{"className":"footer-inner","children":[["$","div",null,{"className":"footer-brand","children":[["$","span",null,{"className":"logo","children":["Oxi",["$","span",null,{"children":"DB"}]]}],["$","p",null,{"children":"A fast, versatile document database."}]]}],["$","div",null,{"className":"footer-links","children":[["$","div",null,{"children":[["$","h4",null,{"children":"Resources"}],["$","a",null,{"href":"https://crates.io/crates/oxidb","children":"crates.io"}]]}],["$","div",null,{"children":[["$","h4",null,{"children":"Docs"}],["$","$L5",null,{"href":"/quickstart","children":"Quick Start"}],["$","$L5",null,{"href":"/queries","children":"Query API"}],["$","$L5",null,{"href":"/server","children":"Server"}],["$","$L5",null,{"href":"/clients","children":"Client Libraries"}]]}]]}]]}],["$","div",null,{"className":"footer-bottom","children":["$","p",null,{"children":"OxiDB v0.18.0 -- Built with Rust"}]}]]}]}]]}]}]]}],{"children":[["$","$1","c",{"children":[null,["$","$L3",null,{"parallelRouterKey":"children","error":"$undefined","errorStyles":"$undefined","errorScripts":"$undefined","template":["$","$L4",null,{}],"templateStyles":"$undefined","templateScripts":"$undefined","notFound":"$undefined","forbidden":"$undefined","unauthorized":"$undefined"}]]}],{"children":[["$","$1","c",{"children":[["$","div",null,{"dangerouslySetInnerHTML":{"__html":"$6"}}],null,"$L7"]}],{},null,false,false]},null,false,false]},null,false,false],"$L8",false]],"m":"$undefined","G":["$9",[]],"S":true}
a:I[97367,["/_next/static/chunks/ff1a16fafef87110.js","/_next/static/chunks/d2be314c3ece3fbe.js"],"OutletBoundary"]
b:"$Sreact.suspense"
d:I[97367,["/_next/static/chunks/ff1a16fafef87110.js","/_next/static/chunks/d2be314c3ece3fbe.js"],"ViewportBoundary"]
f:I[97367,["/_next/static/chunks/ff1a16fafef87110.js","/_next/static/chunks/d2be314c3ece3fbe.js"],"MetadataBoundary"]
7:["$","$La",null,{"children":["$","$b",null,{"name":"Next.MetadataOutlet","children":"$@c"}]}]
8:["$","$1","h",{"children":[null,["$","$Ld",null,{"children":"$Le"}],["$","div",null,{"hidden":true,"children":["$","$Lf",null,{"children":["$","$b",null,{"name":"Next.Metadata","children":"$L10"}]}]}],null]}]
e:[["$","meta","0",{"charSet":"utf-8"}],["$","meta","1",{"name":"viewport","content":"width=device-width, initial-scale=1"}]]
c:null
10:[["$","title","0",{"children":"Query Operators | OxiDB"}],["$","meta","1",{"name":"description","content":"MongoDB-compatible query language with JSON syntax. Dot notation for nested fields."}],["$","meta","2",{"name":"keywords","content":"database,document database,nosql,embedded database,rust,json,sql,full-text search,vector search,transactions"}],["$","meta","3",{"property":"og:title","content":"OxiDB - Fast Versatile Document Database"}],["$","meta","4",{"property":"og:description","content":"A fast, versatile document database."}],["$","meta","5",{"property":"og:url","content":"https://oxidb.baltavista.com/"}],["$","meta","6",{"property":"og:site_name","content":"OxiDB"}],["$","meta","7",{"property":"og:type","content":"website"}],["$","meta","8",{"name":"twitter:card","content":"summary"}],["$","meta","9",{"name":"twitter:title","content":"OxiDB - Fast Versatile Document Database"}],["$","meta","10",{"name":"twitter:description","content":"A fast, versatile document database."}]]
