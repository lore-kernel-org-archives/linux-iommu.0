Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796929246;
	b=L5GgINAWwDae6NdeqIJooMGLcY/XeEk8Nxu1wxuCNiqiZkuqCUOECoCOrLnjlsWLasKA
	 JoFz0z8y0/+tBP9miyCrWr9L0AlTjn3peZb6DzzErDeNsPOtDU2vUNFsKL4rroa7Dv7rq
	 +FzppdQj+Le+jaKESOE+unMkccydiACkhX0vcSylMqRhTVnkObrTc7ewFfpwRdYHRzVn2
	 Rw722m4lISiqzuR0ZU+6KwOG0YvBM/BX5NHApVCuYFCBsIH54tIz28tg8LE9iVkIjX/G8
	 z2pZMb3YxzT5zCWy4jeEPsbXm7Btmg459sXRbGmNWZXiQo/3jfBZ7A+7X4f5Z8L8aww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796929246;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=QjqT6RLqWh9U3Qxioc4sULwTuEv4LCsuXLA2ixRrD+E=;
	b=2gkuNHZ/74LgTq+lHiJcrifg8UUe0EG8Fcgv9X4ufwI3qTMOLoQHaeblBtp0EQrMFU0U
	 z1RzKo1GhMKGh79Kl1Xjt0GtHb553GWWZdxaPREuvZORxYWevyX/sMLQEPQwmXpE/0Yu2
	 t94Wqo6Cem0CaAW4KK1tDKegOHIPtq9wQiUk8kLkdyc1QscG72VDIQLIvNUne8oT8xRGN
	 qaZPc14OYJefNZOrOluFgNceGbLt1OfRo9canQMA1KX5W8VKhOIWXJ/A3BS7YQsNMSmm9
	 7tiw0nZZ83/S8AyDN7OixeJX2ZaSPsq0x9p3Xb4KLGdYVDlVOQBcv++J1uGYJWtp0iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OhpYshfQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52713606A31A;
	Thu, 10 Dec 2026 19:00:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OhpYshfQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6539D1F00936;
	Thu, 10 Dec 2026 19:00:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796929246;
	bh=QjqT6RLqWh9U3Qxioc4sULwTuEv4LCsuXLA2ixRrD+E=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OhpYshfQ1qDp/aoAXVfI2nlvQXYb0wHOS6R7OIYdLwpYsuPS7KMADvV6YrQ0DpJX2
	 Xi7JB0YTGwwrgv2SP3tska0Q3QCe+61V/h4U+ahrqV1OPHfzuw6UMv+laN/AgznRAS
	 qsx/rGQZ7wh+3yWhzb7cMN+kKml35C2ibzmZNdaM0T7vipqWEzHLc+QQl5W6tcykc5
	 yJG2S8aVkbJetG0xa4E/ULcE3wG5Ml5sKUT4quFxI278/rqb1G8L7IwRlQPG8RrB30
	 CA34yIuY3Ez5VkjxPufCC6NQImUfBsGS1sEKI8NopAZAAd1rbk4xY5bKj2OrKCVYnY
	 JD2Z3u23Hco/g==
Date: Thu, 10 Dec 2026 19:00:41 +0000
From: Conor Dooley <conor@kernel.org>
To: rva333@protonmail.com
Cc: Yong Wu <yong.wu@mediatek.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>,
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Matthias Brugger <matthias.bgg@gmail.com>,
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
	iommu@lists.linux.dev, linux-mediatek@lists.infradead.org,
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH 1/2] dt-bindings: iommu: mediatek,iommu: add mt6797
Message-ID: <20261210-sliver-isolated-71a3da04c718@spud>
References: <20261210-6797-iommu-v1-0-773147f5c53d@protonmail.com>
 <20261210-6797-iommu-v1-1-773147f5c53d@protonmail.com>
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
	protocol="application/pgp-signature"; boundary="9r35rmQS/I5OfP1E"
Content-Disposition: inline
In-Reply-To: <20261210-6797-iommu-v1-1-773147f5c53d@protonmail.com>

--9r35rmQS/I5OfP1E
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Acked-by: Conor Dooley <conor.dooley@microchip.com>
pw-bot: not-applicable

--9r35rmQS/I5OfP1E
Content-Type: application/pgp-signature; name=signature.asc

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQRh246EGq/8RLhDjO14tDGHoIJi0gUCaxr22QAKCRB4tDGHoIJi
0jSCAP42H3CEhvK/EgCAshUemLkSczjnONKFGQG8rggHJjNwKwEA1eSCsAyjR343
AWtqKFXWQqHNjKeZW7a1gmC+Z4QWfwE=
=goO+
-----END PGP SIGNATURE-----

--9r35rmQS/I5OfP1E--
