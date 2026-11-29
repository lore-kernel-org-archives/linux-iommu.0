Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.11.138.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795972587;
	b=B3PbVQrvqvt2OKYFz+vK0QQOJsIuSiWUYhTx1VUyDprIBqpNy5FMA4kMXcSQeSWjexkH
	 LaGibr1y/8amaHBA13QL94Zq6w1pThbSNhXJO+FWXTOH8gvmDkxckL6QYtR83i3uzYqzq
	 Ajy59CKu661pgpkcjd6nSgnnJ1YdXdsgYxFjuoL0E1lNz2OedHqccbsWpmgThhnHF63bM
	 i9BRO9L2kREY30X+mtXYg20xmNtAoFpE5Sk52koYOVnUMcgAJtNkDvYmiHsRlJsAFta4E
	 ZPOsXJw1X1p6pnkx3KPqAValNK7HVqr2quBAAzpawWBPyPO2qsS54vDBarKDEknV6+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795972587;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type;
	bh=w7aSa+yPe5615EIW9ncTA0/P2rZdwQNXA8EB7MQdthA=;
	b=5FMLbBc7qIytZVzk4rBHH0UYMjd4X/kwtdBkujm/e+P86EwzdN9kLvsgDDmRT1ukmoit
	 jQQ9mR3/PiM8VCGTYAcxSkoQkduQ+h30kFXvPjDMOBYRbFU120GVe9CgRuOGTOhjTBNe3
	 s6YOORC7gct0R8ahABbutNqWIph6jT5PokdzWzsAZkzsyHc6PyMMaK3O3KCQipMqQweE+
	 ZsmrlBnY4QIOBV0erQD0/E18ZFDQmNf/HQjsKNE7b01qwF5HiKeiYRgf6brmDfEFwm5EB
	 xm282VoFPnbvUBFmJKuW5hLIm1FQ1RWALh1SllFp+txuqydtaMg8lBlVHeS8Da+1upQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sntech.de;
	spf=pass smtp.mailfrom=sntech.de;
	dkim=pass header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=m+8Fir0+;
	arc=none smtp.remote-ip=185.11.138.130
Received: from gloria.sntech.de (gloria.sntech.de [185.11.138.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBAA1606A31C;
	Sun, 29 Nov 2026 17:16:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBAA1606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sntech.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sntech.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=m+8Fir0+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=w7aSa+yPe5615EIW9ncTA0/P2rZdwQNXA8EB7MQdthA=; b=m+8Fir0+0VdppC8Zn6IZ1bEAFh
	VNCnunm1Wwxbz7XNXClWu7ZVL3XgRg6ISZSNW4HVdt6ThF71buLnDvRH0ZTEq/7FHY5ztN3Rj5Hon
	uOk4mTh4z/QioVwEuYv7B41mRFb298qyLrI1K5zap165Xx1nydahyyn4L3J4Loeb05zFGv+OnO7yq
	Nx1gIGRMwVa8s3Kmm58BoMi3HOzdT6MutUPqCrczDV6qdtcxThq7OdkD3I+klCKszFGQ4goakG3dq
	snWXd5xe5Yepxv0UnrNGdVZ6tLP75nHiJ5ubU29brpDj0iZYds4ubb9ZCil2hiBqsTJS/cGpa1bWI
	5nRTLthQ==;
From: Heiko Stuebner <heiko@sntech.de>
To: Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
 "Joerg Roedel (AMD)" <joro@8bytes.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 Niklas Cassel <cassel@kernel.org>, aiyengar1990@gmail.com
Cc: Pranjal Shrivastava <praan@google.com>,
 linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org,
 linux-rockchip@lists.infradead.org,
 Sebastian Reichel <sebastian.reichel@collabora.com>,
 Shawn Lin <shawn.lin@rock-chips.com>, Simon Xue <xxm@rock-chips.com>,
 Finley Xiao <finley.xiao@rock-chips.com>,
 Arun Iyengar <aiyengar1990@gmail.com>
Subject:
 Re: [PATCH v4 1/3] dt-bindings: iommu: arm,smmu-v3: Allow a clock and a reset
Date: Sun, 29 Nov 2026 18:16:20 +0100
Message-ID: <hlVct_BEQxOM1Y_DkHlkMA@sntech.de>
In-Reply-To: <20261126-smmu-v3-pcie-pd-v4-1-c340c2dbd1d2@gmail.com>
References:
 <20261126-smmu-v3-pcie-pd-v4-0-c340c2dbd1d2@gmail.com>
 <20261126-smmu-v3-pcie-pd-v4-1-c340c2dbd1d2@gmail.com>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"

Am Donnerstag, 26. November 2026, 10:54:13 Mitteleurop=C3=A4ische Normalzei=
t schrieb Arun Iyengar via B4 Relay:
> From: Arun Iyengar <aiyengar1990@gmail.com>
>=20
> The RK3588 PCIe MMU-600 has a clock (ACLK_MMU_PCIE) and a reset
> (SRST_A_MMU_PCIE) in the CRU. When no PCIe controller holds the clock,
> it is gated as unused and the SMMU stops responding. Allow one clock and
> one reset.
>=20
> Acked-by: Rob Herring (Arm) <robh@kernel.org>
> Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>

Reviewed-by: Heiko Stuebner <heiko@sntech.de>


