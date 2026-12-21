Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797895886;
	b=klho6bC0QKzyybIsvHpmrMhlAouvIdGBJuaxvBXm+kdQdrvL+NpqvZjA2pIfgyinmjmu
	 O0jl9+reFQrTqyGSs547Qm4hyp6IiS5k9lpGgfGbIfcEyO9TLpHlrOXaKu0HxdSTX2nPg
	 Er5tn/0ohSoAZi/xJPkSJo6ma+TCJQY8RC5SZS4EeWX+lE5mnDnVsL6OKLjfG7lKpPsQN
	 3KwTpzN7mAt/OpJikYHa0ezi8sYar9f6eD5eXYr9QZVUULHrrQt6Q0KuP1vc1KhQ3Gr+2
	 bfCHcSInDa4TkdB/iJq/yN8diFnY3RKzFaw4c5YuSxoJ5pbh4Yir7wAjTtnOtlgLjrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797895886;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ohcQWEnNBSnXnvTfp6yZ7b7x94ipNagjpYDjeilVXZc=;
	b=n1XXQ/pwou4gTjiDv1T6+D8Fh/Mx3eSvEH2iiFM66Dx455KDDS8fBnWMOfzFMa/A/F76
	 rvHNhU0isVZL07hxi1ZZPXbVm3mI0XGe0uF1mc0hfNPD2i2x0DwvDaij5Ccg8pZf7DXQz
	 abDLE3sWFEiILKwLyw+z7mXcyBD52JJF84YZuj4Kyazk23sMiolDPPDSdqa4oTE+3aZU3
	 uWCjQgWOiLIFutExvKi2S5A069pCQevZRjar84ZhFtRVMPAkcsmpDCqsux1NAl62gMU5D
	 B560+3Zgu33qTSoIAIaYtGJv2TuEnxLoyH4pQcgB4jKDPUASoX5PcsUAHI1/LCctZwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VttGRtF4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67783606A31A;
	Mon, 21 Dec 2026 23:31:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VttGRtF4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 980A91F00AFA;
	Mon, 21 Dec 2026 23:31:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797895886;
	bh=ohcQWEnNBSnXnvTfp6yZ7b7x94ipNagjpYDjeilVXZc=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=VttGRtF4t5VxfcbGfDilZsfFXKAy481ZbtIwO+g2M6Fg9UB411vYXLd2Cb8cyJRVs
	 2jQ6bHRTGF0eqYu+XCp96Kegnre7EFdzMBAwTEYiQ1MWKPwQn2wljmmVvPCRqNaBQ1
	 BDUNWdLF4wP9PlHSNF5cMZ22laT/uNFj5YpJpLfXqHwOZaKjJ3bIyIsvrgBjQyb9r5
	 q8LeOll8HAlsoZ7M2DIXa7Qpis9dPhw6Q3eNVXvuWVjdt6SXOcFCZv0J/Ck2dly1rE
	 GUgQUqHZ9rkfJKoTu7Q9/Rmoq6bzjjv0O1IX8fmxJsEVsHsHloCLCh6Ozatl7eP7DW
	 L3J3aIaFOo4Lw==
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
Subject: Re: [PATCH v9 04/18] iommupt: Implement
 preserve/unpreserve/restore callbacks
From: Pasha Tatashin <tatashin@kernel.org>
To: Samiullah Khawaja <skhawaja@google.com>
Cc: Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>, 
 Lu Baolu <baolu.lu@linux.intel.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
 David Woodhouse <dwmw2@infradead.org>, Ankit Soni <Ankit.Soni@amd.com>, 
 Pranjal Shrivastava <praan@google.com>, Robin Murphy <robin.murphy@arm.com>, 
 Kevin Tian <kevin.tian@intel.com>, Alex Williamson <alex@shazbot.org>, 
 Shuah Khan <shuah@kernel.org>, iommu@lists.linux.dev, 
 linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
 Pratyush Yadav <pratyush@kernel.org>, 
 Pasha Tatashin <pasha.tatashin@soleen.com>, 
 David Matlack <dmatlack@google.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Vipin Sharma <vipinsh@google.com>, Nicolin Chen <nicolinc@nvidia.com>, 
 John Starks <dev@jstarks.net>, Pasha Tatashin <tatashin@kernel.org>
