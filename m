Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797895884;
	b=o1xchfWDqcbGM1HIdt8oEfmSS1c9ZZMAki+aL1Svi9katRB5kbjGX+ddVnySaUrtwGE2
	 dhBgCkHIL+lr/cINgHCwidr7/0/e/DRLgd/qN6HvF4JGCEstbgEeEkiBhdb31TsYXMx82
	 PqSdVoc70f0sPL+d+oXnhKm1FEdgHOaaltBtYyf/Uu4roVj7LicIXkR+70LE87JPkijX8
	 KOmME2PjEZXw6syKyc+wxMKbWD1HbIJ0DmwApPnIl1Vnb30dNKdLh0rXfeF+qnampbxnh
	 3WL4glW6/OqYOw06EnrKRNQrkNFwzLKOo1S7GYpfgMX8jHvuqyQ5/40rLFxRrHuON+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797895884;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=YFQ7BNbK7LwUNNfHi7JcTwavXwwhlr6FZIEhPr9HvWY=;
	b=pnnM48XDVQzy/C5+2vWUTD1flVuCKFzDGTu8JbsDu9vAuCZdNEA2eo/gx+9L+Lr5hDDA
	 8yzDIxHrWHB77LZdohBv+D2OIA+QEYCI2yw5E9kWzPuqaVBHe1Mnufp4l31AXTn5RHkR1
	 xYJ3CDI9+MQKvx6wXa21+4v0/ZgwGTzHnG7ol8tGKl4WqOnnb3HKri18WYs8knr9s6vIo
	 7lroXWtpm/A1SxVCE6FroKXLM9FdBeXvcPOzftVc+OVSFywn89pLSPoYlRh1wI/bxnhcX
	 vrL9fQwHoRGuKIAtJ05ss0mY/tDqdO9IBrG5GTlmiJtBl2yQ5nr0w5x3QDzwBft89Hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AH7deerB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F169606A682;
	Mon, 21 Dec 2026 23:31:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AH7deerB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EC1DC1F008B3;
	Mon, 21 Dec 2026 23:31:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797895884;
	bh=YFQ7BNbK7LwUNNfHi7JcTwavXwwhlr6FZIEhPr9HvWY=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=AH7deerBzxwlVhiiDaFgZmWmbLTCKdNJQwDZ/sXSddVVlkyrE9GvMVJcM+aq7Ckit
	 0qRmgrsyKmJ5/IVZ5M/05STVXhMkjo9cDGprHvMtUNITuEog9ErwrL4O2DqpQ4adx+
	 4SNWYMzoM3ySl1Bzosy2Talhqq5kkx5EXdw1ZLMBzjFIMtEpIZHlAL5tx/hLwV/lCe
	 DGYVFP8VmNxHYikbhc/SNBRDHScIkLd5RK59l4xBWBwl70NEwCNhT+w45077W0yex1
	 je+XzsI7Zoiuah5qsLexQMXzZ7zjaQ/j3Vx4OZ9dWQYidKLfHvl8WxB4VqGfgGtLEl
	 52AX+uSsYmF1w==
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
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v9 03/18] iommu/pages: Add APIs to
 preserve/unpreserve/restore iommu pages
From: Pasha Tatashin <tatashin@kernel.org>
To: Samiullah Khawaja <skhawaja@google.com>
Cc: Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>, 
 Lu Baolu <baolu.lu@linux.intel.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
 David Woodhouse <dwmw2@infradead.org>, 
 Pranjal Shrivastava <praan@google.com>, Ankit Soni <Ankit.Soni@amd.com>, 
 Robin Murphy <robin.murphy@arm.com>, Kevin Tian <kevin.tian@intel.com>, 
 Alex Williamson <alex@shazbot.org>, Shuah Khan <shuah@kernel.org>, 
 iommu@lists.linux.dev, linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
 Pratyush Yadav <pratyush@kernel.org>, 
 Pasha Tatashin <pasha.tatashin@soleen.com>, 
 David Matlack <dmatlack@google.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Vipin Sharma <vipinsh@google.com>, Nicolin Chen <nicolinc@nvidia.com>, 
 John Starks <dev@jstarks.net>, Pasha Tatashin <tatashin@kernel.org>
In-Reply-To: <20261214011648.1324877-4-skhawaja@google.com>
References: <20261214011648.1324877-1-skhawaja@google.com>
 <20261214011648.1324877-4-skhawaja@google.com>
