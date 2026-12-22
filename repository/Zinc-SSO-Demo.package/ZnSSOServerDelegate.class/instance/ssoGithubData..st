responses
ssoGithubData: request

	| githubSession userEmails html entity |
	
	githubSession := self githubSessionFor: request.
	userEmails := githubSession getUserEmails.

	html := self htmlPageTitled: 'Zinc SSO Github UserEmail' do: [ :stream | 
		stream << '<h3>Github UserEmail</h3>'.
		userEmails do: [ :eachEmail | self printDictionary: eachEmail asHtmlOn: stream ].
		stream << '<a href="sso-reset">Reset</a>'  ].

	entity := ZnEntity html: html. 
	^ ZnResponse ok: entity