In-Reply-To: <20261214011648.1324877-5-skhawaja@google.com>
References: <20261214011648.1324877-1-skhawaja@google.com>
 <20261214011648.1324877-5-skhawaja@google.com>
Date: Mon, 21 Dec 2026 18:31:14 -0500
Message-Id: <179789587493.2593083.8173300559106946400.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=11905; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=N9K5sYtHNSFaYjqVRbm2PhGB9W4Fl2wO4z0outOXsyw=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrKbbG3vUfvXw/5xSe1Y/OwIIWE+41Jaqlgkp6c
 jPSlGy75IiJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCaym2xgAKCRC7dyhM23N6
 3jlvEACdozJGeG5Vb5ad+Y4o347ez1TEgE3w+vqUHsk4iIR2aTeIOZ1EqVILxURXaB0HqzNFAt1
 scfLgDXEDW/jQuK0As65ZCVKoha9N6/fOPGpV/CBDvpk9ITl1N/3vLC/JHV8aUFKI/exbjR4R7I
 vC4CEbhed9heydPR89nL8FnQ60Vo/PVoP4LeeKFjxIpqxP6ff3S1fGq5vOLT93TumbDKQ8v2cbO
 VhwrNxl88HaNiFgDJ6+8KPkoV9V8miRjy7I9fqLTkux35gCyFV2ieNdVMarcAaOiqgzd5kUmmQg
 nkX9l8IqjIjgDu9f2yr3Yj9uAbnHZy6DS+hnu3N9ntR8LJEY/zbHVbjPaCamKdaQdM+ZMD0zTRj
 VW7DZFElJfSqTmWlkNYxMwUpHfqY3k7dulAQGvOv4oWpaDStdCg35K4YLNc+HvGF3M5Qcz+x1Lu
 uJANSrdLMG9dNxprqlsSQC/9Ughi1/C1k0K/Qp4BgFPz8oy3BdIwtsdv5G+YLHPsi9PdCcwKNec
 WtulbDHMv4avNMlvesJlupac3hnWcFod0SNIZMPLRhMFFpYavCN0tndYAoG7GSMKQNFoEuLDfRx
 MoQvrJPablvSVvpG252prrKMPOOnYrOseCBx4ltpFAbMCdlso+nX1KOUW0pMK1z/2oQwLhdDD5Y
 rTJ1yQf6QimogHQ==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569

