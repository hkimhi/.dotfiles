return {
	settings = {
		pylsp = {
			plugins = {
				pycodestyle = {
					ignore = {
						"W391", -- blank line at end of file
						"E501", -- line too long
						"E302", -- two empty lines before function
						"E305", -- two empty lines after class
					},
				},
			},
		},
	},

	on_attach = function(client)
		client.server_capabilities.hoverProvider = false
		client.server_capabilities.definitionProvider = false
		client.server_capabilities.referencesProvider = false
		client.server_capabilities.renameProvider = false
		-- client.server_capabilities.completionProvider = nil
	end,
}
