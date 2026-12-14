Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261502;
	b=vY+kvzI1bkkvhcC6ICFF8XViJ1iB5H5JUy0T04D/dECD6xcs8TKTHv6ydK2HkkkiPuwn
	 0+HSpzUyB9UugvIFlH16rhdTupb0b03TvlubkhOTyV5Rw5rHT7xx0xhs7lO7pVm031pZr
	 7yeM8iV605Ua5n0R3WtN5ucJ1PD+g7s0a5uvcx8xl0LDFPCb6d8nvzUk7H/szrUbS/pyY
	 XE79S1YV5I73Emy+VIrxdSy4u9eVRcMwmd+jkbiCjnuznSLsRdfsdyI0jB8JKr1IdnNvn
	 y9S6fGKbYyLClmfQzvJccW7zGLh0s2n3+yfePpvvk/sInevSBHKcQXk7qip4sxE/48A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261502;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=s14Bfn3KCQBNvgZW33IdksZxGDDV2XZeKMCsaO6OuUI=;
	b=PqHKKvMdErnq6cr4AD77Hu65HyygkC6mzkaayeYXKnKgvzT12OLCaJQTtvQulPnjTViN
	 mIkaiVLKRA0GQPhPCf6ZLH1CuYRlXjVykuMmt3Nck/yosSgGkHIYSu9IQoX/wiK0jWSIT
	 ++WiifQyzVi/pz4BTEzhGB/IGsPgyHbGr12iRadGuAiNHgQafHdf7UBrP2Uq2PT8nlgYA
	 FRhNsiJigD+1kB1IydGJLWRFYpHTBQLDOmYLoaha/2lXINCKOgMXdFZXzP8yoPV53Xb+I
	 juf1nAvH83dRYyHkljo+qR1ST58i2evir4/VHTzGDDoHxb9OeLiEXYr2+QFZFM30oIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W9xqyPAW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B36D606A33C;
	Mon, 14 Dec 2026 15:18:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W9xqyPAW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 90DE51F00936;
	Mon, 14 Dec 2026 15:18:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797261502;
	bh=s14Bfn3KCQBNvgZW33IdksZxGDDV2XZeKMCsaO6OuUI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=W9xqyPAWM0/5BptIgjXhambo8ruPlyry6CSmGcKAoMZiJwSZK0SfnSWG119Dogq8F
	 zQxnAkVnERqyKLdX4zkFvMFTa+LxRVb4V/Ta7utmOs0lPgKFhVLVEcTJahPmRoZtbW
	 7tFYFlMlYAaSLAbRYKaeVsA+O2yhxJEN5NVeSx6+grfaEqS3mcmOvQkva+gsQ1nPFG
	 vS+OVvm/HcQZ/IK6l/o3J3c8GrifAjclbvWhaukhn9WDUaFmdFjm4HPA6QvKNbr1X9
	 CCKT6+o/WbJRZOyk9Wj8DTvN8vN5lXu6jDp6AmlXKBr7uP4/fOdtQMhJfVB8y3x0h7
	 xs05qEbax36jQ==
From: Will Deacon <will@kernel.org>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
	Robin Murphy <robin.murphy@arm.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Nizat Mikayilli <nacht@dxdmail.cc>
Cc: catalin.marinas@arm.com,
	mark.rutland@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	iommu@lists.linux.dev,
	linux-arm-msm@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] iommu/arm-smmu-qcom: Add SM8550 MDSS compatible
Date: Mon, 14 Dec 2026 15:17:02 +0000
Message-ID: <179725196713.347098.4299749729548807089.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261107-b4-smmu-sm8550-v1-1-777d0a41170b@dxdmail.cc>
References: <20261107-b4-smmu-sm8550-v1-1-777d0a41170b@dxdmail.cc>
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

On Sat, 07 Nov 2026 21:00:50 +0100, Nizat Mikayilli wrote:
> Add the SM8550 MDSS compatible to the clients list, as it also needs an
> identity domain at boot. Otherwise the scanout of the bootloader's
> splash screen causes unhandled context faults and the screen goes
> black.
> 
> 

Applied to iommu (arm/smmu/updates), thanks!

[1/1] iommu/arm-smmu-qcom: Add SM8550 MDSS compatible
      https://git.kernel.org/iommu/c/aa7466a0f119

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev
