Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261477;
	b=hlXN0EKFLe+kDsej1/XYBz0S64yOslaJVkldBZLrbvNgDXySfWumWwGF0GyaKBESKiv9
	 9aKQdXTdpDcYyhftMlCGwHVsDGCjoYswnX0gXFiVSecmrAO7hMBG0RZ7nJN71wptX6jep
	 pU+2ES/kRr4d2jZoUiHhcPIQQ9zogQsaUNteKRyeruAtaNSasFS77avdZtVD1u+T++/wX
	 Tfh9aII4Wnj+3JVdO88g4xuiG80p4vxRWiMWhgsZH44PMw1u9rzTyiouUxt15+0PyGWMF
	 R6HaryWanHAyiZOA5uYAAnHeLYJJnKEDWuqJ4MbtO4uoRQWOJMeGH2HAWM/PzfOwcdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261477;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=mJvCfF5UaKEyk32lcv69VTY+4A9cCMi+43QNkx75Tjc=;
	b=nPEX1GM9yGpR17diGY9vLSsjr0pJRG5Ts9c7dtYXT0V1+BPhcMokBjFuc25DBY1U3yYm
	 GkuH64YuIkYiFR5P0Kh7lYo1b6CsFU5rfl+SFsbOM1kILiWiCsj+4aH1d25PDbTqStLc6
	 l0aT/RQ3ckggmL6q7ZXNvbwM/EOdJug28B3nYL/7zXjLmjIoa2YLhtnrHIi1ovLgT2fmU
	 E5Xl9Wx4QqqKzh4aQ9MTck1B1KR0O+nsu0XhwROU2P3ili3L0SXbrPP3HJ8vexLSs3C+T
	 VmQhivvcnEgh93jHQY2hhKHd56kg1+DXucFqdX8MxLoCJ4XWbVpcMFucrVmNqmu96+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jKygDNo1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87C48606A688;
	Mon, 14 Dec 2026 15:17:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jKygDNo1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9BC8B1F01563;
	Mon, 14 Dec 2026 15:17:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797261477;
	bh=mJvCfF5UaKEyk32lcv69VTY+4A9cCMi+43QNkx75Tjc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jKygDNo1lMffxveoattVQpOORKlwqsdIy2WZU0G3pLNK4YXUk7cvuHbgmdptmEu4p
	 7psZ63gI+b0jG6c8z1d03YGdnYPjjcW28LOJ5aHVEXUH4xkchOK4zuisJ95nk7Fcoh
	 3f/NCSLlpKM+gunmzKnL1ticth8XaGQUX8WWcFyPB+UTJNgmKPkQ2yaWR06pBgVsrB
	 JnuEVy3ZnOKQLhKUVLPCGaCQya6vppsV+ALx7RHYiOjzfNhkOgizvB4pjpk8AcjFyz
	 aL3gkqBvZvACgq9n+FpQMqXlztvtn6a1e0yQKS4BGq+V4c2QziYkE2LPN5syQMtnW0
	 gaHP/j5Qu0drA==
From: Will Deacon <will@kernel.org>
To: thierry.reding@kernel.org,
	joro@8bytes.org,
	robin.clark@oss.qualcomm.com,
	konrad.dybcio@oss.qualcomm.com,
	dmitry.baryshkov@oss.qualcomm.com,
	Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
Cc: catalin.marinas@arm.com,
	mark.rutland@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	vdumpa@nvidia.com,
	robin.murphy@arm.com,
	m.szyprowski@samsung.com,
	sibi.sankar@oss.qualcomm.com,
	linux-tegra@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	iommu@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH] iommu/arm-smmu: Zero the extended implementation structure
Date: Mon, 14 Dec 2026 15:16:57 +0000
Message-ID: <179725309456.411353.15349110314611652514.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261209111824.3059787-1-gopikrishna.garmidi@oss.qualcomm.com>
References: <20261209111824.3059787-1-gopikrishna.garmidi@oss.qualcomm.com>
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

On Wed, 09 Dec 2026 03:18:24 -0800, Gopikrishna Garmidi wrote:
> arm_smmu_impl_init() implementations grow the arm_smmu_device that the
> core driver allocated with devm_kzalloc() into a larger private
> structure with devm_krealloc(dev, smmu, sizeof(*priv), GFP_KERNEL).
> krealloc() semantics only preserve the old contents, the added bytes
> are not cleared unless __GFP_ZERO is passed.
> 
> For the Qualcomm implementation this leaves bypass_quirk, bypass_cbndx
> and stall_enabled uninitialised. bypass_quirk is only ever set, never
> cleared, so stale slab contents can enable the S2CR bypass quirk on a
> SoC that doesn't need it and rewrite every bypass/fault S2CR entry.
> Garbage in stall_enabled can set CFCFG on arbitrary context banks.
> Whether it triggers depends on the slab contents and size class slack,
> and init_on_alloc=1 hides it.
> 
> [...]

Applied to iommu (arm/smmu/updates), thanks!

[1/1] iommu/arm-smmu: Zero the extended implementation structure
      https://git.kernel.org/iommu/c/47c509ac9b81

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev
