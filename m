Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797254086;
	b=zBQMrZe3Uo31f8PhRTcEOeqEkN5e8JOD5nNXiwDPwdHnenA5Q83GFfYkFF2AKOgteCXu
	 GlWFPubin3rTSZMAKF1WA319EFJFLNNFTD7JycDT/aJB9QoJJHxN/7bYIWmKKlcRsocuI
	 YULh0o6WVXlUDuFAwJr1VMtFzI4RyVansANphMvZH2SajZp78be75wh2DDl1uQ88EXZ6m
	 VANz2BjNK+/agmgrwyzFdpnzOKEEFQhjSnXSqode2IrJIf6wSBIzSnhiShr/KGEaUWT5J
	 PmsV9pWmTQNh5BgVMbpV8KX7EhPpF34wBDdRrEdeNVdlGyLLMSQcmBRcqxnw7KAktgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797254086;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=dm7+UhnVRGV36kexsDCKOPVZpuVV2ARS4HdUqM0oTQQ=;
	b=lVXbpv8TBGRzlO3NljcHy1fpa18FiOrZj3nOD2SFgb2EkO01UmkGyLN8pXC8/1KXggV8
	 W6ieC7GqGbH4mokR+Yai/V0WSZ3Eh+jHTM/k7EiLB6/s2PqmLuC3hHch6oWxm4ZArGZrx
	 4+2ghxSQZrInaSQhsgwSs+1uVgNsC9zjYF6TS6OOK4IQ0BSv50e8SxBdtrdYRDxvQtXe8
	 +SJri6jKk57fjYjwfr1sGgdwVWt8J8j3ZB6GWQpiCeH5anERtShp46v15IhURiwnTXLGE
	 clcOZghTsC4O7fowRioGYLNvVM6F36gVGhMIyLs8NO8MzCZTvjPQ5gMqwZbluzHGnvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=auhod76l;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 06451606A31D
	for <iommu@lists.linux.dev>; Mon, 14 Dec 2026 13:14:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06451606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=auhod76l
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id B1719143D;
	Mon, 14 Dec 2026 05:14:41 -0800 (PST)
Received: from [10.57.36.41] (unknown [10.57.36.41])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id A7D9D3F632;
	Mon, 14 Dec 2026 05:14:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797254084; bh=v3m6TAs4g3AlRCT39DFW/R6M1cDDBGxjDX1+FpX+Vhk=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=auhod76lsrND90pmFsuZFwpnkNsodbBqAx+tM94HBOE5g4YtDzgdaL9VAOsjyT9I2
	 o3v1H7hB3AORX7oKZzEZMAa4SMt03S53goA0w80p0PEKObEkTVwRUrMXmBzFEd/BGb
	 CiHuq0cjaPsJhfxn2VWYH4DDGbspdpE8KOuyxh5E=
Message-ID: <03649a18-bd3d-4055-8552-d6d47a3b4337@arm.com>
Date: Mon, 14 Dec 2026 13:14:39 +0000
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH] iommu/exynos: Handle PAGE faults on v1-v3 SysMMUs
 without fault handlers
To: Young-Jun Hong <nirvanahyj@gmail.com>
Cc: Young-Jun Hong <nirvanah@nirvanahyj.com>,
 Marek Szyprowski <m.szyprowski@samsung.com>,
 "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
 Krzysztof Kozlowski <krzk@kernel.org>,
 Peter Griffin <peter.griffin@linaro.org>,
 Alim Akhtar <alim.akhtar@samsung.com>, iommu@lists.linux.dev,
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261212035537.4056442-1-nirvanahyj@gmail.com_quarantine>
From: Robin Murphy <robin.murphy@arm.com>
Content-Language: en-GB
In-Reply-To: <20261212035537.4056442-1-nirvanahyj@gmail.com_quarantine>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 2026-12-12 3:55 am, Young-Jun Hong wrote:
> From: Young-Jun Hong <nirvanah@nirvanahyj.com>
> 
> Several Exynos media and graphics drivers use SysMMUs without
> installing an IOMMU fault handler. On v1-v3 SysMMUs, a PAGE fault from
> such a device currently escalates into a system-wide panic.

Why not just remove the panic()? Most other IOMMU drivers log that an 
unexpected fault occurred and move on with their lives; maybe the client 
device/driver will now be unhappy, but in tersm of protecting the rest 
of the system, the IOMMU has merely done its job. Does the SysMMU 
hardware lack the ability to simply abort the client transaction?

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

IIRC pagetables may be shared between multiple SysMMU instances, so how 
would this work for a write fault on a read-only page that someone else 
is still legitimately reading?

Thanks,
Robin.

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
> ---
> RFC questions:
> 
> 1. Is avoiding a board-wide panic for PAGE faults on handler-less
>     v1-v3 SysMMUs an acceptable direction, or should such faults remain
>     fatal?
> 
> 2. Would it be preferable to require individual drivers to install
>     fault handlers instead of providing a generic fallback in the
>     Exynos IOMMU driver?
> 
> 3. The fallback uses a shared scratch page. Data written by one bus
>     master could later be read by another bus master. Is this acceptable,
>     or would a different recovery mechanism be preferred?
> 
> 4. If the overall approach is not acceptable, what alternative would
>     be preferred for systems that still use devices without fault
>     handlers?
> 
>   drivers/iommu/exynos-iommu.c | 113 +++++++++++++++++++++++++++++++++--
>   1 file changed, 107 insertions(+), 6 deletions(-)
> 
> diff --git a/drivers/iommu/exynos-iommu.c b/drivers/iommu/exynos-iommu.c
> index 0d2e2a7986bb..93078c6f58de 100644
> --- a/drivers/iommu/exynos-iommu.c
> +++ b/drivers/iommu/exynos-iommu.c
> @@ -579,19 +579,87 @@ static void show_fault_information(struct sysmmu_drvdata *data,
>   	}
>   }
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
>   static irqreturn_t exynos_sysmmu_irq(int irq, void *dev_id)
>   {
>   	struct sysmmu_drvdata *data = dev_id;
>   	unsigned int itype;
>   	struct sysmmu_fault fault;
>   	int ret = -ENOSYS;
> +	u32 status, clear;
>   
>   	WARN_ON(!data->active);
>   
>   	spin_lock(&data->lock);
>   	clk_enable(data->clk_master);
>   
> -	itype = __ffs(readl(SYSMMU_REG(data, int_status)));
> +	status = readl(SYSMMU_REG(data, int_status));
> +	itype = __ffs(status);
> +	clear = 1 << itype;
>   	ret = data->variant->get_fault_info(data, itype, &fault);
>   	if (ret) {
>   		dev_err(data->sysmmu, "Unhandled interrupt bit %u\n", itype);
> @@ -602,12 +670,28 @@ static irqreturn_t exynos_sysmmu_irq(int irq, void *dev_id)
>   	if (data->domain) {
>   		ret = report_iommu_fault(&data->domain->domain, data->master,
>   					 fault.addr, fault.type);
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
>   	}
>   	if (ret)
>   		panic("Unrecoverable System MMU Fault!");
>   
>   out:
> -	writel(1 << itype, SYSMMU_REG(data, int_clear));
> +	writel(clear, SYSMMU_REG(data, int_clear));
>   
>   	/* SysMMU is in blocked state when interrupt occurred */
>   	sysmmu_unblock(data);
> @@ -1209,7 +1293,7 @@ static int lv2set_page(sysmmu_pte_t *pent, phys_addr_t paddr, size_t size,
>   		       int prot, short *pgcnt)
>   {
>   	if (size == SPAGE_SIZE) {
> -		if (WARN_ON(!lv2ent_fault(pent)))
> +		if (WARN_ON(!lv2ent_fault(pent) && !lv2ent_scratch(pent)))
>   			return -EADDRINUSE;
>   
>   		exynos_iommu_set_pte(pent, mk_lv2ent_spage(paddr, prot));
> @@ -1222,7 +1306,7 @@ static int lv2set_page(sysmmu_pte_t *pent, phys_addr_t paddr, size_t size,
>   					sizeof(*pent) * SPAGES_PER_LPAGE,
>   					DMA_TO_DEVICE);
>   		for (i = 0; i < SPAGES_PER_LPAGE; i++, pent++) {
> -			if (WARN_ON(!lv2ent_fault(pent))) {
> +			if (WARN_ON(!lv2ent_fault(pent) && !lv2ent_scratch(pent))) {
>   				if (i > 0)
>   					memset(pent - i, 0, sizeof(*pent) * i);
>   				return -EADDRINUSE;
> @@ -1274,6 +1358,8 @@ static int exynos_iommu_map(struct iommu_domain *iommu_domain,
>   	sysmmu_iova_t iova = (sysmmu_iova_t)l_iova;
>   	unsigned long flags;
>   	int ret = -ENOMEM;
> +	bool had_scratch = false;
> +	size_t off;
>   
>   	BUG_ON(domain->pgtable == NULL);
>   	prot &= SYSMMU_SUPPORTED_PROT_BITS;
> @@ -1283,6 +1369,9 @@ static int exynos_iommu_map(struct iommu_domain *iommu_domain,
>   	entry = section_entry(domain->pgtable, iova);
>   
>   	if (size == SECT_SIZE) {
> +		if (lv1ent_page(entry))
> +			for (off = 0; off < NUM_LV2ENTRIES; off++)
> +				had_scratch |= lv2ent_scratch(page_entry(entry, 0) + off);
>   		ret = lv1set_section(domain, entry, iova, paddr, prot,
>   				     &domain->lv2entcnt[lv1ent_offset(iova)]);
>   	} else {
> @@ -1291,11 +1380,14 @@ static int exynos_iommu_map(struct iommu_domain *iommu_domain,
>   		pent = alloc_lv2entry(domain, entry, iova,
>   				      &domain->lv2entcnt[lv1ent_offset(iova)]);
>   
> -		if (IS_ERR(pent))
> +		if (IS_ERR(pent)) {
>   			ret = PTR_ERR(pent);
> -		else
> +		} else {
> +			for (off = 0; off < size / SPAGE_SIZE; off++)
> +				had_scratch |= lv2ent_scratch(pent + off);
>   			ret = lv2set_page(pent, paddr, size, prot,
>   				       &domain->lv2entcnt[lv1ent_offset(iova)]);
> +		}
>   	}
>   
>   	if (ret)
> @@ -1304,6 +1396,11 @@ static int exynos_iommu_map(struct iommu_domain *iommu_domain,
>   	else
>   		*mapped = size;
>   
> +	/* scratch entries replaced: drop their cached translations */
> +	if (!ret && had_scratch)
> +		for (off = 0; off < size; off += SPAGE_SIZE)
> +			exynos_iommu_tlb_invalidate_entry(domain, iova + off, SPAGE_SIZE);
> +
>   	spin_unlock_irqrestore(&domain->pgtablelock, flags);
>   
>   	return ret;
> @@ -1546,6 +1643,10 @@ static int __init exynos_iommu_init(void)
>   		goto err_zero_lv2;
>   	}
>   
> +	scratch_page = (void *)get_zeroed_page(GFP_KERNEL);
> +	if (scratch_page)
> +		scratch_page_phys = virt_to_phys(scratch_page);
> +
>   	ret = platform_driver_register(&exynos_sysmmu_driver);
>   	if (ret) {
>   		pr_err("%s: Failed to register driver\n", __func__);

