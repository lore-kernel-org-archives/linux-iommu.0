Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261490;
	b=sMpQONxaozYtaIATePkd7upGnD/rR/a/23EBdA+xvsJ7FknMRzqmvbtB/279MmU/hvMo
	 jW8yB3ZMHLYxGiPC901hvipWTaZGELP6g0VNBkRJ8sUElVcTZMfmcN6TdCfiATUipJK5/
	 THsBOIvFyBSudauOvF/IImy46JbzZ1lG+00hKtey6hdl95kWWkHjaH5cwtLOerNGM8Z3B
	 TRm3iUHmJaCmtxQXog3xwkX04IeAy8IVkabnCoxdBan3mAA7VSFO/f7hKTRCxgWx5cgp/
	 Vd5mHIxg7uUKp+ZMssF1EfHvyTE5YHSrNkj4MfBvU6V4HwVwPhmLVTbDsWyt36kl/7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261490;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Mz3GZTSaNfhJWLHkzc+wwpALKY4gJqnuNx74ImT9iQc=;
	b=Xuxh5BfxCOMaeb9phbJuL2z4/FmbEcCxTfpAqB5Zu0jaSo/WqWj9aPP9sDpaMGyu/FvT
	 b27WzSjk90+pUMFrYE7L8jS0nNBkreICp/hB6e8wYtqMuxuJKmOy4nL0vZen7hubdwCra
	 Qdgo10egf0hmXoMRUk44Cu79h9gLgx/eNJn3PRLjc/inEnvG22UQgY/JO1TtWaj2O2HiD
	 ifh9X6z1FXnCqLTPnpzPeOo5i3e2SKTav5DrDvuoBdmhkElHBNBykcu5CtbWd6ftIiggS
	 kbc0SAq5kF74wvoWFMGdtLSruhG3C19O5PC2QA/k/RDuW9qrBttOMWO3/071wzGQ7WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gtpHtejQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CDC6606A32F;
	Mon, 14 Dec 2026 15:18:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gtpHtejQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E02EA1F01563;
	Mon, 14 Dec 2026 15:18:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797261490;
	bh=Mz3GZTSaNfhJWLHkzc+wwpALKY4gJqnuNx74ImT9iQc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=gtpHtejQSmc0tLOaY6jkAHiAKFU0hANxIMC91s6zvCtmwP30S485yxo23fSgyrBo7
	 B67I9Jd03828JGsajny5UQ7nBA/Os9+5wj1/hRR1BOL8y7IU9+rDoxiaSpPKCkHjJF
	 tbUmEtyJFLsNdbeG6boF4AEvtwjMexmXzi6M6sgweo8SxhPxUQdrHgTbvzwe3hej0H
	 VhywsGt372aTIFASB0D/3AwI4QT1JXsIzWTZhW3LYZNh/TWvpLMv20cQTDOgUXvPbO
	 KYAsypFzYvp24l9QP1MOscKt5/nLlIyaFekbGiWIOpUpdVWG6Ve+Pyww49Wyt7R559
	 J+1v72LpYnCQw==
From: Will Deacon <will@kernel.org>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
	Robin Murphy <robin.murphy@arm.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Demeter Barna <me@fromdisposition.org>
Cc: catalin.marinas@arm.com,
	mark.rutland@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	iommu@lists.linux.dev,
	linux-arm-msm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: Re: [PATCH v2] iommu/arm-smmu-qcom: Add SM8350 MDSS compatible
Date: Mon, 14 Dec 2026 15:17:00 +0000
Message-ID: <179725225990.350945.13494980907103989657.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261127-arm-smmu-qcom-sm8350-mdss-v2-1-dad015f87aa2@fromdisposition.org>
References: <20261127-arm-smmu-qcom-sm8350-mdss-v2-1-dad015f87aa2@fromdisposition.org>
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

On Fri, 27 Nov 2026 15:09:10 +0000, Demeter Barna wrote:
> SM8150, SM8250 and SM8450 MDSS are in the list of identity clients;
> SM8350 looks to have been missed.
> 
> Without it, the framebuffer left by the bootloader takes unhandled
> context faults (SID 0xc20) as soon as arm-smmu probes, and the panel
> shows no picture.
> 
> [...]

Applied to iommu (arm/smmu/updates), thanks!

[1/1] iommu/arm-smmu-qcom: Add SM8350 MDSS compatible
      https://git.kernel.org/iommu/c/4c31120885eb

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev
