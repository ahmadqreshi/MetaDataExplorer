//
//  AuthManager.swift
//  Assignment
//
//  Created by Ahmad Qureshi on 22/09/25.
//

import Foundation
import WebKit

class AuthManager  {

    func createAuthenticatedURLRequest(for url: URL) -> URLRequest {
        var request = URLRequest(url: url)
        
        request.httpMethod = "GET"
        
        // Add headers (from curl -H)
        request.setValue("*/*", forHTTPHeaderField: "accept")
        request.setValue("en-GB,en-US;q=0.9,en;q=0.8", forHTTPHeaderField: "accept-language")
        request.setValue("u=1, i", forHTTPHeaderField: "priority")
        request.setValue("https://www.netflix.com/watch/80031918?trackId=14170287...", forHTTPHeaderField: "referer")
        request.setValue("Mozilla/5.0 (Macintosh; Intel Mac OS X 10_15_7) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/140.0.0.0 Safari/537.36", forHTTPHeaderField: "user-agent")
        
        // Netflix-specific headers
        request.setValue("Chrome", forHTTPHeaderField: "x-netflix.browsername")
        request.setValue("140", forHTTPHeaderField: "x-netflix.browserversion")
        request.setValue("ui/xhrUnclassified", forHTTPHeaderField: "x-netflix.client.request.name")
        request.setValue("akira", forHTTPHeaderField: "x-netflix.clienttype")
        request.setValue("NFCDCH-MC-ME0W4Q1J1UGQXNNT8E2Q0W75U4J2K7", forHTTPHeaderField: "x-netflix.esn")
        request.setValue("NFCDCH-MC-", forHTTPHeaderField: "x-netflix.esnprefix")
        request.setValue("prod", forHTTPHeaderField: "x-netflix.nq.stack")
        request.setValue("Mac OS X", forHTTPHeaderField: "x-netflix.osfullname")
        request.setValue("Mac OS X", forHTTPHeaderField: "x-netflix.osname")
        request.setValue("10.15.7", forHTTPHeaderField: "x-netflix.osversion")
        request.setValue("1", forHTTPHeaderField: "x-netflix.request.attempt")
        request.setValue("{\"appstate\":\"foreground\"}", forHTTPHeaderField: "x-netflix.request.client.context")
        request.setValue("JUTUC7SPNZEJHJAGLABSF2BGAQ", forHTTPHeaderField: "x-netflix.request.client.user.guid")
        request.setValue("e6276211c58046978f164f21ec64e81c", forHTTPHeaderField: "x-netflix.request.id")
        request.setValue("vf2e60933", forHTTPHeaderField: "x-netflix.uiversion")
        
        
        // Add cookies (from -b)
        let cookies = "flwssn=25d6dcab-9df7-4825-b61b-bfad77902117; gsid=f0924591-00c4-4aab-95fa-5b3202de83c4; netflix-sans-normal-3-loaded=true; netflix-sans-bold-3-loaded=true; nfvdid=BQFmAAEBEFO0gPmIUYfedr02XcT1owBgZY3X29opGjo_1umSSYYKvu2B7F_QMiiZZGOcHh9ozh1k23KJATtHUSTA6nQMj0i9QuExxLSnOsRjXAvbTlcRcDd1Ls-wHHQNbMDI2mQJKBkKSH5YxSZVvmx3LibOvVIN; SecureNetflixId=v%3D3%26mac%3DAQEAEQABABR_TZ7qWDkQzahn9Kshwvj-klFkgLlpe2M.%26dt%3D1758490797917; NetflixId=v%3D3%26ct%3DBgjHlOvcAxKAA3O_uyGPd8Z71Nl8yCViIvLnMhM_7ZA4tXjPfDkQuLXqmr6StXloLsc1VPBnhrQ8Tkc3KNyFvWerYLdnvPnk-dnbXQ9Mj1_2j3gLJrZmDo3anC-A512OJSIsWxGdbG-94XzShdGiXUAuIQPAUS5xXmPMB1aSjXau3sAHNpJBFPuHrnDxzMg_HTHbLgMCBpBo9mr-o1CM7y1GuDoKjlZrqjpJpftpxhs7rfOADcnLRkMPrapCu7oCIXb-WQukc9OlC02zd9o2032ihkdvHc64ldxCHSPn6ito2XGQfEKTuR3N_wrsKAyzvbmL4JuL6sDGgOff0eGXZom-kiBPa37yu-pChYg8KFA_6JGmtGbG4HS9CedicezlDFTDSdLueXJRZdrCkOYO2NKKi6mO7ol5eNboU3hIwqz1lf62LO8IEuzs_CjAqjvt6BGFSvRaGQoLDDdRarxEhRk33J6vxZ2Bas5pBehAlsDJnblVnov1J8TtA8VYci7Zigw76ZVH1MfCzxgGIg4KDERof3-ZMnUMqjo4nQ..%26pg%3DJUTUC7SPNZEJHJAGLABSF2BGAQ%26ch%3DAQEAEAABABSwxVnzRORadkLPqcgvxMzdTGK5M42U4PA.; profilesNewSession=0; OptanonConsent=isGpcEnabled=0&datestamp=Mon+Sep+22+2025+03%3A10%3A33+GMT%2B0530+(India+Standard+Time)&version=202508.1.0&browserGpcFlag=0&isIABGlobal=false&hosts=&consentId=021dbf84-355c-4195-b9e5-be8656bb649e&interactionCount=1&isAnonUser=1&landingPath=NotLandingPage&groups=C0001%3A1%2CC0002%3A1%2CC0003%3A1%2CC0004%3A1&AwaitingReconsent=false"
        request.setValue(cookies, forHTTPHeaderField: "Cookie")
        
        return request
    }
    
    
}
