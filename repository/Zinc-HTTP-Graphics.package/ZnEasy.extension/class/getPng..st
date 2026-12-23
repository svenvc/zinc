*Zinc-HTTP-Graphics
getPng: urlObject
	"self getPng: 'http://pharo.org/files/pharo.png'."

	^ self
		getImageOfType: ZnMimeType imagePng
		fromUrl: urlObject