Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.177.127.194
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798618205;
	b=X5VdrqcqFD46nF45r9PmkfvIi4l/G8Osgz5yQz80xU9+xbyDm2Ub6dokpIXbB2U0mxxc
	 kfn3sE8Ir+lF/RSUE8KvV6BiIr9SDp0GmwzXU4YTq0jUlTB9faMT/UNS55mscHqxrMS/V
	 aeDVJBT0lgaLhYE0UI6KEUSNo4irsZoGhWFFxBUXTotn5/6uijCzUxEINgmFBE0zvp/WG
	 ZpdBPgCkkjD+7PDiZePPj8X8V88CGTQdH1eMC6bIBvYzGxoyy0IHG3Sk/6sKNhTNVsG5d
	 ZQAr916RvPHimzaJcn3kCRYNqLwHaVvyaIHr7o3b7a22GQ1mxUoBvkmEezP/mmsS6Jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798618205;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:Content-Type:MIME-Version:
	 Content-Transfer-Encoding:X-Envelope-From;
	bh=8PyxsHwC8zBvSuPDHi6CrXiglRHxSrCGwznxGs6kyEY=;
	b=xBwI+ftmIZVBRLu+3/+GlLBcGmuMgyN48c9Jlhw2adz17t+jDm/LlikElHsabzSNLkp8
	 yVV2wBbSA33BzHxOZdZy7t46j0fwOAFoIE6XzzCKHp94RWUY6oXZcEfCmeVfeZgkSO3YJ
	 MX1MSzyCIbfRtXZNfRpqBUsft01r+PxPZyvQOBEze2pY3/eJXWA0nb6x+2R95leu0cICh
	 EbM++Si5Z+YjjJ2kgZMWvvd/vX79jZdRfoFgHXroZu89pcHdPPDOgaytRJ0/I+SV/D9jh
	 M/V1ccG7VkMhmJyxtCCzwIBMWebxLNZHBngSbQjRKnRDo1ma9faQd98uIVTv7v0NuRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=eltavine.com;
	spf=pass smtp.mailfrom=eltavine.com;
	arc=none smtp.remote-ip=198.177.127.194
Received: from out-utut-a194.jellyfish.systems (out-utut-a194.jellyfish.systems [198.177.127.194])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE643606A31F
	for <iommu@lists.linux.dev>; Wed, 30 Dec 2026 08:10:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE643606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=eltavine.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=eltavine.com
Received: from localhost.localdomain (unknown [185.220.236.198])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA512)
	(No client certificate requested)
	by mail.spacemail.com (Postfix) with ESMTPSA id 4jzjR93s3Yz8sWP;
	Wed, 30 Dec 2026 08:09:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=eltavine.com;
	s=spacemail; t=1798618188;
	bh=8PyxsHwC8zBvSuPDHi6CrXiglRHxSrCGwznxGs6kyEY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=j9I0YMjVAaPufW3Cldx8kMVKJUoKuP6kEl/YEuK4qvqfbMrvzYxiSM3HlGrgiBmD+
	 hVSKAjVULmjwnkR8m2LpazSZOABtkZV5Y6gvibBDR135pM0xjCBMQ5qVg/MnGiJH4u
	 xOQlfa4QbPUBBXr3X8rcnzBrQylajSXGEYFCz606CcclUF876Jgooo5Am+1zD4CUvD
	 8axw38WECtUFxaBqUFeC45d2l/OFWJ8VZON0seGt4qb18irhfxkpQ1cSQxtFC4SV6p
	 CHqmiwpz9FkoV/FuCpTmTBTXJ04yWxcIfAAVXMbkk2GWoGVKeDaXrKp1P/BHMZYzNX
	 4XrsoibQfik2Q==
From: eltavine <me@eltavine.com>
To: Jason Gunthorpe <jgg@ziepe.ca>,
	Kevin Tian <kevin.tian@intel.com>,
	Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>
Cc: Robin Murphy <robin.murphy@arm.com>,
	Nicolin Chen <nicolinc@nvidia.com>,
	Lu Baolu <baolu.lu@linux.intel.com>,
	iommu@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: Re: [PATCH] iommufd: Drop viommu refcount after unlocking in veventq destroy
Date: Wed, 30 Dec 2026 16:09:28 +0800
Message-ID: <179861789055.49394.17397341154910956691@eltavine.com>
In-Reply-To: <20261213150706.13536-1-me@eltavine.com>
References: <20261213150706.13536-1-me@eltavine.com>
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

Could you take a look at this vEVENTQ teardown change when you have
a moment? I'd appreciate your feedback on keeping the vIOMMU
reference until after the lock is released.

Thanks,
eltavine
