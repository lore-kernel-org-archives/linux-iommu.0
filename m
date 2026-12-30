Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=104.207.68.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798618176;
	b=Y2ZfmI1Bj76IxOID9iKVO0HQSAyoyRAsQbQIuPTJkA8jrTIPYw1haxsRn6MRSyhH5sNI
	 HzT5hX/D+andtBEPE8RRemczRcJtcJyVfwU2L8/gkAwt4g9jzTjL/qfMvw7JLYt500u9s
	 RyamVAElqQm20vpCjTikTLcBC7CGYAut2qGg7L0w8hjAqjMv/Ppe5PAqGUUkpFd141r0S
	 C8grwe99QLd2ynfh1mugGA6jCgDBHM7r0u175Tj0O5oJCS1eDEyzNkPVmEjtfAiwe0Wz0
	 YjZaYeTJzmkBKJku+AClBQWaCS/ZX8AjQtfDm1piNA7ZbedlpPU/R9RS8D+lE/3XT3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798618176;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:X-Envelope-From;
	bh=KY3pVBZH+RhnKbLSipX99WyXGWVEcghaleDRPavEyNg=;
	b=smNOphkdg3nc+rX2iCya91qlhdLeJtnPVeh6kXiIAGq65Bs/dogUu3XV2+iQi5kQENPW
	 tJ7IIPiV6Ew5Buf7Xgau7/JLP4d2ib75+BIXTN7pNTr+yXBej6pkhyUqn4tU4ITQHn4Q3
	 15FeSWaWJ2E8CY4RXHIiY3r7cZGcJjwxoLgadQT2KTUXjWFhgKZGx8noQUjU6YXONmili
	 WZ+qJ/N/PYqtJPEQ0U/8mGxaRUtaKsRywvczK73q45P53dXZM0W1L7DkDB5pvRoONnf8L
	 EWO+s9VVbe5RqCiQKwYClqkA8rxLL6aLkw0x1WB4+DxUtBx90rCtGpmzkJAesa9Ibdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=eltavine.com;
	spf=pass smtp.mailfrom=eltavine.com;
	arc=none smtp.remote-ip=104.207.68.11
Received: from out-93wp-a11.jellyfish.systems (out-93wp-a11.jellyfish.systems [104.207.68.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD9B7606A31F
	for <iommu@lists.linux.dev>; Wed, 30 Dec 2026 08:09:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD9B7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=eltavine.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=eltavine.com
Received: from localhost.localdomain (unknown [185.220.236.198])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA512)
	(No client certificate requested)
	by mail.spacemail.com (Postfix) with ESMTPSA id 4jzjQn0L23z2x9B;
	Wed, 30 Dec 2026 08:09:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=eltavine.com;
	s=spacemail; t=1798618167;
	bh=KY3pVBZH+RhnKbLSipX99WyXGWVEcghaleDRPavEyNg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=X2R573UY3Gf3ixWk2sxW49VPSAKj0isl8sBZC/lYNdslGhUnbDhW5PkRlx/CgEiHV
	 4WB+ct/4beDm09zMbX9vpovlchTwBHpSYy3KTnw2MQnkrxn/hkWjv3CNBjowEmdw78
	 ZK9WrC5dXKdxXuOryQCfYd1PkmgcfPVG4NZF+zw0sZQHxVmpTvGrfCDZQo+03R7Zrq
	 1TCRQOZ9r8H8DvWAJYYiUsbD6sjQamfq28Fedcr99Y9sP6zcQ7SYbIrsRDYsR1KU44
	 rGfqYRf+6uLo0BlX2osP1QScRcy9EoH0Q5bPkJvdt0dC3KpCKCw1niv6IGPH4eL/t5
	 pZSp+qyhCllcQ==
From: eltavine <me@eltavine.com>
To: Jason Gunthorpe <jgg@ziepe.ca>,
	Kevin Tian <kevin.tian@intel.com>,
	Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>
Cc: Robin Murphy <robin.murphy@arm.com>,
	Yi Liu <yi.l.liu@intel.com>,
	Nicolin Chen <nicolinc@nvidia.com>,
	iommu@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] iommufd: Validate per-area alignment in iopt_insert_area()
Date: Wed, 30 Dec 2026 16:08:27 +0800
Message-ID: <179861789050.49394.12561425512647990223@eltavine.com>
In-Reply-To: <20261213150656.13514-1-me@eltavine.com>
References: <20261213150656.13514-1-me@eltavine.com>
Content-Type: text/plain; charset="us-ascii"
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
X-Envelope-From: me@eltavine.com

Hi Jason and Kevin,

When you have a chance, could you review this alignment fix? I'd
appreciate your thoughts on checking each area individually when a
copy spans several areas.

Thanks,
eltavine
