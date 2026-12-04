Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796392083;
	b=EFOzDcxoqeQ+Tf1W8EjLVI60XU+JOPZUYQkreBzuBVlCzCZp7yzHXROFvcY3hcO9qApi
	 Sa9q9+qcH+E6e3sjJUpZiehWjmKSpEaf6sXyPqh5hggFGCoMTUKfmKkinJxID+/7FtGJv
	 98t0REIoftLLmJvN+7JaX+BOKPoGOtUgNXu5SYbeC23ihPnz0/nXK4UJqafXZy2ZUq1WZ
	 8QCfqZ+LgrNcF80V2VkN7K01njGhJQPiNng61ZltGbVXZQ8gR69W4alYUlN5elj3GsG9E
	 ActSb6ulQBiuh7pB4lCwlbDkHhsBreCjynTo19sTDtjnbwJuEGufnQlXLiugWOAsvYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796392083;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Cc:Subject:To:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=P8PDqzE7ZY9zEwalpuQO19HEXTUQX6FF8NdixerEAF8=;
	b=DHwtdGeO5WQH7i/TepzkAKL+InbizWXL8LpBN6q1Jwpj/YT66Xcfj5gLXMXyXNzK1BK6
	 pLy1IvMpDM6xklIpCtrnsLQ0Gry8JoY+SjQ3eIWLSN/U2ouxXBiE2FCrFNiccEv43PuQG
	 CVufeBRD6Zghkyic64JrLSXgHlQLnxyiUlYE5INJybdwSO2XzGB1mI5wt2nz+Hx3BziIk
	 SfSz4tNyY5IXAlk/vb7IXhEjgWVS9VCWDYg4q40mDs0nK9qYBDWBfQVqY/F2FY9kzRA1z
	 ElFzxkOSEszo698SY4wQpV5ybbfU5Vqqjqawr8t2qHIv/UJEmaivITMu5+IhXi3vUyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.intel.com;
	spf=pass smtp.mailfrom=linux.intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HNuA2a6X;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45250606A32D
	for <iommu@lists.linux.dev>; Fri,  4 Dec 2026 13:48:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45250606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HNuA2a6X
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796392081; x=1827928081;
  h=message-id:date:mime-version:cc:subject:to:references:
   from:in-reply-to:content-transfer-encoding;
  bh=P8PDqzE7ZY9zEwalpuQO19HEXTUQX6FF8NdixerEAF8=;
  b=HNuA2a6XIDWTTa5tlVtjs2Ps81U+jKPtK2PKvDf+xf6bEOrLVlH4Ud6z
   VSu7dHp7RDg/FXnlFMeccXiN7QXO5at4w2xNxvE/5EMA4QUiO7kw00kGI
   uLVeIWvkm6uJ4JeksWbW18UybTYBRVjd92mGsWgr8CotbfRDJ4Phfb3Te
   PNGrkGWALOaDSvyAxjsBLqRHg4so8W+b2RFdmR8yU+B9SrGtJZlYy95sn
   bDWNSMdw7QShpzvQaPHbql+6zqRVn0PKHcJXF9En46SZuuWBbIpavpZmv
   Icx/jB9BhZ2ofCY/Pz5Dkbbl3GYYiv/QC0lU60OJJmVBgsxWHcHi0qdB+
   A==;
X-CSE-ConnectionGUID: zNcF7K93SvWZqcFFBn66rQ==
X-CSE-MsgGUID: +/sCCW8KRZqTDPfuBWW5Mw==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5390662"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5390662"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 05:48:00 -0800
X-CSE-ConnectionGUID: kwVZYd/CSOqoo7cGOCgw7w==
X-CSE-MsgGUID: ovEz0xO6R8WwPxd1LaFUlg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14138523"
Received: from blu2-mobl.ccr.corp.intel.com (HELO [10.124.249.52]) ([10.124.249.52])
  by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 04 Dec 2026 05:47:55 -0800
Message-ID: <13a27f99-5ac4-4e46-9d40-944800125f4f@linux.intel.com>
Date: Fri, 4 Dec 2026 21:47:52 +0800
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
Cc: baolu.lu@linux.intel.com, YiFei Zhu <zhuyifei@google.com>,
 Robin Murphy <robin.murphy@arm.com>, Kevin Tian <kevin.tian@intel.com>,
 Alex Williamson <alex@shazbot.org>, Shuah Khan <shuah@kernel.org>,
 iommu@lists.linux.dev, linux-kernel@vger.kernel.org, kvm@vger.kernel.org,
 Pratyush Yadav <pratyush@kernel.org>,
 Pasha Tatashin <pasha.tatashin@soleen.com>,
 David Matlack <dmatlack@google.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Pranjal Shrivastava <praan@google.com>, Vipin Sharma <vipinsh@google.com>,
 Ankit Soni <Ankit.Soni@amd.com>, Nicolin Chen <nicolinc@nvidia.com>,
 John Starks <dev@jstarks.net>
Subject: Re: [PATCH v8 16/18] iommufd: Persist iommu hardware pagetables for
 live update
