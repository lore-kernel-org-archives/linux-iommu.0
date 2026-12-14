Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261520;
	b=KnQ2LrPuBzuvbwXNqYYzThT/dfuVRDyAMb6xRsMDc5+QUarFrRJ+PyIyOUAweKQzNdra
	 JjV/Nx2hw1Tuoy7f8nSYQG4c9JlYOM99efKOU1yiGFvN3TZ0Z98nlQtH+k2pq5omKQX4x
	 MWROFurD8fRgX5PY71uNsGoFqItnIJqQba5DDO+v/dUA40mUCLyO6Zj32yY6YCpHdjMkX
	 H/j2aWpckvlKtceMxW7vIN1T03LZ+keHvQylaKXgfVT06LHwQpgBFIj8c26iznDA3FExS
	 xIqBShSu+21vwB3zEvXi8XW7fr13lP/x/IMu3ITj7sC1V6JJue8NdrIBV8MVgBSnCAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261520;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=a5nrsJe8TpSqYZPD9+CV3Ewqjar69UCsvGIgSz1whFo=;
	b=a5i1T81GUw9baAAM4/Zx8/02irL1VD1L9DW5/YUu4pMOcuD3GvHwKGziCqLDi/ve48GB
	 6X0omPD47yVyIJyuvEyRxJgopPGZ37NyRhNZvl7ceqEwgGyyu12OVF8ddR81y9p4BTqKH
	 cE1h7/q2+dcscmA0FpJpj8oiEQ98jM7+El2Ar+DmDsRn6a9+tjEjaSFWA5TuRtujEupYa
	 8cowQDQN1hCwL2YonbsQxQbmRjt9cB31s8UcAhpiYNkvcVzWbUOg/hp4zK6TreJ+8POcZ
	 kwGAGpv03ESDeSOQVScncS1uYzt9kuES4D/5JqU0kJy6FMZ4XIUsMYSXxhQYaB3VLzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="lL/4lvIg";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4654A606A329;
	Mon, 14 Dec 2026 15:18:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lL/4lvIg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB57F1F01564;
	Mon, 14 Dec 2026 15:18:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797261519;
	bh=a5nrsJe8TpSqYZPD9+CV3Ewqjar69UCsvGIgSz1whFo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lL/4lvIgkRHGKDNzBGTVV5JO3uCN9PP0syvorQAY4/NsAyIprogMht1bVyGTbNKyq
	 Cr4WlJk1cGXFPn16WoSeLRHSa99tN3ca6AD8orCetRzsayGsyTeYLLTyhcckuv1MQp
	 9tKef0fF1gc2Sajq80PF2W6W8clza3Y2FXfN3Nkrd2f5RRXriTNUCFI2bWhX/Ib4N8
	 N1GBHCVJzmpdh7m4aULTUFyu6ajyTtDT7df/IeLtCBHITbvY48Wd2XW1LObRfZhXcm
	 TUMy3JipLuCn5feOHpHc01VzQxmuqxqzMc1ulSaHBwk/NHQEW1vFLObVRg9YYJdleY
	 L/BvO6eQdskUQ==
From: Will Deacon <will@kernel.org>
To: robin.clark@oss.qualcomm.com,
	robin.murphy@arm.com,
	Sibi Sankar <sibi.sankar@oss.qualcomm.com>
Cc: catalin.marinas@arm.com,
	mark.rutland@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	joro@8bytes.org,
	kees+treewide@kernel.org,
	gregkh@linuxfoundation.org,
	dakr@kernel.org,
	panchuang@vivo.com,
	prakash.gupta@oss.qualcomm.com,
	akaieurus@gmail.com,
	iommu@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] iommu/arm-smmu: Work around Qualcomm SMMU-500 TLBIVAL granule issue
Date: Mon, 14 Dec 2026 15:17:07 +0000
Message-ID: <179724951483.321470.16389469291491490575.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261109222214.3988154-1-sibi.sankar@oss.qualcomm.com>
References: <20261109222214.3988154-1-sibi.sankar@oss.qualcomm.com>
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

On Tue, 10 Nov 2026 03:52:14 +0530, Sibi Sankar wrote:
> Qualcomm SMMU-500 has an issue with TLBIVA/TLBIVAL where only the
> base-page-size entry at the base IOVA is invalidated, leaving stale
> TLB entries for the rest of the range.
> 
> This causes use-after-free: after dma_free_coherent() unmaps a large
> buffer, the device can still access freed physical memory through stale
> TLB entries. On FastRPC workloads this manifests as ADSP crashes when
> the ELF loader writes to a freed PA that has been reallocated.
> 
> [...]

Applied to iommu (arm/smmu/updates), thanks!

[1/1] iommu/arm-smmu: Work around Qualcomm SMMU-500 TLBIVAL granule issue
      https://git.kernel.org/iommu/c/e1fc47d7e665

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev
