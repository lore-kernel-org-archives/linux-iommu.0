Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.11.138.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795972589;
	b=SrIHay2LElNn3yJ8NHZepplf2SBn35FDmtDIExzwQJB7ATkhGIFJ76+e0PjqUMa9oaT0
	 B+OomoAjKmObNGrO/DSYPiVkmIIdKBx04dQUn/cEXriSyGeQmVumTMhpSftAvfzG3JbJx
	 eBXCp9/kxXqld/pq5Nm26G5ZKMk1VvzPz62YZxtkKvq2VS5NcdRP2BiLum3md8uk4HXoa
	 ThP1zgKLN1VMjxp1A0oaOXXKHT8Jjog3yXlA8awm4jzxDWHGgPsPGaBIQLDgz/LSKsOys
	 zfMT58JF8nJOLRmrNS4x9BIqRZvJO97tsq4JV3FOsZivXcB7Xv5W0T3nxboH0ea0ITQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795972589;
	h=DMARC-Filter:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 Content-Type;
	bh=afawuhb5iC6E3aec1Xe6RASZ1RJcYkWgtKKGdXe1p+8=;
	b=zJDv/u0D5quKuRncyuN+aapRTsTfcV8CkVd6UefiTrvVt6IUC2+CLn4XWzI6Uvahtt82
	 kAZLEsrq65hWnSf97q0c3N1pLkLh871AN0e+ke04PAI1SbPkPb+cUczF3YMO0eX8qpEFl
	 PHjitAXE+4fZEPiHsa0b3ubYq0hivzT4chCp/0QK49/kLwnyi8Oxl4NIOlLuwDbmYnUR/
	 1YFRoLcQGIrtHzAHT2U2dL1VSNEgdRW4LHuZHP5KL0B7P+7Pi1yGjkQAIIdj80++YmS3C
	 u9paUnoXCp5WkCeyrgDgtmSKQAk7i9ga6VIQFToMaPA1GZ3LklMxjP21Ds6wnWNfL8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sntech.de;
	spf=pass smtp.mailfrom=sntech.de;
	dkim=pass header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=m1XuqUWe;
	arc=none smtp.remote-ip=185.11.138.130
Received: from gloria.sntech.de (gloria.sntech.de [185.11.138.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D9FC606A325;
	Sun, 29 Nov 2026 17:16:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D9FC606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=sntech.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sntech.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sntech.de header.i=@sntech.de header.a=rsa-sha256 header.s=gloria202408 header.b=m1XuqUWe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sntech.de;
	s=gloria202408; h=Content-Type:Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Reply-To;
	bh=afawuhb5iC6E3aec1Xe6RASZ1RJcYkWgtKKGdXe1p+8=; b=m1XuqUWeuNf2oVqk9AwNxdbNHn
	pPdFlYKoglI31yhIh5EtX7SFTu9XrUwqwQBoUcClImyfplxmT47ZmErebv2W/zp0qNbdDGi6dWfdA
	mOw6sMjvFwjpFjvMtEUKB1rRW71/Ba9cwWxt1MkS24lvENuDWWIVt2xttFVRatEAaNt13hWamS3HE
	W9ZwwgFThQ22f+Iu8s+/E1WQ7AGEgCPwiZAQsSg68bV7Gu04+CwCWV55VBV1yQ0xdVrD9IC8biDEa
	PSpcZ47Po73nx8HUhs7Vf3mYqXBhZQCT4wOHdC1DsiYFUW3c9UgT8QaIEeUkBjELIQ3sP8xUVl5kf
	tuIEkoAQ==;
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
Subject: Re: [PATCH v4 2/3] iommu/arm-smmu-v3: Enable an optional clock
Date: Sun, 29 Nov 2026 18:16:24 +0100
Message-ID: <pgU2399uR3Civ5ZQ_X0oqA@sntech.de>
In-Reply-To: <20261126-smmu-v3-pcie-pd-v4-2-c340c2dbd1d2@gmail.com>
References:
 <20261126-smmu-v3-pcie-pd-v4-0-c340c2dbd1d2@gmail.com>
 <20261126-smmu-v3-pcie-pd-v4-2-c340c2dbd1d2@gmail.com>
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

Am Donnerstag, 26. November 2026, 10:54:14 Mitteleurop=C3=A4ische Normalzei=
t schrieb Arun Iyengar via B4 Relay:
> From: Arun Iyengar <aiyengar1990@gmail.com>
>=20
> On the RK3588 the PCIe SMMU's clock is gated as unused when no PCIe
> controller holds it, and the CR0 write at shutdown then hangs. Enable
> the clock from the firmware node, if any, while the driver is bound.
>=20
> Signed-off-by: Arun Iyengar <aiyengar1990@gmail.com>

Reviewed-by: Heiko Stuebner <heiko@sntech.de>


