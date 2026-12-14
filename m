Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261473;
	b=m5q6acfAcevWLvk1f2w9evkPaWi7JE7JYuu//b6KEzNTYQng8Mk9ZyvSnyKSWiBxjQZL
	 VTzLHz21Vq1iEIgmniSWfnEL8hq+rIjZY2Zv8lEt7ASVw/NAqQF0eV61MpOHyr4FqpSNQ
	 nY98+lLIkcfn/e4f3b3P1HA4GVFR5isVocU3b2VkuoP4iE6WNKUT4DZ9aq/5sq9LICGBV
	 OAJnAEz5VL0hq30yI4CkIrlgFrYYn4eLqDV4oZMoUbV4MILj1H9+EjHkQ53o2NoVRhCQc
	 zj2RjXci9/0axPdv1J9qxM1coEziY24UZFOOw7P7K0kFr2kQl1VPAspYZza7sRVlgQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261473;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=l794tUeEsRU1XbU2mUfIO/1qEzF5RqG5NrhsLkEaa6Y=;
	b=htnhsN8gOMGDmp77kKEdf0dAooOQDz3wSAsySlqvmmCWdrUnUIfDT1rmO/lnF15/as01
	 pQ2b93Y9jDxG4Tx5m72G0biA5ytuYZRRCfkdsBO+sglc7SADc7Ezmi3xuplw4CbgAYH55
	 /PxIkkGt1aEpLI4YW1GLE5LLkn58PLiSpX6ImpOLcYENALlNVP9V1SP6nXlmgxUJUQFQF
	 hl7LABKt+p41yCF68Apd8O3FB0IyeiGJ40c+o9qHbJyecizOooRJzcEutEp4RnY9jCX+B
	 JAU9QMVJlBeq69XXzTyqqNSjKUec809Q62erTkdJ2HN644utvREt9uUwNcIwd8M77mg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L8mT+ket;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75F1E606A32D;
	Mon, 14 Dec 2026 15:17:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=L8mT+ket
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2754D1F01564;
	Mon, 14 Dec 2026 15:17:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797261473;
	bh=l794tUeEsRU1XbU2mUfIO/1qEzF5RqG5NrhsLkEaa6Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=L8mT+kets6YotIq4tYcyIJjuAAMwBir6OJwapryt+vO+oAT/13XzsJpf/0ivyihWV
	 cOjMgrLIPRhLsIrJhPIuIitIihKeIXtwRaJEZGqze67uFTcvAZdw++Bls0zMvw/L2p
	 cARtRyd3W75Ne7LpSkmqgsSA5nIEwVK0rC7RbmaKQayy+mRXQ0iKMWMM1ifRrfjs1/
	 KHuYbpFPS2I5xTaqL2+PxLg+rwTL5aX0q101N7l+KeYHImuZilhbOOvwP2SkUyvzcj
	 60k8bJglPabcAoaVHD8GiRz1loHnLRK6w2wzwknSRkzn3UYjAiWoTVcjMFE0rdET48
	 jy14cv00AJ6CQ==
From: Will Deacon <will@kernel.org>
To: robin.clark@oss.qualcomm.com,
	konrad.dybcio@oss.qualcomm.com,
	dmitry.baryshkov@oss.qualcomm.com,
	Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
Cc: catalin.marinas@arm.com,
	mark.rutland@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	robin.murphy@arm.com,
	joro@8bytes.org,
	jroedel@suse.de,
	sibi.sankar@oss.qualcomm.com,
	iommu@lists.linux.dev,
	linux-arm-msm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org
Subject: Re: [PATCH 2/5] iommu/qcom: Invalidate the same range on every context bank
Date: Mon, 14 Dec 2026 15:16:56 +0000
Message-ID: <179725258834.354827.672428306400202039.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261130114810.770296-1-gopikrishna.garmidi@oss.qualcomm.com>
References: <20261130114810.770296-1-gopikrishna.garmidi@oss.qualcomm.com>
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

On Mon, 30 Nov 2026 03:48:10 -0800, Gopikrishna Garmidi wrote:
> qcom_iommu_tlb_inv_range_nosync() loops over the contexts of the
> domain's fwspec, but updates its iova argument inside the loop: it ORs
> the first context's ASID into it and advances it by the invalidated
> size. The next context then starts from the end of the range with the
> previous ASID masked off and re-ORed, so it invalidates
> [iova + size, iova + 2 * size) instead of [iova, iova + size).
> 
> [...]

Applied to iommu (arm/smmu/updates), thanks!

[2/5] iommu/qcom: Invalidate the same range on every context bank
      https://git.kernel.org/iommu/c/24cf32a594af

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev
