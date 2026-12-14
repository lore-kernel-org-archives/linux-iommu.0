Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261510;
	b=tTRgdFGjb3J11D0PY4cShUPlg8dmGEenPs6KicuY3klUxRGYwGAUxsk6YXU/Po4LutR9
	 0zrspldLBuPFEeQhcyWy7LezK6jPbya3OV7/Q2rmB6qExFQJhOKv6JJds9m4Qq9i0oINP
	 hN/AN5H/JDKJ3JZcpjfHniiakGLVSIrUFyum5fts9FmyQfzCIghX+KH1clrYL5aKvoIfn
	 mSLFJcawETXa3/Pbn490KKKvv5tdjoKqe1ZtwflKOqz1b7nN+3Ru76W+ZB4XQqT5qEBSL
	 9e4cFG0egRpuUWdyhxuWSh7wmurtXMKJLEM+U0MUizX1Hk4ohHrZLUj4AhGm7ih28Fg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261510;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=1dyjYHX5IlayPDVyCbcpXiwaTh9BuuR7ar+aC4p/mP0=;
	b=kKy6xZcoemIXryxkyfanr+ci6t+wz2z+nzDw73QMEh6Ff6/oe9UVr693HGmoFXT+cpAg
	 SteW25f6I7r1ILZxuBZ2ns1gdWavgMCJLJTsmlyFwDRjKXnz+RWxvgAi22uejNPXV5d3c
	 sjlT8ONMLg2bXS6wIxA00g8mi/HPMwdbcG+VSkDGbBFGvKNzX1Hxo1a1WbP/gBDc1xRZy
	 LMkoJKL1UN7e5jm9dTLDGKBhB63CzdGJqx9T9fIW7utHbC7Ga/Wwnm39X1Mgb4RYDSJr4
	 qE/lwE7NIvhKsySYOi/ZaizaRh0v2nKvmS21NOoCwPb5lvDkiDZ41wHj73MLyu97tog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lk+wqgx6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10A8F606A32F;
	Mon, 14 Dec 2026 15:18:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lk+wqgx6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE81F1F01568;
	Mon, 14 Dec 2026 15:18:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797261509;
	bh=1dyjYHX5IlayPDVyCbcpXiwaTh9BuuR7ar+aC4p/mP0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Lk+wqgx6uuvkLu1zjXtO6b2Olyac1PNuhm6P1xXE5SEQGAdcBC5ubvEQqqq2q+Hp9
	 3Fyjrz0fzN4xeb758YDQI6Ox0H4pyNSqzawRUz4v3KyOsnaND1mywENq/YpGbcwDxV
	 zaT8oi50ax4qw3SS6gT7Lt2KwZIqk7HZklrHhUZmSQaJbKEz7yLtDJhNw/A3g9jw1x
	 qxOA1BDqtxddzoLlg2YF4MD7pDUANt4HsD40vBNd6hN9JHnT2C2m0/lgXiUOiA2zKE
	 g+W5DUNynYShjtlX5n2g6YaPAJ9F754m5sNr1yRhwS17pwt6sGGgp7iwXGvT/l28uQ
	 WABCRCdZBvUXQ==
From: Will Deacon <will@kernel.org>
To: Robin Murphy <robin.murphy@arm.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Rob Clark <robin.clark@oss.qualcomm.com>,
	Ishu Brar <patches@brar.si>
Cc: catalin.marinas@arm.com,
	mark.rutland@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	iommu@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH v2 0/2] iommu/arm-smmu-qcom: Add SM7250 support
Date: Mon, 14 Dec 2026 15:17:04 +0000
Message-ID: <179724807573.258661.12621669849174279780.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261023-smmu-sm7250-v2-0-8bb881ce19f5@brar.si>
References: <20261023-smmu-sm7250-v2-0-8bb881ce19f5@brar.si>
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

On Fri, 23 Oct 2026 13:24:30 +0530, Ishu Brar wrote:
> This documents SMMUs of Qualcomm SM7250 (Snapdragon
> 765/765G/768G) and skips Adreno SMMU PRR setup on it.
> 
> As on SM8250, firmware resets device when PRR registers are
> written, which happens as soon as GPU creates its first per-process
> pagetable. Patch 1 adds the compatible to binding (apps SMMU and GPU
> SMMU). Patch 2 excludes it from PRR callbacks.
> 
> [...]

Applied bindings and driver changes to iommu (arm/smmu/bindings and
arm/smmu/updates), thanks!

[1/2] dt-bindings: arm-smmu: Document SM7250 SMMU
      https://git.kernel.org/iommu/c/9ab39c4df55a
[2/2] iommu/arm-smmu-qcom: Skip PRR setup on SM7250 GPU SMMU
      https://git.kernel.org/iommu/c/0afbbd65ea85

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev
