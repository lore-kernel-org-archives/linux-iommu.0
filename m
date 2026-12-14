Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261460;
	b=tQ6S7JBNE3+1/PJfia8/v9rFavzeD7TOIf8sDGTwRQekU99kx664QEeYLJ6lc0cTnEzf
	 Zr036vsnxBm/VCbfCQUEiDfuzIXeeks+VcOOrLC9s4UAl93Alcrk5NQeo6iDccOFuWy+H
	 5gioeASCApSkCOWC44ips6ihT0ZmOAZppmoAP+GZaZ5VQTMjhJtRU7eGihemMoA3Zb8pK
	 TW2HZeDNFKiEa2/1c3vEdPuprDFL9JlXzcu+3pNlITnPMRL9HEUg3JWHQ4xrbwG1pSCD0
	 16NMRMqq+wmbujURzp76rA2pHqdLckDN3v6dpietxO+HCkfIjuUV10ptDna/6m+nbpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261460;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=iRSSgwjLge1mzvPg32+sgvt1Z+6LwTaFw3f3LNk/GSs=;
	b=txKESwqzZTS2s0RIe6IR09eaeyag2jgQb3iI4JjGsso/SrD6tZnnnCyKRlvoCvDkFkES
	 0Fw9RqFnMzFfvyfPxVjr6ZdDsVXHY4jCSoHS/OU4ztWFsvyRIhzZfWkIyWns539qoYPMu
	 jhB3qh5XaOfA2XmcSL2++v9EBVaWPLUlmmmfDVwxy0l5QMRv/CBf5cJpkpgCm2L88o0Xc
	 5B1wXrK7PTGdgAqH3CVWlJYjIk2+pCW6R5eY1QTPBMF4SqyQumUM6C1IsmJDdOUh6agJ6
	 HdpwOM4rTYM+3JPCmGOOA9KQJ2kEREpE1v2FfrqepxDMvGMgORuatKCPr+W+xcknR3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lFJPB7tM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15E54606A32D;
	Mon, 14 Dec 2026 15:17:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lFJPB7tM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 680541F01564;
	Mon, 14 Dec 2026 15:17:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797261459;
	bh=iRSSgwjLge1mzvPg32+sgvt1Z+6LwTaFw3f3LNk/GSs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lFJPB7tMz52Crk03n+BFyfQsiVA3uE0uO4An/VTDLJhTeE3ryRgHCswgUaFY6h56D
	 r7YTLabPtV4yE3a8+jQmMy90WlQnlBphBgDca5lHV2cYFVrUSaDJMM4k6cs1UiJEra
	 V8l5/iDGKbn6KWrSjfnMothuf1a9NnE3++mGJwTtdItUutg09ZiQEGN9wBRj0Q8jsv
	 qQar9gdOUsD9oQewMXj7k6vg1ZPDgM0krvPS/PRfCa9ULoTqWDxDEmHXP3ubfbON7N
	 5Ujn51emrzRRSeREtGgvm+lSE5EQ+9MEjLfp8U9fbaffiXwvAJV7LwGEw3U+gCUiMq
	 0DkFUSoZwpKjA==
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
Date: Mon, 14 Dec 2026 15:16:52 +0000
Message-ID: <179725281219.398646.16974624088282117580.b4-ty@kernel.org>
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

Applied driver change to iommu (arm/smmu/updates), thanks!

[02/21] iommu/arm-smmu: Add interconnect bandwidth voting support
        https://git.kernel.org/iommu/c/fc543b428340

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev
