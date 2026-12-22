Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797904191;
	b=YZo42RlLoxiWFi5WL2Re7f0CmbLq1pAylDVTsy5w9myFzkR2HcISLHP2kFQnoIwEfrsM
	 o0d6fWbX1z+fYrU0SoYkakOrZSb+jrena6uNNuvUrtrBSrOjwiVXtYBsNXKzBVCly4QcC
	 5rj0lRlFZ1TI54+E+MbFkXgsB2F756PwilT/t25q9yVx5LfuyPVDmK0Mxlp88XQ0EQW+7
	 mYFwCZQ85iklfOSuZicYAAsj4aRzWo1JczB+zFv4LjJIi5QULLZgZSjPg5Uw5Qk4QNGvs
	 k0dyx0TFn4K1vKkXvsR7QvEVr4fa6qoRFpgThU9Hc2gFtiU03Itp1b6sNBBIIS1uHJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797904191;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=ruLWPfkEdCXx4z9Ih5+bRblicPEHbD3Ef8Aq1MdgfoM=;
	b=cQspzbOq1eHBfNwp+XdzjwcjtExtne0RIZWMp/yKl2RrswwFv5JCm2hFRgIt/fPGmeVI
	 ZBPj+21P1Ki26hlFvVdUkZWvTOe3RW/EVmi8F4FymJZOmH6vcbZ99DyFPyYQ9XdHmOa/l
	 albzAkocOgRUHEhsZjrga9bUsSHKQ2NtAbbCcrk6bso6U4gEj+a3kS138rUQPwhhK7ARc
	 If3iph3uotRF2h3TvIqSVyxN157a7xiz16XZ2mF2RtNwO2n/JFgwpZDSqIb8wD70lQJgY
	 VvcvJukgaKKCgKhmIVO50yqyBLaBwnu2+F2wjqRuN+z2iUKCBZO4gelwxnmgzma7DUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a7AoJ4Rx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFA70606A68D;
	Tue, 22 Dec 2026 01:49:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a7AoJ4Rx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2947E1F000DD;
	Tue, 22 Dec 2026 01:49:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797904191;
	bh=ruLWPfkEdCXx4z9Ih5+bRblicPEHbD3Ef8Aq1MdgfoM=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=a7AoJ4RxbNgbGSZwtOAxhOnzaZmpgFo9XIPbeJa0qmPhSfgSBQn5IDVCOI48xZ8lv
	 +NF3hq4c90iQYl+7u2dAecRbwU8Wv7HdtUHe4LpaS9AEBR9WAMwH6Ja6S70GzIQYD4
	 BwRpgfhSZrSDSTceJCwV5+5kCgMpQ8W0ZbEqCqv6P2kzgb7Mns4NcbMTLcfwVxruSZ
	 8sNeNIx8ViL3a1tIflSEGDcX568RnkGtRLTWVjharrlNKsyKzFp6wK9sijaWTbkf7F
	 pCWEDAxXY3c/wNQxMePkZydcd51Yj6B04dQujWkeKpx24frgakw1SinOpmPPTg9kPQ
	 aYM+z4B0IYIWQ==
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
Subject: Re: [PATCH v9 16/18] iommufd: Persist iommu hardware pagetables
 for live update
From: Pasha Tatashin <tatashin@kernel.org>
To: Samiullah Khawaja <skhawaja@google.com>
Cc: Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>, 
 Lu Baolu <baolu.lu@linux.intel.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
 David Woodhouse <dwmw2@infradead.org>, YiFei Zhu <zhuyifei@google.com>, 
 Robin Murphy <robin.murphy@arm.com>, Kevin Tian <kevin.tian@intel.com>, 
 Alex Williamson <alex@shazbot.org>, Shuah Khan <shuah@kernel.org>, 
 iommu@lists.linux.dev, linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
 Pratyush Yadav <pratyush@kernel.org>, 
 Pasha Tatashin <pasha.tatashin@soleen.com>, 
 David Matlack <dmatlack@google.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Pranjal Shrivastava <praan@google.com>, Vipin Sharma <vipinsh@google.com>, 
 Ankit Soni <Ankit.Soni@amd.com>, Nicolin Chen <nicolinc@nvidia.com>, 
 John Starks <dev@jstarks.net>, Pasha Tatashin <tatashin@kernel.org>
In-Reply-To: <20261214011648.1324877-17-skhawaja@google.com>
References: <20261214011648.1324877-1-skhawaja@google.com>
 <20261214011648.1324877-17-skhawaja@google.com>
Date: Mon, 21 Dec 2026 20:49:44 -0500
Message-Id: <179790418428.2593083.16745962366628215809.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=21418; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=t7r2SE0Vfot64Bu+cdbsd37+gLsVYMyuKatvRvisZZI=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrKdc6/HKTRNEZ/k31FZ/06TVg96N6LBNHXxNLN
 l8u+6JH6miJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCaynXOgAKCRC7dyhM23N6
 3j3QD/9VeaInPza6TAsF9SBlXGkIVG7j6P97zE1Qmx8hP+l+M8ZkgIQJ6y8+pkPf3EkXP8eK2EM
 d83bO7By37p88hpwquKkXYuCEfb8er7cUjawFjbbD0+r+XzJxgDVf6k+7kHY3dZHXnUG+Seymva
 4EXgPJYDZ6q2VHeWFqXcPJcRQdacJ20GOdnHkznTySFKVtU2N5dzAKYEYNi4y/b9KXN32SbcFak
 wVIuk7mdq36+sDJrw1rPzmKccxT1dC8YF8bCw4CfKlNYBEO77FDchvAwaQvXHY4oDgX6EHPiYNK
 GPPyc4LJReMhEpOYRZH33xk4AOn9Cci4ovNYzp3TuuJqHBJ59G5WLuJKbTWuHmhxxvgB/uPLp+V
 GGkTUOe9pRROg7IpXBlq0BxCOWgxU779s/24kTG2eBHZ0YM10JLvW6qEWJe8DlgCQPKBSpOooUM
 +DTYyyzwHGwt7uAGLbQm7+n/I9+VUdJE+T1Y6E9z5mukiGi0XG5JECgIjL1VLG+bZPjJSKXDHqI
 tcYQM3yxu2vVepe160uwJAhWWs+JNOJ28kkRaLWWEcv+gdDTFdZR5aTyuy0Vy+js8aeqWNVU5f2
 M62ZejtHNv6OOKf6WoOlIZAFfJFrt5pH4vrXxudCkh3iwY5r9bDV8Y8kWVYyW8Vez1gt8ywww4P
 q3XY44vdWUtuxVw==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569

> Register iommufd with the LUO framework and implement the preserve and
> unpreserve ops to save marked HWPTs.
> 
> To make sure mappings do not change during preserved state, count the
> preserved domains of an IOAS in iopt->num_preserved_domains. While an
> IOAS has preserved domains it is immutable, and map, unmap and SW MSI
> install attempts fail with -EBUSY. This is synchronized using the
> domains_rwsem to prevent races with concurrent mapping operations.
> 
> The preserve callback iterates over the marked HWPTs, verifies that the
> backing memory pages are preserved, and calls iommu_preserve_domain() to
> preserve the associated IOMMU domain. Once the iommufd is preserved, the
> mark ioctl fails with -EBUSY.
> 
> Signed-off-by: YiFei Zhu <zhuyifei@google.com>
> Signed-off-by: Samiullah Khawaja <skhawaja@google.com>
> ---
>  MAINTAINERS                             |   1 +
>  drivers/iommu/iommufd/driver.c          |   8 +
>  drivers/iommu/iommufd/io_pagetable.c    |  29 ++
>  drivers/iommu/iommufd/iommufd_private.h |  18 ++
>  drivers/iommu/iommufd/liveupdate.c      | 383 ++++++++++++++++++++++++
>  drivers/iommu/iommufd/main.c            |  14 +-
>  include/linux/kho/abi/iommufd.h         |  56 ++++
>  7 files changed, 508 insertions(+), 1 deletion(-)
>  create mode 100644 include/linux/kho/abi/iommufd.h
>
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 8928e3670769..21131a0eb40c 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -14222,6 +14222,7 @@ F:	drivers/iommu/iommufd/liveupdate.c
>  F:	drivers/iommu/liveupdate.c
>  F:	include/linux/iommu-liveupdate.h
>  F:	include/linux/kho/abi/iommu.h
> +F:	include/linux/kho/abi/iommufd.h
>  
>  IOMMUFD
>  M:	Jason Gunthorpe <jgg@nvidia.com>
> diff --git a/drivers/iommu/iommufd/driver.c b/drivers/iommu/iommufd/driver.c
> index 4512a1ceeb31..bd5c2a22ea51 100644
> --- a/drivers/iommu/iommufd/driver.c
> +++ b/drivers/iommu/iommufd/driver.c
> @@ -244,6 +244,14 @@ int iommufd_sw_msi_install(struct iommufd_ctx *ictx,
>  	if (!test_bit(msi_map->id, hwpt_paging->present_sw_msi.bitmap)) {
>  		int rc;
>  
> +#ifdef CONFIG_IOMMU_LIVEUPDATE
> +		struct io_pagetable *iopt = &hwpt_paging->ioas->iopt;
> +
> +		/* The IOAS is immutable while it has preserved domains */
> +		guard(rwsem_read)(&iopt->domains_rwsem);
> +		if (iopt->num_preserved_domains)
> +			return -EBUSY;
> +#endif
>  		rc = iommu_map(hwpt_paging->common.domain, iova,
>  			       msi_map->msi_addr, PAGE_SIZE,
>  			       IOMMU_WRITE | IOMMU_READ | IOMMU_MMIO,
> diff --git a/drivers/iommu/iommufd/io_pagetable.c b/drivers/iommu/iommufd/io_pagetable.c
> index 6118f1d10015..71d6c802d0f2 100644
> --- a/drivers/iommu/iommufd/io_pagetable.c
> +++ b/drivers/iommu/iommufd/io_pagetable.c
> @@ -30,6 +30,19 @@ struct iopt_pages_list {
>  	unsigned long length;
>  };
>  
> +static bool iopt_liveupdate_immutable(const struct io_pagetable *iopt)
> +{
> +	bool immutable = false;
> +
> +	lockdep_assert_held(&iopt->domains_rwsem);
> +
> +#ifdef CONFIG_IOMMU_LIVEUPDATE
> +	/* iopt becomes immutable once liveupdate preservation starts */
> +	immutable = iopt->num_preserved_domains;
> +#endif
> +	return immutable;
> +}
> +
>  struct iopt_area *iopt_area_contig_init(struct iopt_area_contig_iter *iter,
>  					struct io_pagetable *iopt,
>  					unsigned long iova,
> @@ -384,6 +397,11 @@ int iopt_map_pages(struct io_pagetable *iopt, struct list_head *pages_list,
>  		return rc;
>  
>  	down_read(&iopt->domains_rwsem);
> +	if (iopt_liveupdate_immutable(iopt)) {
> +		rc = -EBUSY;
> +		goto out_unlock_domains;
> +	}
> +
>  	rc = iopt_fill_domains_pages(pages_list);
>  	if (rc)
>  		goto out_unlock_domains;
> @@ -770,6 +788,12 @@ static int iopt_unmap_iova_range(struct io_pagetable *iopt, unsigned long start,
>  again:
>  	down_read(&iopt->domains_rwsem);
>  	down_write(&iopt->iova_rwsem);
> +
> +	if (iopt_liveupdate_immutable(iopt)) {
> +		rc = -EBUSY;
> +		goto out_unlock_iova;
> +	}
> +
>  	while ((area = iopt_area_iter_first(iopt, start, last))) {
>  		unsigned long area_last = iopt_area_last_iova(area);
>  		unsigned long area_first = iopt_area_iova(area);
> @@ -1564,6 +1588,11 @@ int iopt_add_access(struct io_pagetable *iopt, struct iommufd_access *access)
>  
>  	down_write(&iopt->domains_rwsem);
>  	down_write(&iopt->iova_rwsem);
> +	if (iopt_liveupdate_immutable(iopt)) {
> +		rc = -EBUSY;
> +		goto out_unlock;
> +	}
> +
>  	rc = xa_alloc(&iopt->access_list, &new_id, access, xa_limit_16b,
>  		      GFP_KERNEL_ACCOUNT);
>  
> diff --git a/drivers/iommu/iommufd/iommufd_private.h b/drivers/iommu/iommufd/iommufd_private.h
> index e330ee6759b7..6ec32bcae179 100644
> --- a/drivers/iommu/iommufd/iommufd_private.h
> +++ b/drivers/iommu/iommufd/iommufd_private.h
> @@ -48,6 +48,8 @@ struct iommufd_ctx {
>  #define IOMMUFD_OBJ_LIVEUPDATE_MARK XA_MARK_1
>  	/* @liveupdate_mutex: Protects the preservation of HWPTs. */
>  	struct mutex liveupdate_mutex;
> +	/* @liveupdate_preserved: The iommufd is preserved, protected by liveupdate_mutex */
> +	bool liveupdate_preserved;
>  #endif
>  	wait_queue_head_t destroy_wait;
>  	struct rw_semaphore ioas_creation_lock;
> @@ -98,6 +100,9 @@ struct io_pagetable {
>  	/* IOVA that cannot be allocated, struct iopt_reserved */
>  	struct rb_root_cached reserved_itree;
>  	u8 disable_large_pages;
> +#ifdef CONFIG_IOMMU_LIVEUPDATE
> +	u32 num_preserved_domains;
> +#endif
>  	unsigned long iova_alignment;
>  };
>  
> @@ -399,6 +404,7 @@ struct iommufd_hwpt_paging {
>  	bool enforce_cache_coherency : 1;
>  	bool nest_parent : 1;
>  #ifdef CONFIG_IOMMU_LIVEUPDATE
> +	bool liveupdate_preserved;
>  	u64 liveupdate_token;
>  #endif
>  	/* Head at iommufd_ioas::hwpt_list */
> @@ -747,7 +753,19 @@ int iommufd_hw_queue_alloc_ioctl(struct iommufd_ucmd *ucmd);
>  void iommufd_hw_queue_destroy(struct iommufd_object *obj);
>  
>  #ifdef CONFIG_IOMMU_LIVEUPDATE
> +int iommufd_liveupdate_register(void);
> +void iommufd_liveupdate_unregister(void);
> +
>  int iommufd_hwpt_liveupdate_mark_preserve(struct iommufd_ucmd *ucmd);
> +#else
> +static inline int iommufd_liveupdate_register(void)
> +{
> +	return 0;
> +}
> +
> +static inline void iommufd_liveupdate_unregister(void)
> +{
> +}
>  #endif
>  
>  #ifdef CONFIG_IOMMUFD_TEST
> diff --git a/drivers/iommu/iommufd/liveupdate.c b/drivers/iommu/iommufd/liveupdate.c
> index 39c2045b5e1a..982403e36ed6 100644
> --- a/drivers/iommu/iommufd/liveupdate.c
> +++ b/drivers/iommu/iommufd/liveupdate.c
> @@ -8,10 +8,32 @@
>  #define pr_fmt(fmt) "iommufd: " fmt
>  
>  #include <linux/file.h>
> +#include <linux/iommu-liveupdate.h>
>  #include <linux/iommufd.h>
> +#include <linux/kexec_handover.h>
> +#include <linux/kho/abi/iommufd.h>
>  #include <linux/liveupdate.h>
> +#include <linux/mm.h>
> +#include <linux/vmalloc.h>
>  
>  #include "iommufd_private.h"
> +#include "io_pagetable.h"
> +
> +static int iopt_inc_num_preserved_domains(struct io_pagetable *iopt)
> +{
> +	guard(rwsem_write)(&iopt->domains_rwsem);
> +	/* In-kernel access users, such as emulated devices, are not supported */
> +	if (!xa_empty(&iopt->access_list))
> +		return -EOPNOTSUPP;
> +	return ++iopt->num_preserved_domains;
> +}
> +
> +static void iopt_dec_num_preserved_domains(struct io_pagetable *iopt)
> +{
> +	guard(rwsem_write)(&iopt->domains_rwsem);
> +	if (!WARN_ON(!iopt->num_preserved_domains))
> +		iopt->num_preserved_domains--;
> +}
>  
>  int iommufd_hwpt_liveupdate_mark_preserve(struct iommufd_ucmd *ucmd)
>  {
> @@ -40,6 +62,20 @@ int iommufd_hwpt_liveupdate_mark_preserve(struct iommufd_ucmd *ucmd)
>  		goto out_unlock;
>  	}
>  
> +	/* The marks and tokens can't change once the iommufd is preserved. */
> +	if (ictx->liveupdate_preserved) {
> +		rc = -EBUSY;
> +		goto out_unlock;
> +	}
> +
> +	/* Kernel managed and software only HWPTs are not supported. */
> +	if (hwpt->auto_domain ||
> +	    (IS_ENABLED(CONFIG_IOMMUFD_NOIOMMU) &&
> +	     hwpt->common.domain->owner == &iommufd_noiommu_ops)) {
> +		rc = -EOPNOTSUPP;
> +		goto out_unlock;
> +	}
> +
>  	xas_for_each_marked(&xas, obj, ULONG_MAX, IOMMUFD_OBJ_LIVEUPDATE_MARK) {
>  		struct iommufd_hwpt_paging *hwpt_marked;
>  
> @@ -73,3 +109,350 @@ int iommufd_hwpt_liveupdate_mark_preserve(struct iommufd_ucmd *ucmd)
>  	iommufd_put_object(ictx, &hwpt->common.obj);
>  	return rc;
>  }
> +
> +static int iopt_area_validate_file_pages(struct iopt_area *area)
> +{
> +	unsigned long last_index = iopt_area_last_index(area);
> +	unsigned long index = iopt_area_index(area);
> +	unsigned int page_offset = area->page_offset;
> +	struct iopt_pages *pages = area->pages;
> +	unsigned long iova = iopt_area_iova(area);
> +
> +	guard(mutex)(&pages->mutex);
> +	if (WARN_ON(!area->storage_domain))
> +		return -EINVAL;
> +
> +	/*
> +	 * Walk the domain one page at a time instead of jumping ahead by the
> +	 * folio size. When filling a domain, iommufd reuses pages that are
> +	 * already pinned (by an access or another domain), so if the memfd
> +	 * was punched in between, an old page from a different folio can sit
> +	 * in the middle of a folio range. batch_from_domain() walks the domain
> +	 * the same way.
> +	 */
> +	while (index <= last_index) {
> +		phys_addr_t phys = iommu_iova_to_phys(area->storage_domain, iova);
> +		struct folio *folio;
> +
> +		if (!phys)
> +			return -EINVAL;
> +
> +		folio = page_folio(pfn_to_page(PHYS_PFN(phys - page_offset)));
> +		if (folio->mapping != pages->file->f_mapping)
> +			return -EINVAL;
> +
> +		iova += PAGE_SIZE - page_offset;
> +		page_offset = 0;
> +		index++;
> +		cond_resched();
> +	}
> +
> +	return 0;
> +}
> +
> +static int iopt_validate_preserved_memory(struct io_pagetable *iopt,
> +					  struct liveupdate_session *s)
> +{
> +	struct iopt_area *area;
> +	int ret = 0;
> +
> +	down_read(&iopt->iova_rwsem);
> +	for (area = iopt_area_iter_first(iopt, 0, ULONG_MAX); area;
> +	     area = iopt_area_iter_next(area, 0, ULONG_MAX)) {
> +		struct iopt_pages *pages = area->pages;
> +
> +		if (!pages)
> +			continue;
> +
> +		/* Only allow file based mapping */
> +		if (pages->type != IOPT_ADDRESS_FILE) {
> +			ret = -EINVAL;
> +			break;
> +		}
> +
> +		/* Make sure that the file was preserved. */
> +		ret = liveupdate_get_token_outgoing(s, pages->file, NULL);
> +		if (ret)
> +			break;
> +
> +		/*
> +		 * Make sure the mapped pages are still associated with the
> +		 * preserved memfd.
> +		 */
> +		ret = iopt_area_validate_file_pages(area);
> +		if (ret)
> +			break;
> +	}
> +	up_read(&iopt->iova_rwsem);
> +
> +	return ret;
> +}
> +
> +static int iommufd_preserve_hwpt(struct iommufd_hwpt_paging *hwpt,
> +				 struct iommufd_hwpt_ser *hwpt_ser,
> +				 struct liveupdate_session *session)
> +{
> +	struct iommu_domain_ser *domain_ser;
> +	int rc;
> +
> +	/*
> +	 * Make IOAS immutable so the DMA mappings do not change while
> +	 * the HWPT is preserved. Since one IOAS can have multiple
> +	 * HWPTs, if an error occurs this call needs to make the IOAS
> +	 * mutable again if it was the one that made it immutable.
> +	 */
> +	rc = iopt_inc_num_preserved_domains(&hwpt->ioas->iopt);
> +	if (rc < 0)
> +		return rc;
> +
> +	if (rc == 1) {
> +		rc = iopt_validate_preserved_memory(&hwpt->ioas->iopt, session);
> +		if (rc)
> +			goto err;
> +	}
> +
> +	hwpt_ser->size = sizeof(*hwpt_ser);
> +	hwpt_ser->token = hwpt->liveupdate_token;
> +
> +	rc = iommu_preserve_domain(hwpt->common.domain, &domain_ser);
> +	if (rc < 0)
> +		goto err;
> +
> +	hwpt_ser->domain_ser_phys = virt_to_phys(domain_ser);
> +	return 0;
> +
> +err:
> +	iopt_dec_num_preserved_domains(&hwpt->ioas->iopt);
> +	return rc;
> +}
> +
> +static void iommufd_unpreserve(struct iommufd_ctx *ictx,
> +			       struct iommufd_ser *ser,
> +			       struct iommufd_hwpt_ser *hwpts)
> +{
> +	struct iommufd_hwpt_paging *hwpt;
> +	struct iommufd_object *obj;
> +	unsigned long index;
> +
> +	xa_lock(&ictx->objects);
> +	xa_for_each_marked(&ictx->objects, index, obj, IOMMUFD_OBJ_LIVEUPDATE_MARK) {
> +		if (obj->type != IOMMUFD_OBJ_HWPT_PAGING)
> +			continue;
> +
> +		hwpt = to_hwpt_paging(container_of(obj, struct iommufd_hw_pagetable, obj));
> +		if (!hwpt->liveupdate_preserved)
> +			continue;
> +
> +		xa_unlock(&ictx->objects);
> +
> +		iommu_unpreserve_domain(hwpt->common.domain);
> +		iopt_dec_num_preserved_domains(&hwpt->ioas->iopt);
> +
> +		hwpt->liveupdate_preserved = false;
> +		refcount_dec(&obj->users);
> +
> +		xa_lock(&ictx->objects);
> +	}
> +	xa_unlock(&ictx->objects);
> +
> +	ictx->liveupdate_preserved = false;
> +	if (hwpts)
> +		kho_unpreserve_vmalloc(&ser->hwpt_array);
> +	vfree(hwpts);
> +	kho_unpreserve_free(ser);
> +}
> +
> +static int iommufd_liveupdate_preserve(struct liveupdate_file_op_args *args)
> +{
> +	struct iommufd_ctx *ictx;
> +	struct iommufd_hwpt_paging *hwpt;
> +	struct iommufd_hwpt_ser *hwpts = NULL;
> +	struct iommufd_ser *iommufd_ser;
> +	struct iommufd_object *obj;
> +	unsigned int num_hwpts;
> +	unsigned long index;
> +	unsigned int i;
> +	int rc;
> +
> +	ictx = iommufd_ctx_from_file(args->file);
> +	if (IS_ERR(ictx))
> +		return PTR_ERR(ictx);
> +
> +	mutex_lock(&ictx->liveupdate_mutex);
> +
> +	/* Count the number of HWPTs to preserve */
> +	num_hwpts = 0;
> +	xa_lock(&ictx->objects);
> +	xa_for_each_marked(&ictx->objects, index, obj, IOMMUFD_OBJ_LIVEUPDATE_MARK) {
> +		if (obj->type != IOMMUFD_OBJ_HWPT_PAGING)
> +			continue;
> +
> +		hwpt = to_hwpt_paging(container_of(obj, struct iommufd_hw_pagetable, obj));
> +		if (!hwpt->common.domain) {
> +			rc = -EINVAL;
> +			xa_unlock(&ictx->objects);
> +			goto out_unlock;
> +		}
> +		num_hwpts++;
> +	}
> +	xa_unlock(&ictx->objects);
> +
> +	iommufd_ser = kho_alloc_preserve(sizeof(*iommufd_ser));
> +	if (IS_ERR(iommufd_ser)) {
> +		rc = PTR_ERR(iommufd_ser);
> +		goto out_unlock;
> +	}
> +
> +	if (num_hwpts) {
> +		hwpts = vcalloc(num_hwpts, sizeof(*hwpts));
> +		if (!hwpts) {
> +			kho_unpreserve_free(iommufd_ser);
> +			rc = -ENOMEM;
> +			goto out_unlock;
> +		}
> +
> +		rc = kho_preserve_vmalloc(hwpts, &iommufd_ser->hwpt_array);
> +		if (rc) {
> +			vfree(hwpts);
> +			kho_unpreserve_free(iommufd_ser);
> +			goto out_unlock;
> +		}
> +	}
> +
> +	iommufd_ser->size = sizeof(*iommufd_ser);
> +
> +	/* Preserve HWPTs */
> +	i = 0;
> +	xa_lock(&ictx->objects);
> +	xa_for_each_marked(&ictx->objects, index, obj, IOMMUFD_OBJ_LIVEUPDATE_MARK) {
> +		if (obj->type != IOMMUFD_OBJ_HWPT_PAGING)
> +			continue;
> +
> +		/* Hold a users reference until the HWPT is unpreserved */
> +		if (!refcount_inc_not_zero(&obj->users)) {
> +			rc = -ENOENT;
> +			xa_unlock(&ictx->objects);
> +			goto out_unpreserve;
> +		}
> +
> +		/*
> +		 * The users reference keeps the HWPT from being destroyed. The
> +		 * xarray lock can be released here before preserving the HWPT.
> +		 */
> +		xa_unlock(&ictx->objects);
> +
> +		hwpt = to_hwpt_paging(container_of(obj, struct iommufd_hw_pagetable, obj));
> +		rc = iommufd_preserve_hwpt(hwpt, &hwpts[i++], args->session);
> +		if (rc) {
> +			refcount_dec(&obj->users);
> +			goto out_unpreserve;
> +		}
> +
> +		/*
> +		 * Mark the HWPT as successfully preserved. This is distinct
> +		 * from IOMMUFD_OBJ_LIVEUPDATE_MARK, which only indicates the
> +		 * userspace intent to preserve.
> +		 */
> +		hwpt->liveupdate_preserved = true;
> +		xa_lock(&ictx->objects);
> +	}
> +	xa_unlock(&ictx->objects);
> +
> +	iommufd_ser->num_hwpts = i;
> +
> +	args->serialized_data = virt_to_phys(iommufd_ser);
> +	args->private_data = hwpts;
> +	ictx->liveupdate_preserved = true;
> +	mutex_unlock(&ictx->liveupdate_mutex);
> +	iommufd_ctx_put(ictx);
> +	return 0;
> +
> +out_unpreserve:
> +	iommufd_unpreserve(ictx, iommufd_ser, hwpts);
> +out_unlock:
> +	mutex_unlock(&ictx->liveupdate_mutex);
> +	iommufd_ctx_put(ictx);
> +	return rc;
> +}
> +
> +static void iommufd_liveupdate_unpreserve(struct liveupdate_file_op_args *args)
> +{
> +	struct iommufd_ctx *ictx;
> +
> +	ictx = iommufd_ctx_from_file(args->file);
> +	if (WARN_ON(IS_ERR(ictx)))
> +		return;
> +
> +	mutex_lock(&ictx->liveupdate_mutex);
> +	iommufd_unpreserve(ictx, phys_to_virt(args->serialized_data),
> +			   args->private_data);
> +	mutex_unlock(&ictx->liveupdate_mutex);
> +
> +	iommufd_ctx_put(ictx);
> +}
> +
> +static int iommufd_liveupdate_retrieve(struct liveupdate_file_op_args *args)
> +{
> +	return -EOPNOTSUPP;
> +}
> +
> +static bool iommufd_liveupdate_can_finish(struct liveupdate_file_op_args *args)
> +{
> +	return false;
> +}
> +
> +static void iommufd_liveupdate_finish(struct liveupdate_file_op_args *args)
> +{
> +}
> +
> +static bool iommufd_liveupdate_can_preserve(struct liveupdate_file_handler *handler,
> +					    struct file *file)
> +{
> +	struct iommufd_ctx *ictx = iommufd_ctx_from_file(file);
> +
> +	if (IS_ERR(ictx))
> +		return false;
> +
> +	iommufd_ctx_put(ictx);
> +	return true;
> +}
> +
> +static struct liveupdate_file_ops iommufd_ser_file_ops = {
> +	.can_preserve = iommufd_liveupdate_can_preserve,
> +	.preserve = iommufd_liveupdate_preserve,
> +	.unpreserve = iommufd_liveupdate_unpreserve,
> +	.retrieve = iommufd_liveupdate_retrieve,
> +	.can_finish = iommufd_liveupdate_can_finish,
> +	.finish = iommufd_liveupdate_finish,
> +	.owner = THIS_MODULE,
> +};
> +
> +static struct liveupdate_file_handler iommufd_ser_handler = {
> +	.compatible = IOMMUFD_LUO_COMPATIBLE,
> +	.ops = &iommufd_ser_file_ops,
> +};
> +
> +int iommufd_liveupdate_register(void)
> +{
> +	int ret;
> +
> +	ret = liveupdate_register_file_handler(&iommufd_ser_handler);
> +	if (ret)
> +		goto out;
> +
> +	ret = iommu_liveupdate_register_flb(&iommufd_ser_handler);
> +	if (ret)
> +		liveupdate_unregister_file_handler(&iommufd_ser_handler);
> +
> +out:
> +	if (ret == -EOPNOTSUPP)
> +		return 0;
> +
> +	return ret;
> +}
> +
> +void iommufd_liveupdate_unregister(void)
> +{
> +	iommu_liveupdate_unregister_flb(&iommufd_ser_handler);
> +	liveupdate_unregister_file_handler(&iommufd_ser_handler);
> +}
> diff --git a/drivers/iommu/iommufd/main.c b/drivers/iommu/iommufd/main.c
> index 6c583cd1c75d..434e794c86f0 100644
> --- a/drivers/iommu/iommufd/main.c
> +++ b/drivers/iommu/iommufd/main.c
> @@ -805,15 +805,24 @@ static int __init iommufd_init(void)
>  {
>  	int ret;
>  
> -	ret = misc_register(&iommu_misc_dev);
> +	/*
> +	 * Register for live update first, so no iommufd file can be preserved
> +	 * while the live update registration is incomplete.
> +	 */
> +	ret = iommufd_liveupdate_register();
>  	if (ret)
>  		return ret;
>  
> +	ret = misc_register(&iommu_misc_dev);
> +	if (ret)
> +		goto err_liveupdate;
> +
>  	if (IS_ENABLED(CONFIG_IOMMUFD_VFIO_CONTAINER)) {
>  		ret = misc_register(&vfio_misc_dev);
>  		if (ret)
>  			goto err_misc;
>  	}
> +
>  	ret = iommufd_test_init();
>  	if (ret)
>  		goto err_vfio_misc;
> @@ -824,6 +833,8 @@ static int __init iommufd_init(void)
>  		misc_deregister(&vfio_misc_dev);
>  err_misc:
>  	misc_deregister(&iommu_misc_dev);
> +err_liveupdate:
> +	iommufd_liveupdate_unregister();
>  	return ret;
>  }
>  
> @@ -833,6 +844,7 @@ static void __exit iommufd_exit(void)
>  	if (IS_ENABLED(CONFIG_IOMMUFD_VFIO_CONTAINER))
>  		misc_deregister(&vfio_misc_dev);
>  	misc_deregister(&iommu_misc_dev);
> +	iommufd_liveupdate_unregister();
>  }
>  
>  module_init(iommufd_init);
> diff --git a/include/linux/kho/abi/iommufd.h b/include/linux/kho/abi/iommufd.h
> new file mode 100644
> index 000000000000..c7b6226c6723
> --- /dev/null
> +++ b/include/linux/kho/abi/iommufd.h
> @@ -0,0 +1,56 @@
> +/* SPDX-License-Identifier: GPL-2.0 */
> +
> +/*
> + * Copyright (C) 2026, Google LLC
> + * Author: Samiullah Khawaja <skhawaja@google.com>
> + */
> +
> +#ifndef _LINUX_KHO_ABI_IOMMUFD_H
> +#define _LINUX_KHO_ABI_IOMMUFD_H
> +
> +#include <linux/compiler.h>
> +#include <linux/kho/abi/kexec_handover.h>
> +#include <linux/types.h>
> +
> +/**
> + * DOC: IOMMUFD Live Update ABI
> + *
> + * This header defines the ABI for preserving the state of an IOMMUFD file
> + * across a kexec reboot using LUO.
> + *
> + * This interface is a contract. Any modification to any of the serialization
> + * structs defined here constitutes a breaking change. Such changes require
> + * incrementing the version number in the IOMMUFD_LUO_COMPATIBLE string.
> + */
> +
> +#define IOMMUFD_LUO_COMPATIBLE "iommufd-v1"
> +
> +/**
> + * struct iommufd_hwpt_ser - IOMMUFD HWPT serialized state
> + * @size: Size of this struct
> + * @padding: Padding
> + * @domain_ser_phys: Physical address of the serialized state of associated domain
> + * @token: User provided token
> + */
> +struct iommufd_hwpt_ser {
> +	u32 size;
> +	u32 padding;
> +	u64 domain_ser_phys;
> +	u64 token;
> +} __packed;

Same comment as patch 2: hwpt_array holds uniform entries, so storing 
u32 hwpt_ser_size once in struct iommufd_ser we can remove size and 
padding

-- 
Pasha