Date: Mon, 21 Dec 2026 18:31:14 -0500
Message-Id: <179789587493.2593083.18078842129485239649.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=4785; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=/wpaWZNc5o1++jHj1hborkVgyW48IMy4ZFBw8jUPXxk=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrKbbGtxVTTPGkNC1X+YRYHYbzWgfbZUuOZIift
 mDxSxXJ7gmJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCaym2xgAKCRC7dyhM23N6
 3o1tEACM23vKAUzX4ZnodfeaP2PLyb/Ek2oRrCqcHCSu4L9IPdFrfBVEBceLDMEs23TAFzkjKRe
 gWJI4vCvboWt5r8N1gYL80VxphHyu6tOKwsaljA0KKQin63YXzW9AVeXY40Z+WQc0YPaw1/z8o1
 rHw0H3amAX+8m7unuhs7NlIaFmlkTsK0BKjCXLD/Ce6G8J+gXffw9TREpP/eGZgoN7buph/MEf0
 NH/lk1DpWLtG3QwWrQlbq2jZDgzYbTxCEPQd5FpClkXhjMAqx6Nh2mqQpvd/7acm+KvDLynMyr2
 hTt+9ozbxLLm9KeGkv17Jjod1llLHbNKSuPY3H9gL2J5M7fuGyWkYQ4Xud42dvmUuNgoB3Uw1wM
 8QwCRxFI2SFaClkAn7SV0JIYfd63bYpdyF/a6MVoLZsTFvgVb8ALV9m/c5qif6X3XWAsTn/Ol9Q
 CvbN8T2gXj3hnis/j1xUIZ+8yY7QSNee3MYNL21gd/RvhtYj4xEopzp4si8vzJWWTeSQgiknqEb
 T/dLuMYkz1JlRagcA4ZpcjRo9jzASRDfErpwSWaHxMGIgj0UbTJ4QdnIdcMZgLAaU4CChYttOQ2
 zJme0GtIYNS2Y+1mDtB9QRx3JGeV97vsuB642ql3GWcTzvmOW/KLofJP8HPfz5D5tPJytpFKw1c
 AsmPADzKrgYHyVQ==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569

> IOMMU pages are allocated/freed using APIs using struct ioptdesc. For
> the proper preservation and restoration of ioptdesc add helper
> functions.
> 
> Signed-off-by: Samiullah Khawaja <skhawaja@google.com>
> Reviewed-by: Pranjal Shrivastava <praan@google.com>
> Reviewed-by: Lu Baolu <baolu.lu@linux.intel.com>
> Reviewed-by: Ankit Soni <Ankit.Soni@amd.com>
> ---
>  drivers/iommu/iommu-pages.c | 109 ++++++++++++++++++++++++++++++++++--
>  drivers/iommu/iommu-pages.h |  30 ++++++++++
>  2 files changed, 135 insertions(+), 4 deletions(-)
>
> diff --git a/drivers/iommu/iommu-pages.c b/drivers/iommu/iommu-pages.c
> index 3bab175d8557..0aa18c771baa 100644
> --- a/drivers/iommu/iommu-pages.c
> +++ b/drivers/iommu/iommu-pages.c
> @@ -6,6 +6,7 @@
>  #include "iommu-pages.h"
>  #include <linux/dma-mapping.h>
>  #include <linux/gfp.h>
> +#include <linux/kexec_handover.h>
>  #include <linux/mm.h>
>  
>  #define IOPTDESC_MATCH(pg_elm, elm)                    \
> @@ -28,6 +29,13 @@ static inline size_t ioptdesc_mem_size(struct ioptdesc *desc)
>  	return 1UL << (folio_order(ioptdesc_folio(desc)) + PAGE_SHIFT);
>  }
>  
> +static inline void iommu_folio_update_stats(struct folio *folio,
> +					    unsigned long nr_pages)

Use long nr_pages, as that is what mod_node_page_state() takes./

