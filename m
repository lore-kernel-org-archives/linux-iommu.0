Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796207705;
	b=njL2E85iriIJzeWBvndIQy2QbHmilzukn7ywtJ9VNrFe7EcZiQx18w44lTHOqsKzvIXr
	 NaDddSH/2etMBv08B1ninOc8HyvIHSBWodI9umvXIb/7B09pybIKkdFQ6AHIszOjI77Ph
	 SXyvgTu3gYE5FEVhepLNA4V0S+PcL9oyeZ8kfJwN1mKOWgE72+So8nQQBe8597bo3tqq8
	 1rINXvDGffUZubXsTiJb8raJif8q3LI0cY7MTE+IV57xDTVey92Blf7vvoE9B17rIjcRj
	 g5B/kKh5LTHHjHCPa2OXECswoi+6r8nlQwU7x3+gjijz2WF73GN1CNmbPs7KWcuhL/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796207705;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Cookie;
	bh=FFmZKSDBL86oaXWLHwsfJr9ZnadT4EItXl+oEvpPVcU=;
	b=Tt4uL4bujvZyCJfULvXdIM7aiCCFYnLULAR+irHD7TMl5cFLrhh7nr3HLBloZPpZD4Qn
	 iLkIlAoYLGFBhOIyTmbhkrIKF8w8dDFEmO+6AkIfeQxxcY/1jKrc6xs5gaXtuhACR2Rc+
	 ehxeVJM1heFuTRmmIyMb08xy07rTWrpq1lLFSK5xF7a/VtBt3K6Hl2RIif/GjQTpXZHOY
	 qjRWGE0MqXo8aeyIkViKv5KywPT41s8w0El5IbSNu/ezhiKC60nIalRZbrMwKEmUQtAlH
	 j86CQtXY7SuhjF4YBQyRQ9f+Dck6YQp5klY3TqsY/NA++ScvDcI6dHBLI2q+AaBoyxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RMs3+O4U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DBCD606A688;
	Wed,  2 Dec 2026 10:35:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RMs3+O4U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B55DB1F00899;
	Wed,  2 Dec 2026 10:35:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796207704;
	bh=FFmZKSDBL86oaXWLHwsfJr9ZnadT4EItXl+oEvpPVcU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=RMs3+O4UcVYRj4cLis1pSkqU9PXZyr6lqrq/5PIhqfA7spwSxOSshk9dWE5ih4Jmm
	 TOwBqO6khjwW8I+0Gsjv3KGktct/mrO51A5D52XMTOw9rFKtEub+foMJQvzGqZnAon
	 7IDYPNSoxnkkLxftheh+Msq5j2F93/HKIGCnen/CZbHr83SfpOLEt9lgyqxxUg76Jz
	 0U7c+2xbFg/dkfSg/kj1i16ghmbNjOzsH/fWbTKnLMFUlxEEi9KUNPdYZRpvkIFZvO
	 9ipIIh4Mx/bQvFumelI9AAVyZoSKqSOIs38+tOyJ/gUCQuKQTzXeGYNO/SAicpBC/J
	 9B5Gz+K/YHxYA==
Date: Wed, 2 Dec 2026 10:34:58 +0000
From: Mark Brown <broonie@kernel.org>
To: Mohit Sharma <mohit.sharma@oss.qualcomm.com>
Cc: Srinivas Kandagatla <srini@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
	Liam Girdwood <lgirdwood@gmail.com>, Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Rob Clark <robin.clark@oss.qualcomm.com>,
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
	Joerg Roedel <joro@8bytes.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>, linux-sound@vger.kernel.org,
	linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
	iommu@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 0/4] Fix Shikra q6apm DAI under KVM/EL2
Message-ID: <6b7f9e87-2929-4976-b77f-de9fb482409f@sirena.org.uk>
References: <20261202075512.3112173-1-mohit.sharma@oss.qualcomm.com>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="Izu86IOAzaM5A+N/"
Content-Disposition: inline
In-Reply-To: <20261202075512.3112173-1-mohit.sharma@oss.qualcomm.com>
X-Cookie: Everything you know is wrong!


--Izu86IOAzaM5A+N/
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Wed, Dec 02, 2026 at 01:25:08PM +0530, Mohit Sharma wrote:
> Shikra's q6apm DAI is hosted on the modem DSP. In the hypervisor
> configuration its shared memory is assigned directly, but when Linux runs
> at EL2 it owns the apps SMMU and the audio stream must be described and
> mapped there. Using the normal translating domain causes context faults
> because the firmware consumes SID-tagged physical addresses.

You already sent a v2, if there are changes you need to send a v3.

--Izu86IOAzaM5A+N/
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEreZoqmdXGLWf4p/qJNaLcl1Uh9AFAmsP9FEACgkQJNaLcl1U
h9Da2wf/eBkXDhH3X4k1nIhLD+d0DhYdw24GxAclwSduZT1XEqARCncZNQ6Enhh9
icsnOnOGrKu3AaBifUKj8hDHky+7WieCK4V59RWUGMX5lSDYZbM+kpbj5Jr+uacv
VvAjy266SkKzEfVf8S7Om/YmmEUAC1J72dxtwJo+sWtzfMD+XjRT6u4RClw8VLso
Mwmp9G2ipa0Mm6Wl4wrcT8g8j5P6wt50rWvv2YAJZb2G4cyOxY56d49ug3Om+D6t
UdVIb6o2xwo0sjS8Son4qqMQQuimq8FKU9MktrJxEgXDa3v3JgE7+u4YxAVVWj8y
obQpN8JQ8jx4m38luOvhsgagZzZ4ag==
=eFl8
-----END PGP SIGNATURE-----

--Izu86IOAzaM5A+N/--
