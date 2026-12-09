Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796803369;
	b=JAnc8DAs6Ixc3/HdLOTp3GpG+K7eWWgjqVsYPkdwUYo6z0rDeyAUgNPegv8KFpH7mwNb
	 Y5vMT0nCPPX0DQZ5PYbTgqtVP9KCbptMzWmKNRZC/WYCR90+87iC9AbVB07esv/CTT0BI
	 z2zoccfnPrPsdPpGLYnsM1u7AmzdiAt2ex+q3BSnwinrS+ovHgzJN4nEBlqZjsm+iEgzb
	 t7rCH3inf8xgYTAWWWhYfnfjUQjhgPWGmFe+2MprnvJaJWQ0iEo5hN+6BDMwNHG/rSV48
	 owUOapH1sGyoju+JCpV7USam27WywE9KS1fIyK8Wn2VDtsvpzMcswTW8xryrJY0yACw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796803369;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=RwpoAN20e23WaPLRXY8OLb3NBoPU5nVKmD2Jr1zUfhk=;
	b=3V2wC2pWF/NhjjERtu55InlTzYxTHvii9CNkANTolAL2ErXfc4twcElOXxZUWbbqgpfN
	 yx47Lx3cA8CJ6ogPvRE7xZL+GCZeTNAoqa0yx7JgyyVIRqYcW8kTzdQicuyp+T8kMO+p+
	 t8b1zByyX0nSs/0WXvOwn3XcxpUCQgnaVcffUEA2sZ+OPk40QmQhg5T5yFMoFOuUAO190
	 YifOK9yHtIJ5+orxiKJ7D51wbx+P8B4LyzvGBKRRviTWQoSricDWwp5ZBIObR6/Wt+IkT
	 JI8raMLqndicrI7fG4TivTFg72OT6Fw08uXQeOX4Ln12KVbsREKMghqgXQBpdGYHs1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i2Hftdsv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0B7F606A334;
	Wed,  9 Dec 2026 08:02:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i2Hftdsv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AFE321F0092B;
	Wed,  9 Dec 2026 08:02:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796803368;
	bh=RwpoAN20e23WaPLRXY8OLb3NBoPU5nVKmD2Jr1zUfhk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=i2Hftdsv93nqEfwTlm7EoFityfM8CQnGxcJ7O1Pa59VhBQ8bfSqmsBHpY+SpKe14S
	 uhhs0kuPfaJtCq7JfGU+uIxkGholUPOJt96XDCrLNwY80JQDkbfQuoiHhPsxyQUtRD
	 dzCbB/x6AAUL0jBAAaLId2mDMt/uSygS1zmiBoNF3x/uOzMoyPDySNRXxlmp27k71E
	 GZRio8V+wv4ovG2zvagXWg44OODN9H/EYjjmsiDR+e8p9ykH5wh8o/dq+5gssRdFRm
	 fF8lbpUmIcybkSRkExVpdF73IT4RKGh5MXxbGqB4rUZRtu1eaONUdwgjFyc+3LoJWH
	 2/j1Cv8JQNmkw==
Date: Wed, 9 Dec 2026 09:02:45 +0100
From: Krzysztof Kozlowski <krzk@kernel.org>
To: Arun Iyengar <aiyengar1990@gmail.com>
Cc: Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
	Benjamin Gaignard <benjamin.gaignard@collabora.com>, Philipp Zabel <p.zabel@pengutronix.de>, 
	Mauro Carvalho Chehab <mchehab@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Heiko Stuebner <heiko@sntech.de>, Nicolas Frattaroli <frattaroli.nicolas@gmail.com>, 
	Andrzej Pietrasiewicz <andrzej.p@collabora.com>, Ezequiel Garcia <ezequiel@vanguardiasur.com.ar>, 
	Hans Verkuil <hverkuil@kernel.org>, Boris Brezillon <boris.brezillon@collabora.com>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
	Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>, 
	Ulf Hansson <ulfh@kernel.org>, linux-media@vger.kernel.org, iommu@lists.linux.dev, 
	linux-rockchip@lists.infradead.org, devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Sergei Khomenkov <shomenkow@gmail.com>, Tharit Tangkijwanichakul <tharitt97@gmail.com>, 
	Sascha Hauer <s.hauer@pengutronix.de>
Subject: Re: [PATCH v4 16/18] dt-bindings: media: rockchip-vpu: Add
 reset-names
Message-ID: <20261209-bulky-woodpecker-of-blizzard-e3bd66@quoll>
References: <20261206-hantro-robust-v4-0-b99d33a5ec6d@gmail.com>
 <20261206-hantro-robust-v4-16-b99d33a5ec6d@gmail.com>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261206-hantro-robust-v4-16-b99d33a5ec6d@gmail.com>

On Sun, Dec 06, 2026 at 05:57:51AM +0000, Arun Iyengar wrote:
> The AV1 decoder driver resets only the AXI and APB lines of the core,

Does it? Then how can it pick the resets onw, without this patchset?

Best regards,
Krzysztof

