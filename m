Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261455;
	b=cD48+HfeMjedoN8jvEkXF5Yw+iHiBrCyJX5BLE+dIJ6y5eIuywqPjqCvKJWKR4dXmHgj
	 UF6f9sDVALrvqEw0aiYWGXP+Z3cGCJ+xg7YE2/HJJeWl+YYujzQbqj4Tj9zBynC9G6QWP
	 LKkwKrCsmL9PL5H7i6xW9rGruB5iLvjk8bnNaqHEH/lRNn3dP59Prx6loXeOy/apaO5oL
	 XdqwGnyhVnoLAw5qFq+ze/JL7Wo7uBHTKcidSRxxW2ryroOA2zCQq1xVfnQdnY7vv9jXb
	 GWjOU3UFfApT3yrTSxEeQvbaEGD7H1N5q6QMuO2pR2zIhMRh9Xrjmlwel2C7ry867IQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261455;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=17QjomY0ktfF5yq80CjdwvUHMSB6V44ZDlT7zva6McA=;
	b=EfbZfevAhjsuLzsaYI327mlQo9lmE1ltWrbUCyLMcGnWoZ6mzq2FJsiQjKNmIvB32pEp
	 HP6NSSvGDd1kgVUR2fEkDDiiqEh+X6Wl4xgwNM2O1I0miHWCLYXVdRBqX97PJFbWsklmM
	 89lM8YvBvZ+8Hi2yGPST/JTcQPja3bqwT25bsQU2xDfpHVeQWusrwCjudV2NRmAtVwd2V
	 DpQNeFwg1UvwQ3vBGOek1S3EuCy2OCxcApOLoULxaferDwiNS+YwSejRdwi7PKEwqoebB
	 D+HRjalK+JiJmpPdtlGUTvrYrkjcJ+/WjJLVRo0h/YPwqe31OiAZ6/vzeUwmslD20UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GyrIAM3P;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31EF7606A31D;
	Mon, 14 Dec 2026 15:17:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GyrIAM3P
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 907EF1F0156C;
	Mon, 14 Dec 2026 15:17:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797261454;
	bh=17QjomY0ktfF5yq80CjdwvUHMSB6V44ZDlT7zva6McA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GyrIAM3PoPUj6FbNudyDaiYWvDaAQuScMZOcBt4M/QOh9eFKCd/UsTDrhcEObz3GX
	 zVrn7kjowmbwdNQd+CgXdLqhAlZxFqTJvL1s7bKHaaX9nhPW3wcz/N1Vrso0UwkICX
	 NKN31mFM1S+PkUGax+Xg2tiq+gFew4S7qccROR1WZ42Yr9boORWbMQW8kl2l2cD5Fh
	 8i2/Dd4M1FsuAVQIANWjFVpUdYadBnHxUeM55bzq7K1dFocH7kM0yd2JXt1LeZGfUb
	 FmKG+9uQNNNlxlMjNwwbnwPDTxO/2+IhCL2D5S3AH6vCDkuTx2bemDk0WSaj3pGm9v
	 p+5kUQWzxmdkw==
From: Will Deacon <will@kernel.org>
To: Robin Murphy <robin.murphy@arm.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Rob Clark <robin.clark@oss.qualcomm.com>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Cc: catalin.marinas@arm.com,
	mark.rutland@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	iommu@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
	Val Packett <val@packett.cool>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Abel Vesa <abel.vesa@oss.qualcomm.com>
Subject: Re: [PATCH v5 00/21] iommu/arm-smmu: Add interconnect bandwidth voting support
Date: Mon, 14 Dec 2026 15:16:51 +0000
Message-ID: <179725272032.362459.4844928477635994676.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261201-smmu_interconnect_addition-v5-0-4d22c4b85e30@oss.qualcomm.com>
References: <20261201-smmu_interconnect_addition-v5-0-4d22c4b85e30@oss.qualcomm.com>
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

On Tue, 01 Dec 2026 21:01:30 +0530, Bibek Kumar Patro wrote:
> On Qualcomm platforms using the ARM MMU-500 as the adreno SMMU,
> the GPU TCU is a separate hardware block with its own AXI master
> port (alm_gpu_tcu) on GEM_NOC, independent of the GPU rendering
> data ports. Without an explicit interconnect bandwidth vote, the
> GEM_NOC path to DDR can be left unvoted during sleep/wakeup
> transitions while the TCU is still active, causing intermittent
> SMMU register access failures and SError aborts.
> 
> [...]

Applied bindings change to iommu (arm/smmu/bindings), thanks!

[01/21] dt-bindings: iommu: arm,smmu: Document interconnects property
        https://git.kernel.org/iommu/c/99daee0406cf

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev
