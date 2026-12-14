Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261469;
	b=KY/SXxBkAyE3PlupRUlbgqh+0Bo2vG5YaoRA6BEB2I8XNq3ZC1WmKxUs8RemsFdGvoxm
	 z/ErnrBT6MQbzQ+yzBSM3fV48b3fgdncystOLartv3/ID1diVBC20l+8B8SnRAplPPJRB
	 DVOJPa9O0K5PjNqeJE1cKQgjWe/FHu/H5zX/eiPrOlLKlMaSYOIAFdRapWyyslV8MA8jF
	 MCf2Djf/XjbMar8Z0WwRZh4/BA4ZosVuDMRPwuhHndXsll4QucLNg4uO5xr3mBBguH4+n
	 iuWPBlYH/ZWlrzVwG3iFHfmTP4hEec/5FCLud9OG9EZoDHhoqOhX9mCT0+nwKkhvCKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261469;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ZiXM/PPeXuPfoHGr1VF5+L7yWVgXVdFw9+VyhC6g70g=;
	b=O/8LS6d+4/jlA82aLoTf2AJSrd9RYPkntpBSUb0Cm48XwQ66YLOmXzpuLjpuLAiSCVUC
	 lH+7Gz6yjCy5u27XlYbINgdpUvPt3oXBQ5SMZLggYZSj27J3j81BeRqEuRcDnzHMRaL8N
	 zNXSdgY1QRdcIQ6+yKWEl2Oi51dsC4vnuVHoYhdMXya3jG/dlvvcgIYyy3tcf6dMfvTXc
	 faUnX+PzAzjWATq6lmj43WaLKi4bra+XykDFRXaA/piIDHqTIn5wPtDs/AChDRiVmXOwZ
	 5B3z+8PC0C1C+wDJXERdckSWSEy/W6BXQ5l+gQqndCYgMtr8tAp9+B/sLM4TDMKYHmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kz4Uku58;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE655606A68E;
	Mon, 14 Dec 2026 15:17:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Kz4Uku58
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 85B831F00936;
	Mon, 14 Dec 2026 15:17:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797261469;
	bh=ZiXM/PPeXuPfoHGr1VF5+L7yWVgXVdFw9+VyhC6g70g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Kz4Uku58UIjDOlcdiC5vW6V3pdZuto3Wua3jViCZUaCGNuM6ux4ElPTDonANAlX6d
	 Uhyz2WJctYLtiHPB4n/B3IiMbQQVe2N+SBRdURXEQTE4cjkr8DXqrbX/R/xC38uJCy
	 oLggt9AyndlZ8dxft0Ya7Uw/Y4XbCnVt4GTXuwH4fWByWYG9q8cTtGvfmhaGx78bo4
	 m1NA7ElE1K/WsIRw2xNI6gk2si+SF7DWips0n+UE5T2oQw7hwQoO1NGM2/Ziet5dWs
	 dhFIFRMAN2cjGpxKf3sc6hpM/MsbSJ9M+ECos3dft73eZbVgcwqJrrXzhqrqBo+KKA
	 ZlvDw/svCAu+A==
From: Will Deacon <will@kernel.org>
To: Thierry Reding <thierry.reding@kernel.org>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Elkin Cruz <elkin@google.com>
Cc: catalin.marinas@arm.com,
	mark.rutland@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	Krishna Reddy <vdumpa@nvidia.com>,
	Robin Murphy <robin.murphy@arm.com>,
	linux-tegra@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	iommu@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	llvm@lists.linux.dev,
	irogers@google.com,
	stable@vger.kernel.org
Subject: Re: [PATCH] iommu/arm-smmu: Fix use-after-free in nvidia_smmu_impl_init()
Date: Mon, 14 Dec 2026 15:16:55 +0000
Message-ID: <179725297705.409056.6526943561746484205.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261125222433.1442338-1-elkin@google.com>
References: <20261125222433.1442338-1-elkin@google.com>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

On Wed, 25 Nov 2026 22:24:33 +0000, Elkin Cruz wrote:
> In nvidia_smmu_impl_init(), smmu is reallocated with devm_krealloc() to
> embed it within struct nvidia_smmu. When devm_krealloc() moves the
> allocation, the old smmu pointer is freed, leaving nvidia_smmu->bases[0]
> dereferencing the invalid pointer.
> 
> Read base from nvidia_smmu->smmu.base instead of the stale smmu pointer.
> 
> [...]

Applied to iommu (arm/smmu/updates), thanks!

[1/1] iommu/arm-smmu: Fix use-after-free in nvidia_smmu_impl_init()
      https://git.kernel.org/iommu/c/ec3b07fdc601

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev
