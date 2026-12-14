Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797264403;
	b=ORSGz+DUptmPkCyoJT6jlemZoqtR102d35i8QdaCgyIs5pysR0KgwBKluedbldmAN4hZ
	 7kn4KtA91OGQs8l5URasX3N5xgo2Ise8Sp6H7EtfPX/ISQfXFBZdZ9WZOLvv4fPnwTl7X
	 uXpFQzKiG/iZAUh1FtYiMeDEEoK+mR7ZuiJ9rONNDwv/5HNWucvBppDuf7ccZNN84m06u
	 5tSJdp3x6CMu1cpxfFx0Nc2L0/npeh5oeh1sr2AJPs2IGkfJ4QOVV13JnUtwTmprHo60d
	 232dET2whQ4oyul1rqVhMLxoTMtCP1BvGfZllOZ5NNvQY1AMfar3+oSxcKHiaTWkPPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797264403;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=2gwUrbyu7c75hha//7J2wZD3NmeIaZsiMUD9EtszSBg=;
	b=ucEYOBUqR4irmub5RK7YublwmDVoVJ3VF0vQxXjKIHC/F7GOTu8Py8yJs6D9nEWVV7ik
	 ebXxypFhtjLfvyt1DmKQbGW/K1WqOc6pmsKvuWanr1r+K4RbJOkaplPKccYE0MN93CFsM
	 v4VlNMtp0/7LDRgF2dMHQpS45ci3yhxuLA2JMVyifdDG7elStDw6QeUt86wEBVYk/Oqex
	 kpmowExATZQmK8Fb+la39J7CyJ+XhwN7nMlIj/qsai95of8MoFYHfVrSs/FLKc8jEQ4CU
	 NYHk7nGeDN3Vdle59wbmnFsndUTVa0/wRwCYWSHkFrxSLLQpiK/5cOlPZIzE7WhYCNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Xn5l/9GG";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16FE8606A31D;
	Mon, 14 Dec 2026 16:06:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xn5l/9GG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 34E121F00936;
	Mon, 14 Dec 2026 16:06:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797264402;
	bh=2gwUrbyu7c75hha//7J2wZD3NmeIaZsiMUD9EtszSBg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Xn5l/9GGYwLNTEka23DK1cOx/J3OkAX9voHGMSx2FdU6la1aK7IYeqow5YH9lKBxs
	 boKP3oZRfHEUsvU5HDlwkZQlirc26lSlwznQBNR41iK269qjD4KOVso1JiYSjGWY4a
	 4LAjfnZykpi7Pa3RYyeHBXclExEVLtuFFyebPmspDsWOW0GTDGdUptU8cEwzGOO/Bh
	 k9Harr8H4kQz77z7XZCS18AzBq6EOv4Kz38QGLKlX709F6t6eF7qpbvvvPJz0Ybv5p
	 X+yefNPjymkHYBjJmOOJwG2o66dDYV2JzBN5V3relSIxZxP3U8tlybyLjPGmDMXxaF
	 GVBC0STMgMr9g==
Date: Mon, 14 Dec 2026 16:06:37 +0000
From: Will Deacon <will@kernel.org>
To: Young-Jun Hong <nirvanah@nirvanahyj.com>
Cc: stable@vger.kernel.org, Robin Murphy <robin.murphy@arm.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/4] iommu/io-pgtable-arm: use inner shareable for Mali
 LPAE on a non-coherent GPU
Message-ID: <ayAUDT-JMKQjWHBn@willie-the-truck>
References: <20261106054210.2893230-1-nirvanah@nirvanahyj.com>
 <20261106054210.2893230-2-nirvanah@nirvanahyj.com>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261106054210.2893230-2-nirvanah@nirvanahyj.com>

On Fri, Nov 06, 2026 at 02:41:48PM +0900, Young-Jun Hong wrote:
> io-pgtable marks every ARM_MALI_LPAE PTE outer shareable (SH = 2). Outer
> shareability is only meaningful when the GPU sits behind a coherent
> interconnect, i.e. when the page-table walk is coherent (cfg.coherent_walk,
> which panfrost sets from the dma-coherent DT property). The vendor kbase
> driver on a non-coherent Exynos 5422 (COHERENCY_NONE) never uses outer
> shareable: its PTEs are non-shareable or inner shareable.
> 
> On Exynos 5422 (Mali-T628 MP6, ARMv7 LPAE, not IO-coherent) the outer
> shareable attribute hangs the whole SoC when a large GPU buffer is first
> used under GPU bandwidth load and memory pressure: 0 of 22 runs survived
> with SH = 2, 3 of 3 with inner shareable. Non-shareable also avoids the
> hang but breaks global atomics between the two core groups, so use inner
> shareable for a non-coherent Mali; coherent configurations are unchanged.
> Sustained GPU copy bandwidth also rises from 6.3 to 7.7 GB/s.
> 
> Tested on Samsung ARTIK 10 (Exynos 5422) with panfrost and Mesa Rusticl:
> hang reproducer clean, OpenCL accuracy suite 96/96, no GPU faults over
> several days of use.
> 
> The analysis, the code and this changelog were produced with Claude
> Code (Anthropic), a coding assistant.
> 
> Fixes: 7618e4790982 ("iommu/io-pgtable-arm: Improve attribute handling")
> Cc: stable@vger.kernel.org
> Signed-off-by: Young-Jun Hong <nirvanah@nirvanahyj.com>
> ---
>  drivers/iommu/io-pgtable-arm.c | 7 +++++++
>  1 file changed, 7 insertions(+)
> 
> diff --git a/drivers/iommu/io-pgtable-arm.c b/drivers/iommu/io-pgtable-arm.c
> index 476c0e25631a..0e7b2edd9ca1 100644
> --- a/drivers/iommu/io-pgtable-arm.c
> +++ b/drivers/iommu/io-pgtable-arm.c
> @@ -565,6 +565,13 @@ static arm_lpae_iopte arm_lpae_prot_to_pte(struct arm_lpae_io_pgtable *data,
>  	 */
>  	if (prot & IOMMU_CACHE && data->iop.fmt != ARM_MALI_LPAE)
>  		pte |= ARM_LPAE_PTE_SH_IS;
> +	else if (data->iop.fmt == ARM_MALI_LPAE && !data->iop.cfg.coherent_walk)
> +		/*
> +		 * A non-coherent Mali must not mark its accesses outer
> +		 * shareable; inner shareable keeps atomics consistent across
> +		 * its core groups.
> +		 */
> +		pte |= ARM_LPAE_PTE_SH_IS;
>  	else
>  		pte |= ARM_LPAE_PTE_SH_OS;

It would be great to have somebody more familiar with Mali take a look
at this. It doesn't make sense to me from an architectural perspective,
but when did we ever let that get in the way of a GPU driver?

Will