To: Samiullah Khawaja <skhawaja@google.com>, Joerg Roedel <joro@8bytes.org>,
 Will Deacon <will@kernel.org>, Jason Gunthorpe <jgg@ziepe.ca>,
 David Woodhouse <dwmw2@infradead.org>
References: <20261123044949.3610702-1-skhawaja@google.com>
 <20261123044949.3610702-17-skhawaja@google.com>
Content-Language: en-US
From: Baolu Lu <baolu.lu@linux.intel.com>
In-Reply-To: <20261123044949.3610702-17-skhawaja@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/23/2026 12:49 PM, Samiullah Khawaja wrote:
> From: YiFei Zhu <zhuyifei@google.com>
> 
> Register iommufd with the LUO framework and implement the preserve and
> unpreserve ops to save marked HWPTs.
> 
> To make sure mappings do not change during preserved state, add a
> liveupdate_immutable flag to IOAS. When an HWPT is preserved, its IOAS

The "liveupdate_immutable flag" is out of date. The code uses
iopt->num_preserved_domains instead. Please update it.

> is marked immutable and any map/unmap attempts will fail with -EBUSY.
> This is synchronized using the domains_rwsem to prevent races with
> concurrent mapping operations.
> 
> The preserve callback iterates over the marked HWPTs, verifies that the
> backing memory pages are preserved, and calls iommu_preserve_domain() to
> preserve the associated IOMMU domain.
> 
> Signed-off-by: YiFei Zhu <zhuyifei@google.com>
> Signed-off-by: Samiullah Khawaja <skhawaja@google.com>
> ---
>   MAINTAINERS                             |   1 +
>   drivers/iommu/iommufd/io_pagetable.c    |  24 ++
>   drivers/iommu/iommufd/iommufd_private.h |  16 ++
>   drivers/iommu/iommufd/liveupdate.c      | 344 ++++++++++++++++++++++++
>   drivers/iommu/iommufd/main.c            |  10 +-
>   include/linux/kho/abi/iommufd.h         |  56 ++++
>   6 files changed, 450 insertions(+), 1 deletion(-)
>   create mode 100644 include/linux/kho/abi/iommufd.h
> 

[...]

> diff --git a/drivers/iommu/iommufd/io_pagetable.c b/drivers/iommu/iommufd/io_pagetable.c
> index 5ac736cf5bb5..01d0613ad617 100644
> --- a/drivers/iommu/iommufd/io_pagetable.c
> +++ b/drivers/iommu/iommufd/io_pagetable.c
> @@ -30,6 +30,19 @@ struct iopt_pages_list {
>   	unsigned long length;
>   };
>   
> +static inline bool iopt_liveupdate_immutable(const struct io_pagetable *iopt)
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

Nit: drop the "inline" in a .c file.

> +
>   struct iopt_area *iopt_area_contig_init(struct iopt_area_contig_iter *iter,
>   					struct io_pagetable *iopt,
>   					unsigned long iova,
> @@ -384,6 +397,11 @@ int iopt_map_pages(struct io_pagetable *iopt, struct list_head *pages_list,
>   		return rc;
>   
>   	down_read(&iopt->domains_rwsem);
> +	if (iopt_liveupdate_immutable(iopt)) {
> +		rc = -EBUSY;
> +		goto out_unlock_domains;
> +	}
> +
>   	rc = iopt_fill_domains_pages(pages_list);
>   	if (rc)
>   		goto out_unlock_domains;
> @@ -758,6 +776,12 @@ static int iopt_unmap_iova_range(struct io_pagetable *iopt, unsigned long start,
>   again:
>   	down_read(&iopt->domains_rwsem);
>   	down_write(&iopt->iova_rwsem);
> +
> +	if (iopt_liveupdate_immutable(iopt)) {
> +		rc = -EBUSY;
> +		goto out_unlock_iova;
> +	}
> +
>   	while ((area = iopt_area_iter_first(iopt, start, last))) {
>   		unsigned long area_last = iopt_area_last_iova(area);
>   		unsigned long area_first = iopt_area_iova(area);

[...]

> diff --git a/drivers/iommu/iommufd/liveupdate.c b/drivers/iommu/iommufd/liveupdate.c
> index 9d73917157cd..21a6efafb960 100644
> --- a/drivers/iommu/iommufd/liveupdate.c
> +++ b/drivers/iommu/iommufd/liveupdate.c
> @@ -9,9 +9,28 @@
>   
>   #include <linux/file.h>
>   #include <linux/iommufd.h>
> +#include <linux/kexec_handover.h>
> +#include <linux/kho/abi/iommufd.h>
>   #include <linux/liveupdate.h>
> +#include <linux/iommu-liveupdate.h>
> +#include <linux/mm.h>
> +#include <linux/pci.h>

Nit: keep the includes sorted. Also, nothing in this file seems to use
linux/pci.h.

>   
>   #include "iommufd_private.h"
> +#include "io_pagetable.h"
> +
> +static u32 iopt_inc_num_preserved_domains(struct io_pagetable *iopt)
> +{
> +	guard(rwsem_write)(&iopt->domains_rwsem);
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
>   int iommufd_hwpt_liveupdate_mark_preserve(struct iommufd_ucmd *ucmd)
>   {
> @@ -40,6 +59,12 @@ int iommufd_hwpt_liveupdate_mark_preserve(struct iommufd_ucmd *ucmd)
>   		goto out_unlock;
>   	}
>   
> +	/* The token of a preserved HWPT can't change. */
> +	if (hwpt->liveupdate_preserved) {
> +		rc = -EBUSY;
> +		goto out_unlock;
> +	}
> +
>   	xa_for_each_marked(&ictx->objects, index, obj, IOMMUFD_OBJ_LIVEUPDATE_MARK) {
>   		struct iommufd_hwpt_paging *hwpt_marked;
>   
> @@ -73,3 +98,322 @@ int iommufd_hwpt_liveupdate_mark_preserve(struct iommufd_ucmd *ucmd)
>   	iommufd_put_object(ictx, &hwpt->common.obj);
>   	return rc;
>   }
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
> +	if (iopt_inc_num_preserved_domains(&hwpt->ioas->iopt) == 1) {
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
> +static void _iommufd_unpreserve(struct iommufd_ctx *ictx,
> +				struct iommufd_ser *ser)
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
> +		iommufd_put_object(ictx, obj);
> +
> +		xa_lock(&ictx->objects);
> +	}
> +	xa_unlock(&ictx->objects);
> +
> +	kho_unpreserve_free(ser);
> +}
> +
> +static int iommufd_liveupdate_preserve(struct liveupdate_file_op_args *args)
> +{
> +	struct iommufd_ctx *ictx;
> +	struct iommufd_hwpt_paging *hwpt;
> +	struct iommufd_ser *iommufd_ser;
> +	struct iommufd_object *obj;
> +	unsigned int num_hwpts;
> +	unsigned long index;
> +	unsigned int i;
> +	void *mem;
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
> +	mem = kho_alloc_preserve(struct_size(iommufd_ser,
> +					     hwpt_array, num_hwpts));
> +	if (IS_ERR(mem)) {
> +		rc = PTR_ERR(mem);
> +		goto out_unlock;
> +	}
> +
> +	iommufd_ser = mem;
> +	iommufd_ser->size = sizeof(*iommufd_ser);
> +
> +	/* Preserve HWPTs */
> +	i = 0;
> +	xa_lock(&ictx->objects);
> +	xa_for_each_marked(&ictx->objects, index, obj, IOMMUFD_OBJ_LIVEUPDATE_MARK) {
> +		if (obj->type != IOMMUFD_OBJ_HWPT_PAGING)
> +			continue;
> +
> +		if (!iommufd_lock_obj(obj)) {
> +			rc = -ENOENT;
> +			xa_unlock(&ictx->objects);
> +			goto out_unpreserve;
> +		}

iommufd_lock_obj() increments both users and wait_cnt, and this
reference is held until unpreserve. Is the intent to keep the
hwpt_paging object from being destroyed for as long as it stays
preserved? If so, this conflicts with the comment in
iommufd_object_remove():

         /*
          * The purpose of the wait_cnt is to ensure deterministic 
destruction
          * of objects used by external drivers and destroyed by this 
function.
          * Incrementing this wait_cnt should either be short lived, such as
          * during ioctl execution, or be revoked and blocked during
          * pre_destroy(), such as vdev holding the idev's refcount.
          */
         if (flags & REMOVE_WAIT) {
                 ret = iommufd_object_dec_wait(ictx, to_destroy);
                 if (ret) {
                         /*
                          * We have a bug. Put back the callers 
reference and
                          * defer cleaning this object until close.
                          */
                         refcount_dec(&to_destroy->users);
                         return ret;
                 }
                 zerod_wait_cnt = true;
         }

Would holding a users reference alone be sufficient? Otherwise, need an
update on the wait_cnt comment to describe this new usage.

> +
> +		/*
> +		 * HWPT is locked so it will not be destroyed. The xarray lock
> +		 * can be released here before preserving the HWPT.
> +		 */
> +		xa_unlock(&ictx->objects);
> +		hwpt = to_hwpt_paging(container_of(obj, struct iommufd_hw_pagetable, obj));
> +		rc = iommufd_preserve_hwpt(hwpt, &iommufd_ser->hwpt_array[i++], args->session);
> +		if (rc) {
> +			iommufd_put_object(ictx, obj);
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
> +	/* Store the actual number of HWPTs that are preserved */
> +	iommufd_ser->num_hwpts = i;
> +
> +	args->serialized_data = virt_to_phys(iommufd_ser);
> +	mutex_unlock(&ictx->liveupdate_mutex);
> +	iommufd_ctx_put(ictx);
> +	return 0;
> +
> +out_unpreserve:
> +	_iommufd_unpreserve(ictx, iommufd_ser);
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
> +	_iommufd_unpreserve(ictx, phys_to_virt(args->serialized_data));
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
[...]

Thanks,
baolu
