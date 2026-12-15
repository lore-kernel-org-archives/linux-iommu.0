Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.118.77.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797333603;
	b=tK0EG1h1zK5Rz1VHamEHgohNT9vxtCk4aO7QprT0Hx/PIz9MOAdvfEOU5EXV35arWB2p
	 oqkz9gjYw7/6+tVwvoZlIROap9UbBUpvP/3uY4eBFDnPJuNcRrcwCkSsmT5QM8lOQXndH
	 U5H9zZ7QBjaZRUSptmiCnt/xAceaLoFii89iTiy8BILvEewG2GWy475omoC565CqfuKB/
	 VWEgHyyUMQ4X6UP/6AnUpBoMWXXcme+zPPx+AsWUVNAkIYskJRtxSsywirGDZBVR4Xgig
	 dsp7oJvPRXWxYxnXO52pCnc/Bm/54tZPYfo6MUrwdY/2bg7OCzFhYJcCuCSp/839leg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797333603;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:
	 Content-Language:From:In-Reply-To:Content-Transfer-Encoding:
	 X-CMS-MailID:X-Msg-Generator:Content-Type:X-RootMTR:X-EPHeader:
	 X-CMS-RootMailID:References;
	bh=+Iv7bMcUlrj/I72UxF06wiienbn7f06Fu9WT9de0/xI=;
	b=D0uFK1av/yUBLegy39S6N7uiWLolUB0uOMrBa9wPPd3O7leHNW6LO3QOc/SzDlcHdort
	 8CBhO6r3pLKVgpmvO64Z9ldLCSMTuT8Q+64OzAIWJfNS9cK9LZsxFPmpljGf2v1ZwyOz6
	 f3V8huRjCIUVag000RluBE1ZRNCJGGMg1YBBokiHwNXbNfHobUjgE028S/YCiJbwjOetz
	 Le2MaWCGQT5ARdHq5/F940IkI7Njr8pV5J4EIfykm0q0QS2xn1NksnHbcQbOpPSKyMe0A
	 HY1HJ0CiBUxBDvHB3QW0yrYvT+lkz9O5/3xpfrNqbyzGZ8+E72ic+BIhQdnKOFMcxTg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=PRi+ksdS;
	arc=none smtp.remote-ip=210.118.77.11
Received: from mailout1.w1.samsung.com (mailout1.w1.samsung.com [210.118.77.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8603A606A31F
	for <iommu@lists.linux.dev>; Tue, 15 Dec 2026 11:20:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8603A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=PRi+ksdS
Received: from eucas1p1.samsung.com (unknown [182.198.249.206])
	by mailout1.w1.samsung.com (KnoxPortal) with ESMTP id 20261215111959euoutp01aad17d1435b2226cf1227b0b380f27a0~xaWLKhzWk2239022390euoutp01X
	for <iommu@lists.linux.dev>; Tue, 15 Dec 2026 11:19:59 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.w1.samsung.com 20261215111959euoutp01aad17d1435b2226cf1227b0b380f27a0~xaWLKhzWk2239022390euoutp01X
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1797333599;
	bh=+Iv7bMcUlrj/I72UxF06wiienbn7f06Fu9WT9de0/xI=;
	h=Date:Subject:To:Cc:From:In-Reply-To:References:From;
	b=PRi+ksdSfgy7HDN+MLcSzIwiE75RE1rYSPBxW1DJiBmEgXo/yWjK/LaZBFMi49K7b
	 kmCVIIuFa2lZ6ZSwdd2EPobOd97/vq+rei2yMCo4juElglFBSrAjMfbtJlFWvuFrHf
	 HCaYAETH6aaST5ZTQ6PRPWeCyQ+J2iTd1PlMcefE=
Received: from eusmtip2.samsung.com (unknown [203.254.199.222]) by
	eucas1p1.samsung.com (KnoxPortal) with ESMTPA id
	20261215111958eucas1p161549358b3eab54ad0d225de743ff73c~xaWKyaTJF0532305323eucas1p1O;
	Tue, 15 Dec 2026 11:19:58 +0000 (GMT)
Received: from [106.210.134.192] (unknown [106.210.134.192]) by
	eusmtip2.samsung.com (KnoxPortal) with ESMTPA id
	20261215111957eusmtip245604d1c70ccafbfd2c8738c55976723~xaWJ4cvaS0669306693eusmtip2N;
	Tue, 15 Dec 2026 11:19:57 +0000 (GMT)
Message-ID: <e5a7e51c-6bd6-404e-b647-d9e077faa5d3@samsung.com>
Date: Tue, 15 Dec 2026 12:19:57 +0100
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Betterbird (Windows)
Subject: Re: [RFC PATCH] iommu/exynos: Handle PAGE faults on v1-v3 SysMMUs
 without fault handlers
To: Young-Jun Hong <nirvanahyj@gmail.com>
Cc: Young-Jun Hong <nirvanah@nirvanahyj.com>, "Joerg Roedel (AMD)"
	<joro@8bytes.org>, Will Deacon <will@kernel.org>, Robin Murphy
	<robin.murphy@arm.com>, Krzysztof Kozlowski <krzk@kernel.org>, Peter Griffin
	<peter.griffin@linaro.org>, Alim Akhtar <alim.akhtar@samsung.com>,
	iommu@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Language: en-US
From: Marek Szyprowski <m.szyprowski@samsung.com>
In-Reply-To: <20261212035537.4056442-1-nirvanahyj@gmail.com>
Content-Transfer-Encoding: 8bit
X-CMS-MailID: 20261215111958eucas1p161549358b3eab54ad0d225de743ff73c
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261212035551eucas1p1e1125649765f5ec9b6d921c2859e00ee
X-EPHeader: CA
X-CMS-RootMailID: 20261212035551eucas1p1e1125649765f5ec9b6d921c2859e00ee
References: <CGME20261212035551eucas1p1e1125649765f5ec9b6d921c2859e00ee@eucas1p1.samsung.com>
	<20261212035537.4056442-1-nirvanahyj@gmail.com>

On 12.12.2026 04:55, Young-Jun Hong wrote:
> From: Young-Jun Hong <nirvanah@nirvanahyj.com>
>
> Several Exynos media and graphics drivers use SysMMUs without
> installing an IOMMU fault handler. On v1-v3 SysMMUs, a PAGE fault from
> such a device currently escalates into a system-wide panic.
>
> On Exynos5422 this was reproduced on the v3.3 SysMMU at 13e90000
> during 1080p-to-720p NV12 conversion. The immediate cause was a GSC
> buffer-selection bug, which is fixed separately, but the resulting
> PAGE fault still panicked the entire system.
>
> Simply leaving the SysMMU blocked is not sufficient. About 45 seconds
> later the system reports failed GSC power-domain shutdowns, then stops
> making progress until the watchdog eventually reboots the board.
> Simply unblocking it is not sufficient either: in our test the fault
> was raised again at once (the log rate limiter suppressed 82
> messages), and the board again ended with failed power-domain
> shutdowns and a watchdog reboot.
>
> Instead, install a scratch mapping for handler-less PAGE faults on
> v1-v3 SysMMUs. The scratch page is initially zero-filled and writable.
> Faulting reads and writes are redirected to this shared page.
>
> After installing the mapping, the handler invalidates TLB state,
> clears all pending fault bits, and unblocks the SysMMU. Clearing only
> bit 0 is not sufficient because a later bit 7 interrupt can trigger a
> synchronous external abort when the fault-address register is read.
>
> To keep the fault path usable from interrupt context, the handler uses
> only a trylock on pgtablelock and allocates second-level tables with
> GFP_ATOMIC. If trylock fails, the SysMMU is unblocked without installing
> a mapping and a later fault retries the recovery path. When a valid
> mapping is later installed for the same IOVA, the scratch mapping is
> replaced and all client TLBs are invalidated.
>
> Testing was performed on Exynos5422 using the original GSC fault
> scenario rather than synthetic fault injection. After a PAGE fault,
> the output MD5 matched the pre-fault result in 12/12 runs.
>
> Correct replacement of scratch mappings was verified separately. A
> fault-free conversion completed successfully after overwriting a scratch
> mapping with a normal mapping in 3/3 tests, and an instrumented test
> kernel observed 81 scratch-to-normal mapping replacements through the
> DMA-IOMMU path, plus 20 for 1 MiB section mappings made directly by a
> test hook.
>
> The implementation also handled simultaneous faults from GSC0 and GSC1
> while GPU workloads were running. On a debug kernel containing the
> final implementation, lockdep and DMA_API_DEBUG reported no issues
> while handling the reproduced GSC fault scenario.
> In separate stress tests using an instrumented kernel, 1691 handled
> faults completed without atomic-context, RCU or BUG reports. One
> lockdep warning was observed and triggered by a dma-debug report
> that the accompanying DMA unmap fix eliminates.
> No slab leaks were observed and 12 module reload cycles completed
> successfully.
>
> The fault remains visible through a new ratelimited dev_err() report,
> rather than terminating the system.
>
> This approach has limitations. The reproduced fault came from GSC on a
> v3.3 SysMMU; older v1.x/v2.x and v3.2 implementations share the same
> code path but were not tested directly. Device detach scenarios were
> not tested. Validation was performed on a 6.12.55-based kernel, while
> 7.4-rc1 has only been build-tested.
>
> The scratch page is also shared between devices. As a result, data
> written by one bus master could be observed later by another bus
> master, creating a potential information disclosure issue.
>
> The code and this changelog were generated with Claude Code (Anthropic),
> a coding assistant; I designed the experiments, reviewed the generated
> changes, and verified the results on hardware.
>
> Signed-off-by: Young-Jun Hong <nirvanah@nirvanahyj.com>


I agree that handling an access faults in Exynos IOMMU is not nice, but I
remember that it was really hard to do anything what would let the system
get out of the blocked device or interrupt storm.

I agree that such 'trash page', mapped on demand, is a very convenient for
debugging purposes. However I'm not sure if this has to be Exynos SYSMMU
specific feature. I would rather see such thing as a generic IOMMU domain
debug aid and Exynos SYSMMU extended/fixed for that.


> ---
> RFC questions:
>
> 1. Is avoiding a board-wide panic for PAGE faults on handler-less
>    v1-v3 SysMMUs an acceptable direction, or should such faults remain
>    fatal?
>
> 2. Would it be preferable to require individual drivers to install
>    fault handlers instead of providing a generic fallback in the
>    Exynos IOMMU driver?
>
> 3. The fallback uses a shared scratch page. Data written by one bus
>    master could later be read by another bus master. Is this acceptable,
>    or would a different recovery mechanism be preferred?
>
> 4. If the overall approach is not acceptable, what alternative would
>    be preferred for systems that still use devices without fault
>    handlers?
>
>  drivers/iommu/exynos-iommu.c | 113 +++++++++++++++++++++++++++++++++--
>  1 file changed, 107 insertions(+), 6 deletions(-)
>
> diff --git a/drivers/iommu/exynos-iommu.c b/drivers/iommu/exynos-iommu.c
> index 0d2e2a7986bb..93078c6f58de 100644
> --- a/drivers/iommu/exynos-iommu.c
> +++ b/drivers/iommu/exynos-iommu.c
> @@ -579,19 +579,87 @@ static void show_fault_information(struct sysmmu_drvdata *data,
>  	}
>  }
>  
> +/*
> + * A master whose domain has no fault handler cannot recover from a page fault:
> + * stalling it (the System MMU stays blocked) hangs the bus when its power domain
> + * is turned off, and plain unblocking faults again at once. Map the faulting page
> + * to a scratch page instead, so that the transaction completes. The page is
> + * zeroed once and shared by all System MMUs: data a master writes there stays
> + * and can be read by a later faulting access. The map path replaces such entries.
> + */
> +static void *scratch_page;
> +static phys_addr_t scratch_page_phys;
> +
> +static bool lv2ent_scratch(sysmmu_pte_t *pent)
> +{
> +	return scratch_page && lv2ent_small(pent) &&
> +	       spage_phys(pent) == scratch_page_phys;
> +}
> +
> +static inline void exynos_iommu_set_pte(sysmmu_pte_t *ent, sysmmu_pte_t val);
> +static void exynos_iommu_tlb_invalidate_entry(struct exynos_iommu_domain *domain,
> +					      sysmmu_iova_t iova, size_t size);
> +
> +/* Called with data->lock held. Returns 0, -EBUSY (retry) or another -errno. */
> +static int sysmmu_map_scratch_page(struct sysmmu_drvdata *data, sysmmu_iova_t iova)
> +{
> +	struct exynos_iommu_domain *domain = data->domain;
> +	sysmmu_pte_t *sent, *pent;
> +	int ret = 0;
> +
> +	/* the map path takes pgtablelock before data->lock */
> +	if (!spin_trylock(&domain->pgtablelock))
> +		return -EBUSY;
> +
> +	sent = section_entry(domain->pgtable, iova);
> +	if (lv1ent_section(sent)) {
> +		ret = -EEXIST;
> +		goto out;
> +	}
> +	if (lv1ent_fault(sent)) {
> +		dma_addr_t handle;
> +
> +		pent = kmem_cache_zalloc(lv2table_kmem_cache, GFP_ATOMIC);
> +		if (!pent) {
> +			ret = -ENOMEM;
> +			goto out;
> +		}
> +		handle = dma_map_single(dma_dev, pent, LV2TABLE_SIZE, DMA_TO_DEVICE);
> +		if (dma_mapping_error(dma_dev, handle)) {
> +			kmem_cache_free(lv2table_kmem_cache, pent);
> +			ret = -ENOMEM;
> +			goto out;
> +		}
> +		kmemleak_ignore(pent);
> +		exynos_iommu_set_pte(sent, mk_lv1ent_page(virt_to_phys(pent)));
> +		domain->lv2entcnt[lv1ent_offset(iova)] = NUM_LV2ENTRIES;
> +	}
> +	pent = page_entry(sent, iova);
> +	if (lv2ent_fault(pent))
> +		exynos_iommu_set_pte(pent,
> +				     mk_lv2ent_spage(scratch_page_phys,
> +						     IOMMU_READ | IOMMU_WRITE));
> +out:
> +	spin_unlock(&domain->pgtablelock);
> +	return ret;
> +}
> +
>  static irqreturn_t exynos_sysmmu_irq(int irq, void *dev_id)
>  {
>  	struct sysmmu_drvdata *data = dev_id;
>  	unsigned int itype;
>  	struct sysmmu_fault fault;
>  	int ret = -ENOSYS;
> +	u32 status, clear;
>  
>  	WARN_ON(!data->active);
>  
>  	spin_lock(&data->lock);
>  	clk_enable(data->clk_master);
>  
> -	itype = __ffs(readl(SYSMMU_REG(data, int_status)));
> +	status = readl(SYSMMU_REG(data, int_status));
> +	itype = __ffs(status);
> +	clear = 1 << itype;
>  	ret = data->variant->get_fault_info(data, itype, &fault);
>  	if (ret) {
>  		dev_err(data->sysmmu, "Unhandled interrupt bit %u\n", itype);
> @@ -602,12 +670,28 @@ static irqreturn_t exynos_sysmmu_irq(int irq, void *dev_id)
>  	if (data->domain) {
>  		ret = report_iommu_fault(&data->domain->domain, data->master,
>  					 fault.addr, fault.type);
> +		/* v1-v3 PAGE fault without a handler: use the scratch page */
> +		if (ret && MMU_MAJ_VER(data->version) < 5 && itype == 0 &&
> +		    scratch_page) {
> +			ret = sysmmu_map_scratch_page(data, fault.addr);
> +			if (!ret)
> +				__sysmmu_tlb_invalidate_entry(data, fault.addr, 1);
> +			if (!ret || ret == -EBUSY) {
> +				dev_err_ratelimited(data->sysmmu,
> +						    "%s: unhandled fault at %#x mapped to the scratch page%s\n",
> +						    dev_name(data->master), fault.addr,
> +						    ret ? " later (page table busy)" : "");
> +				ret = 0;
> +				/* the other pending bits belong to the same transaction */
> +				clear = status;
> +			}
> +		}
>  	}
>  	if (ret)
>  		panic("Unrecoverable System MMU Fault!");
>  
>  out:
> -	writel(1 << itype, SYSMMU_REG(data, int_clear));
> +	writel(clear, SYSMMU_REG(data, int_clear));
>  
>  	/* SysMMU is in blocked state when interrupt occurred */
>  	sysmmu_unblock(data);
> @@ -1209,7 +1293,7 @@ static int lv2set_page(sysmmu_pte_t *pent, phys_addr_t paddr, size_t size,
>  		       int prot, short *pgcnt)
>  {
>  	if (size == SPAGE_SIZE) {
> -		if (WARN_ON(!lv2ent_fault(pent)))
> +		if (WARN_ON(!lv2ent_fault(pent) && !lv2ent_scratch(pent)))
>  			return -EADDRINUSE;
>  
>  		exynos_iommu_set_pte(pent, mk_lv2ent_spage(paddr, prot));
> @@ -1222,7 +1306,7 @@ static int lv2set_page(sysmmu_pte_t *pent, phys_addr_t paddr, size_t size,
>  					sizeof(*pent) * SPAGES_PER_LPAGE,
>  					DMA_TO_DEVICE);
>  		for (i = 0; i < SPAGES_PER_LPAGE; i++, pent++) {
> -			if (WARN_ON(!lv2ent_fault(pent))) {
> +			if (WARN_ON(!lv2ent_fault(pent) && !lv2ent_scratch(pent))) {
>  				if (i > 0)
>  					memset(pent - i, 0, sizeof(*pent) * i);
>  				return -EADDRINUSE;
> @@ -1274,6 +1358,8 @@ static int exynos_iommu_map(struct iommu_domain *iommu_domain,
>  	sysmmu_iova_t iova = (sysmmu_iova_t)l_iova;
>  	unsigned long flags;
>  	int ret = -ENOMEM;
> +	bool had_scratch = false;
> +	size_t off;
>  
>  	BUG_ON(domain->pgtable == NULL);
>  	prot &= SYSMMU_SUPPORTED_PROT_BITS;
> @@ -1283,6 +1369,9 @@ static int exynos_iommu_map(struct iommu_domain *iommu_domain,
>  	entry = section_entry(domain->pgtable, iova);
>  
>  	if (size == SECT_SIZE) {
> +		if (lv1ent_page(entry))
> +			for (off = 0; off < NUM_LV2ENTRIES; off++)
> +				had_scratch |= lv2ent_scratch(page_entry(entry, 0) + off);
>  		ret = lv1set_section(domain, entry, iova, paddr, prot,
>  				     &domain->lv2entcnt[lv1ent_offset(iova)]);
>  	} else {
> @@ -1291,11 +1380,14 @@ static int exynos_iommu_map(struct iommu_domain *iommu_domain,
>  		pent = alloc_lv2entry(domain, entry, iova,
>  				      &domain->lv2entcnt[lv1ent_offset(iova)]);
>  
> -		if (IS_ERR(pent))
> +		if (IS_ERR(pent)) {
>  			ret = PTR_ERR(pent);
> -		else
> +		} else {
> +			for (off = 0; off < size / SPAGE_SIZE; off++)
> +				had_scratch |= lv2ent_scratch(pent + off);
>  			ret = lv2set_page(pent, paddr, size, prot,
>  				       &domain->lv2entcnt[lv1ent_offset(iova)]);
> +		}
>  	}
>  
>  	if (ret)
> @@ -1304,6 +1396,11 @@ static int exynos_iommu_map(struct iommu_domain *iommu_domain,
>  	else
>  		*mapped = size;
>  
> +	/* scratch entries replaced: drop their cached translations */
> +	if (!ret && had_scratch)
> +		for (off = 0; off < size; off += SPAGE_SIZE)
> +			exynos_iommu_tlb_invalidate_entry(domain, iova + off, SPAGE_SIZE);
> +
>  	spin_unlock_irqrestore(&domain->pgtablelock, flags);
>  
>  	return ret;
> @@ -1546,6 +1643,10 @@ static int __init exynos_iommu_init(void)
>  		goto err_zero_lv2;
>  	}
>  
> +	scratch_page = (void *)get_zeroed_page(GFP_KERNEL);
> +	if (scratch_page)
> +		scratch_page_phys = virt_to_phys(scratch_page);
> +
>  	ret = platform_driver_register(&exynos_sysmmu_driver);
>  	if (ret) {
>  		pr_err("%s: Failed to register driver\n", __func__);

Best regards
-- 
Marek Szyprowski, PhD
Samsung R&D Institute Poland