> +{
> +	mod_node_page_state(folio_pgdat(folio), NR_IOMMU_PAGES, nr_pages);
> +	lruvec_stat_mod_folio(folio, NR_SECONDARY_PAGETABLE, nr_pages);
> +}
> +
>  /**
>   * iommu_alloc_pages_node_sz - Allocate a zeroed page of a given size from
>   *                             specific NUMA node
> @@ -80,8 +88,7 @@ void *iommu_alloc_pages_node_sz(int nid, gfp_t gfp, size_t size)
>  	 * rather large, i.e. multiple gigabytes in size.
>  	 */
>  	pgcnt = 1UL << order;
> -	mod_node_page_state(folio_pgdat(folio), NR_IOMMU_PAGES, pgcnt);
> -	lruvec_stat_mod_folio(folio, NR_SECONDARY_PAGETABLE, pgcnt);
> +	iommu_folio_update_stats(folio, pgcnt);
>  
>  	return folio_address(folio);
>  }
> @@ -95,8 +102,7 @@ static void __iommu_free_desc(struct ioptdesc *iopt)
>  	if (IOMMU_PAGES_USE_DMA_API)
>  		WARN_ON_ONCE(iopt->incoherent);
>  
> -	mod_node_page_state(folio_pgdat(folio), NR_IOMMU_PAGES, -pgcnt);
> -	lruvec_stat_mod_folio(folio, NR_SECONDARY_PAGETABLE, -pgcnt);
> +	iommu_folio_update_stats(folio, -pgcnt);
>  	folio_put(folio);
>  }
>  
> @@ -131,6 +137,101 @@ void iommu_put_pages_list(struct iommu_pages_list *list)
>  }
>  EXPORT_SYMBOL_GPL(iommu_put_pages_list);
>  
> +#if IS_ENABLED(CONFIG_IOMMU_LIVEUPDATE)

Nit: #ifdef CONFIG_IOMMU_LIVEUPDATE ?

> +/**
> + * iommu_unpreserve_pages - Unpreserve pages that were preserved in KHO
> + * @virt: Virtual address of page to be unpreserved
> + */
> +void iommu_unpreserve_pages(void *virt)
> +{
> +	kho_unpreserve_folio(ioptdesc_folio(virt_to_ioptdesc(virt)));
> +}
> +EXPORT_SYMBOL_GPL(iommu_unpreserve_pages);
> +
> +/**
> + * iommu_preserve_pages - Preserve pages using KHO
> + * @virt: Virtual address of page to preserve
> + *
> + * Returns 0 on success, negative error on failure
> + */

For kernel-doc  please use: 'Return: '

> +int iommu_preserve_pages(void *virt)
> +{
> +	return kho_preserve_folio(ioptdesc_folio(virt_to_ioptdesc(virt)));
> +}
> +EXPORT_SYMBOL_GPL(iommu_preserve_pages);
> +
> +/**
> + * iommu_unpreserve_pages_list - Unpreserve a list of KHO preserved pages
> + * @list: List of pages to unpreserve
> + */
> +void iommu_unpreserve_pages_list(struct iommu_pages_list *list)
> +{
> +	struct ioptdesc *iopt;
> +
> +	list_for_each_entry(iopt, &list->pages, iopt_freelist_elm)
> +		kho_unpreserve_folio(ioptdesc_folio(iopt));
> +}
> +EXPORT_SYMBOL_GPL(iommu_unpreserve_pages_list);
> +
> +/**
> + * iommu_restore_pages - Restore pages that were preserved in KHO
> + * @phys: Physical address of page to restore
> + */
> +void iommu_restore_pages(u64 phys)
> +{
> +	struct ioptdesc *iopt;
> +	struct folio *folio;
> +	unsigned long pgcnt;
> +	unsigned int order;
> +
> +	folio = kho_restore_folio(phys);
> +	if (!folio)
> +		panic("Failed to restore preserved IOMMU page %llx\n", phys);

Take phys_addr_t phys (matching kho_restore_folio()) and print %pa (or %#llx).

> +
> +	iopt = folio_ioptdesc(folio);
> +
> +	/*
> +	 * For the restored pages incoherent is set to false as these are not
> +	 * mapped using the DMA_API. The remapping of these pages using DMA_API
> +	 * is not needed as these are not going to be written to by the new
> +	 * kernel.
> +	 */
> +	iopt->incoherent = false;
> +
> +	order = folio_order(folio);
> +	pgcnt = 1UL << order;
> +	iommu_folio_update_stats(folio, pgcnt);

iommu_folio_update_stats(folio, folio_nr_pages(folio));

-- 
Pasha

