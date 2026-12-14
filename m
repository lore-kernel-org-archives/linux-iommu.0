Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261526;
	b=goNwESNHzoEq87sm5x4ivK0EmYC2eBf8JybOfisVklb6DkCuQB6qSxnl0x1LHOUlWxDW
	 ZFWfar7h1yyoEqGGvHyHquFcG4hxAfXoWk5ymcvb3paaNBh0WcotAZ/JyIL1ywMYdgm4l
	 eySMp9ydPVxS/6XBWFGgeieCFlKv32fobWvLsFWzb8eCPtzoJrOxrF1uzfAc6W0xDew4S
	 fA41m+duvQIeCrQFK1TIv1vrjkbLOcPz4/wfUv2paRk0K998o9qK7KBd0CdCUVWoVTwju
	 xXQwwOrFq5p3qc42Sn7KoNgrqqdpLAITO0vja8Zm1GQHAcyC8ZERApaI2GBIILyEuWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261526;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=IJbgkhOmeYB4stPsuh64L4t23ZSjMK9QHG1HDwc50go=;
	b=cYhcmvorlhjLSbhQ68Y1bdU27FzAvGUALJ9eI7xjs8kCRosRGqqIoLHezEzP+D3Hc2JE
	 dc3cBSJ2C6SorUVHrtTNmM9MYnyTpLgc7qKzlt5t+fXx3+INEOyT//v44huUdW64NHaFs
	 OafRps/GXoj/en1HG5Tg0xjH2GpHXCoE3ti6kDAbT06uXra7PSA5LfIY6mNc9A77YaQ1z
	 GLesIeyyxcovpc1K9YIr96KLobdzg6dcaD3nCfgEluxnM1wPr1e90oJKCYzUdhz3uw0sZ
	 PXscLUYX1Ph/3Z8DM17eng/YCdukn+MqXpQ2/sDRZvCe8JA2JuYnE+n9oD+Sp82ZP9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cFcRSx6n;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E48B606A329;
	Mon, 14 Dec 2026 15:18:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cFcRSx6n
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8236A1F0156B;
	Mon, 14 Dec 2026 15:18:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797261525;
	bh=IJbgkhOmeYB4stPsuh64L4t23ZSjMK9QHG1HDwc50go=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cFcRSx6n2RSnoe/2yHeZX/HiCXm/62DQ+zs5hn4CmlKxWg+dlrHdqb/n6qQd8+7JZ
	 veVnCvbo8ZxPuQunYbW0xBE38YEDl0LwkH753p9AgLyYcsAiM52abgE9yf1wzut+TM
	 uLg9lf2svY6uhKM6alLIJsLi57Xr45XNhpi0kXba6HO7i4HkwSLs9okCuVGVXgb4tC
	 o1HsMzD+XNS9i+XfRjh27otpaTJQwy0+gjzj75gXxPTQPNwLnj5D/K3O7lBvOHr+z+
	 fRsbk+kAEaiTw4I2qlXk+dSjfBP3UwLph28tZafkZS5JSv0AWzJpuH2gxs1cHqAiYx
	 nJdDJ+ilxGk/g==
From: Will Deacon <will@kernel.org>
To: Robin Murphy <robin.murphy@arm.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Xuheng Li <xuheng@cs.columbia.edu>
Cc: catalin.marinas@arm.com,
	mark.rutland@arm.com,
	kernel-team@android.com,
	Will Deacon <will@kernel.org>,
	Mostafa Saleh <smostafa@google.com>,
	linux-arm-kernel@lists.infradead.org,
	iommu@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Jason Gunthorpe <jgg@ziepe.ca>
Subject: Re: [PATCH v2] iommu/arm-smmu-v3: Invalidate a new level-1 stream table descriptor
Date: Mon, 14 Dec 2026 15:17:09 +0000
Message-ID: <179724955660.322018.212562909212699569.b4-ty@kernel.org>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261110-smmu-l1std-cfgi-v2-1-dabcae9a593c@cs.columbia.edu>
References: <20261110-smmu-l1std-cfgi-v2-1-dabcae9a593c@cs.columbia.edu>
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

On Tue, 10 Nov 2026 15:16:19 +0000, Xuheng Li wrote:
> arm_smmu_init_l2_strtab() allocates a level-2 stream table when the first
> master in its range is added, and makes the level-1 descriptor valid. It
> issues no invalidation, and the attach that follows sends only the leaf
> form of CMD_CFGI_STE.
> 
> IHI 0070 5.1.1 requires the non-leaf form of CMD_CFGI_STE when an L1STD
> changes, including when an inactive descriptor with Span == 0 becomes
> active. An SMMU that cached the inactive descriptor can keep terminating
> the master's transactions as if its StreamID were invalid.
> 
> [...]

Applied to iommu (arm/smmu/updates), thanks!

[1/1] iommu/arm-smmu-v3: Invalidate a new level-1 stream table descriptor
      https://git.kernel.org/iommu/c/074498002da6

Cheers,
-- 
Will

https://fixes.arm64.dev
https://next.arm64.dev
https://will.arm64.dev