> Add iommupt ops for preservation, unpreservation and restoration of iommu
> page tables for liveupdate. Use the existing page walker to preserve the
> ioptdesc of the top_table and the lower tables.
> 
> Preserve top_level, VASZ and FEAT Sign Extended to restore the domain in
> the next kernel. On restore, the domain has only the preserved features
> enabled and all the other features are zeroed. This is ok since the
> restored domain is made immutable and can only be freed. A kunit test is
> added to verify that the IOMMU domain free can be done with trimmed
> features.
> 
> Signed-off-by: Samiullah Khawaja <skhawaja@google.com>
> Reviewed-by: Lu Baolu <baolu.lu@linux.intel.com>
> Reviewed-by: Ankit Soni <Ankit.Soni@amd.com>
> Reviewed-by: Pranjal Shrivastava <praan@google.com>
> ---
>  drivers/iommu/generic_pt/iommu_pt.h       | 155 ++++++++++++++++++++++
>  drivers/iommu/generic_pt/kunit_iommu_pt.h |  33 +++++
>  include/linux/generic_pt/iommu.h          |  30 +++++
>  3 files changed, 218 insertions(+)
>
> diff --git a/drivers/iommu/generic_pt/iommu_pt.h b/drivers/iommu/generic_pt/iommu_pt.h
> index 566cae4bc217..145e8521b564 100644
> --- a/drivers/iommu/generic_pt/iommu_pt.h
> +++ b/drivers/iommu/generic_pt/iommu_pt.h
> @@ -16,6 +16,7 @@
>  #include "../iommu-pages.h"
>  #include <linux/cleanup.h>
>  #include <linux/dma-mapping.h>
> +#include <linux/iommu-liveupdate.h>
>  
>  enum {
>  	SW_BIT_CACHE_FLUSH_DONE = 0,
> @@ -996,6 +997,155 @@ static int NS(map_range)(struct pt_iommu *iommu_table, dma_addr_t iova,
>  	return ret;
>  }
>  
> +#ifdef CONFIG_IOMMU_LIVEUPDATE
> +static void NS(unpreserve)(struct pt_iommu *iommu_table, struct iommu_domain_ser *ser)

ser is not used, right?

> +{
> +	struct pt_common *common = common_from_iommu(iommu_table);
> +	struct pt_range range = pt_all_range(common);
> +	struct pt_iommu_collect_args collect = {
> +		.pending.free_list = IOMMU_PAGES_LIST_INIT(
> +			collect.pending.free_list),
> +	};
> +
> +	iommu_pages_list_add(&collect.pending.free_list, range.top_table);
> +
> +	/*
> +	 * pt_walk_range() will never fail as check_mapped is not set in the
> +	 * collect args.
> +	 */
> +	pt_walk_range(&range, __collect_tables, &collect);
> +
> +	iommu_unpreserve_pages_list(&collect.pending.free_list);
> +}
> +
> +static int NS(preserve)(struct pt_iommu *iommu_table, struct iommu_domain_ser *ser)
> +{
> +	struct pt_common *common = common_from_iommu(iommu_table);
> +	struct pt_range range = pt_all_range(common);
> +	struct pt_iommu_collect_args collect = {
> +		.pending.free_list = IOMMU_PAGES_LIST_INIT(
> +			collect.pending.free_list),
> +	};
> +	int ret;
> +
> +	iommu_pages_list_add(&collect.pending.free_list, range.top_table);
> +
> +	/*
> +	 * pt_walk_range() will never fail as check_mapped is not set in the
> +	 * collect args.
> +	 */
> +	pt_walk_range(&range, __collect_tables, &collect);
> +
> +	ret = iommu_preserve_pages_list(&collect.pending.free_list);
> +	if (ret)
> +		return ret;
> +
> +	ser->top_table_phys = virt_to_phys(range.top_table);
> +	ser->top_level = range.top_level;
> +
> +	/*
> +	 * VASZ and SIGN_EXTEND will be needed in next kernel for collector page
> +	 * table walk to restore and free pages.
> +	 *
> +	 * Use the max_vasz_lg2 from range, as that is the current one if
> +	 * DYNAMIC_TOP is supported.
> +	 */
> +	ser->max_vasz_lg2 = range.max_vasz_lg2;
> +	ser->sign_extend = pt_feature(common, PT_FEAT_SIGN_EXTEND);
> +
> +	return 0;
> +}

Can we uify some of this code with NS(deinit)? Perhaps a small helper?

> +
> +static int __restore_tables(struct pt_range *range, void *arg,
> +			    unsigned int level, struct pt_table_p *table)
> +{
> +	struct pt_state pts = pt_init(range, level, table);
> +	int ret;
> +
> +	if (!pt_can_have_table(&pts))
> +		return 0;
> +
> +	for_each_pt_level_entry(&pts) {
> +		if (pts.type == PT_ENTRY_TABLE) {
> +			iommu_restore_pages(virt_to_phys(pts.table_lower));
> +
> +			/*
> +			 * pt_descend can only fail if pts.table_lower is not
> +			 * init. So the if statement below is dead code.
> +			 */
> +			ret = pt_descend(&pts, arg, __restore_tables);
> +			if (ret)
> +				return ret;

I got the following from an AI agent. It sounds plausible, but I have 
not manually checked it. Please verify whether we can remove the return 
and replace it with PT_WARN_ON():

Since NS(restore) cannot unwind once it frees the old top table and
calls pt_top_set() (returning an error would make the caller's
iommu_domain_free() put unrestored folios), let's just drop the dead
error return and use PT_WARN_ON(pt_descend(...)) (or leave the walk
unchecked like NS(preserve)/NS(deinit)) and return 0 from NS(restore).


> +		}
> +	}
> +
> +	return 0;
> +}
> +
> +static void NS(deinit)(struct pt_iommu *iommu_table);
> +static const struct pt_iommu_ops NS(ops_immutable) = {
> +	.deinit = NS(deinit),
> +};
> +
> +static int NS(restore)(struct pt_iommu *iommu_table, struct iommu_domain_ser *ser)
> +{
> +	struct pt_common *common = common_from_iommu(iommu_table);
> +	struct pt_range range;
> +
> +	if (ser->max_vasz_lg2 > common->max_vasz_lg2 ||
> +	    ser->top_level > PT_MAX_TOP_LEVEL)
> +		return -EINVAL;
> +
> +	/*
> +	 * Override the max_vasz_lg2 here to the one calculated using top_range
> +	 * in previous kernel. This makes sure that any later page walks use the
> +	 * clamped max_vasz_lg2 instead of using the full hardware maximum
> +	 * max_vasz_lg2.
> +	 */
> +	common->max_vasz_lg2 = ser->max_vasz_lg2;
> +
> +	/*
> +	 * Restored page tables are strictly transient and only permitted to be
> +	 * destroyed via deinit() op. Because we only preserve user-assigned
> +	 * devices utilizing pass-through frameworks (VFIO / IOMMUFD), any
> +	 * concurrent or subsequent map/unmap operations on a restored domain
> +	 * are explicitly blocked at the subsystem boundary (e.g., via IOAS
> +	 * immutability).
> +	 */
> +	iommu_table->ops = &NS(ops_immutable);
> +
> +	/*
> +	 * It is safe to override this here since this domain is immutable and
> +	 * can only be freed. This also means that for non-coherent pages DMA
> +	 * mappings will not be created using the DMA API.
> +	 *
> +	 * Note that the FMT specific bits are not cleared as they might be
> +	 * set/preserved/restored by the driver to handle special cases that are
> +	 * required for page walks.
> +	 */
> +	common->features &= ~GENMASK(PT_FEAT_FMT_START - 1, 0);
> +	if (ser->sign_extend)
> +		common->features |= BIT(PT_FEAT_SIGN_EXTEND);
> +
> +	range = pt_all_range(common);
> +	iommu_restore_pages(ser->top_table_phys);
> +
> +	/*
> +	 * The old top_table can be freed here as it is not used for any IOMMU
> +	 * mappings yet, because the restore happens during device probe.
> +	 */
> +	iommu_pages_free_incoherent(range.top_table,
> +				    iommu_table->iommu_device);
> +
> +	/* Set the restored top table */
> +	pt_top_set(common, phys_to_virt(ser->top_table_phys), ser->top_level);
> +
> +	/* Restore all pages*/

missing space before '*/'

> +	range = pt_all_range(common);
> +	return pt_walk_range(&range, __restore_tables, NULL);
> +}
> +#endif
> +
>  struct pt_unmap_args {
>  	struct iommupt_pending_gather pending;
>  	pt_vaddr_t unmapped;
> @@ -1179,6 +1329,11 @@ static const struct pt_iommu_ops NS(ops) = {
>  #endif
>  	.get_info = NS(get_info),
>  	.deinit = NS(deinit),
> +#ifdef CONFIG_IOMMU_LIVEUPDATE
> +	.preserve = NS(preserve),
> +	.unpreserve = NS(unpreserve),
> +	.restore = NS(restore),
> +#endif
>  };
>  
>  static int pt_init_common(struct pt_common *common)
> diff --git a/drivers/iommu/generic_pt/kunit_iommu_pt.h b/drivers/iommu/generic_pt/kunit_iommu_pt.h
> index 15db294c8754..75aa48277bcc 100644
> --- a/drivers/iommu/generic_pt/kunit_iommu_pt.h
> +++ b/drivers/iommu/generic_pt/kunit_iommu_pt.h
> @@ -457,6 +457,38 @@ static void test_unmap_hole(struct kunit *test)
>  	KUNIT_EXPECT_EQ(test, gather.end, 0);
>  }
>  
> +static void test_restore_free(struct kunit *test)
> +{
> +	struct kunit_iommu_priv *priv = test->priv;
> +	struct pt_range top_range = pt_top_range(priv->common);
> +	u64 start = 0x3fe400ULL << 12;
> +	u64 end = 0x4c0600ULL << 12;
> +	pt_vaddr_t len = end - start;
> +
> +	if (top_range.last_va <= start || sizeof(unsigned long) == 4)
> +		kunit_skip(test, "range is too small");
> +	if ((priv->safe_pgsize_bitmap & GENMASK(30, 21)) != (BIT(30) | BIT(21)))
> +		kunit_skip(test, "incompatible psize");
> +
> +	/* Map a large mixed range to populate multiple levels of page tables */
> +	do_map(test, start, start, len);
> +
> +	/*
> +	 * Simulate a restored state by clearing all generic features except
> +	 * SIGN_EXTEND and DMA_INCOHERENT, and keeping the format specific
> +	 * features as restore() does. This verifies that the generic page table
> +	 * free walker can correctly tear down a populated domain when other
> +	 * features are zeroed. Also set max_vasz_lg2 as done by the actual
> +	 * restore() function.
> +	 */
> +	priv->common->features &= ~GENMASK(PT_FEAT_FMT_START - 1, 0) |
> +				  BIT(PT_FEAT_SIGN_EXTEND) |
> +				  BIT(PT_FEAT_DMA_INCOHERENT);
> +	priv->common->max_vasz_lg2 = top_range.max_vasz_lg2;
> +
> +	/* The domain will be freed when the test exits. */
> +}
> +
>  static struct kunit_case iommu_test_cases[] = {
>  	KUNIT_CASE_FMT(test_increase_level),
>  	KUNIT_CASE_FMT(test_map_simple),
> @@ -466,6 +498,7 @@ static struct kunit_case iommu_test_cases[] = {
>  	KUNIT_CASE_FMT(test_pgsize_boundary),
>  	KUNIT_CASE_FMT(test_mixed),
>  	KUNIT_CASE_FMT(test_unmap_hole),
> +	KUNIT_CASE_FMT(test_restore_free),
>  	{},
>  };
>  
> diff --git a/include/linux/generic_pt/iommu.h b/include/linux/generic_pt/iommu.h
> index 13ebb72a67de..617fb9af6bef 100644
> --- a/include/linux/generic_pt/iommu.h
> +++ b/include/linux/generic_pt/iommu.h
> @@ -13,6 +13,7 @@ struct iommu_iotlb_gather;
>  struct pt_iommu_ops;
>  struct pt_iommu_driver_ops;
>  struct iommu_dirty_bitmap;
> +struct iommu_domain_ser;
>  
>  /**
>   * DOC: IOMMU Radix Page Table
> @@ -166,6 +167,35 @@ struct pt_iommu_ops {
>  	 * table from all HW access and all caches.
>  	 */
>  	void (*deinit)(struct pt_iommu *iommu_table);
> +
> +	/**
> +	 * @preserve: Preserve the iommu page table for liveupdate
> +	 * @iommu_table: Table to preserve
> +	 * @ser: Serialization struct to fill with preserved state
> +	 *
> +	 * Preserve iommu page table and the relevant state for liveupdate. The
> +	 * caller must make sure that the page table is not updated during and
> +	 * after preservation.
> +	 */
> +	int (*preserve)(struct pt_iommu *iommu_table, struct iommu_domain_ser *ser);
> +
> +	/**
> +	 * @unpreserve: Unpreserve the iommu page table
> +	 * @iommu_table: Table to unpreserve
> +	 * @ser: Serialization struct that contains preserved state
> +	 */
> +	void (*unpreserve)(struct pt_iommu *iommu_table, struct iommu_domain_ser *ser);
> +
> +	/**
> +	 * @restore: Restore the iommu page table after liveupdate
> +	 * @iommu_table: Table to restore the state into
> +	 * @ser: Serialization struct that contains preserved state
> +	 *
> +	 * The iommu_table is back filled with the restored state that was
> +	 * preserved in the serialization struct.
> +	 */

Please also note here that on success @iommu_table is immutable and can 
only be torn down via deinit() (all other ops, including 
map_range/unmap_range, are set to NULL), and that invalid metadata in 
@ser returns -EINVAL while failing to restore a preserved page panics.

> +	int (*restore)(struct pt_iommu *iommu_table, struct iommu_domain_ser *ser);
> +
>  };

Also a stray blank line before '};' :-)

-- 
Pasha

