testing
testProgress
	"[ :bar |
		bar title: 'Downloading Sources...'.
		[
			ZnClient new
				url: 'http://files.pharo.org/sources/PharoV30.sources';
				signalProgress: true;
				downloadTo: FileLocator temp ]
			on: HTTPProgress
			do: [ :progress |
				progress isEmpty ifFalse: [ bar current: progress percentage ].
				progress resume ] ] asJob run."

	self withServerDo: [ :server |
		self
			should: [
				self httpClient
					beOneShot;
					signalProgress: true;
					get: server localUrl / #small ]
			raise: HTTPProgress ]