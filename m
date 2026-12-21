Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797895883;
	b=AiwWRJKg80lwFkmi2CqUNA5QrEZj3rdF6iEtN6pgzZocImluZrXdfpAzP/RV8sRN1yTL
	 msLuWUyDy8CO7KKFl7Nz6vIa6kfhsWPuvW7mFR6JIF1t2G/tmLNqZ0/Ao0YKAAkyGD6KN
	 fFfWiP0oHtf5IJes2corA679RsbsZvdS4+0JzzIn8jpfNnTuYmNGbAxPuu0/PWYTINVoH
	 XiD5+09GcbppssMP23CPxGFfams0s6iRRVeUnqEVzMa3axDam+baFzHTrBOJ5+ZSvoILR
	 MVDjLxTJCPtkHMQDp4OefmTSxv9iIMKL/Besj7PYg1Ii/Ih43hwsuw+/WbNKyJ9mXQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797895883;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=g0h23FEZwr6MDxwYReFsKjRBZazwFT2Y1NkRcfwOgTM=;
	b=e8KJZ6//KBrHTeL2KV8OUol0TUylXFgrwOl+7NZ88FU4xggu9hRzbl+85zvt40XBCTCl
	 ctpwPh6VPEuAoBvi1Um3rI5UGqYm6rxVbYl91VXTByQB1P9tSjBfLQgiQovbVOgYsFrIB
	 XXHi0jkhgxck2e0ZhgB2u+5NY6tT/lB3bYzBa6yjyPv8Pg6dlf7dp1qrhLhDZX9vIaKra
	 gxEYNnWU2Ukn522fzKIjcIKroN2Mh24WW7i7/QhPMqSJB+IbhUDZcJLfgLmTprJOTGw/u
	 xUj2OlRk40BoRC7OUY7VLF+CpY47TAvRZ0SEIBgJK0wZuuU8ByPJNVLv9T1AouByjZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H0kWlgXr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3EB1F606A33A;
	Mon, 21 Dec 2026 23:31:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H0kWlgXr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3E1171F000E7;
	Mon, 21 Dec 2026 23:31:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797895882;
	bh=g0h23FEZwr6MDxwYReFsKjRBZazwFT2Y1NkRcfwOgTM=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=H0kWlgXrZastECI1KtAML4q1EKuEyrYHLesLEYzfU0Il4oxrCD3KFKdVqfJbm6sTD
	 leZQoTolpsOtxvUMx04E4msGfU5JeqZxrIC56iXJlnqm++DgLJE8FJQQpzHDb++kcu
	 jaCkcCEwqf5Y+Urqj2RGx+ML+ar18Cc/DIFfjWDceTMaWs3QS5/Zphuc5+JKgtoGIT
	 IvDSI3AxD49vNTdm2pckrkB4LMkWZGV9j3sRuX1hfdvfBFhvsc20o57bs9FkOKxLTT
	 Pc6Znr0ZG/2oOIUK4iAQg6Av/SVH2nJsmpOm2YDFHH0hitXVBTdLYubkRQhpKR0x/C
	 XiagoSqHcn5BQ==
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
Subject: Re: [PATCH v9 02/18] iommu: Implement IOMMU Live update FLB
 callbacks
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
In-Reply-To: <20261214011648.1324877-3-skhawaja@google.com>
References: <20261214011648.1324877-1-skhawaja@google.com>
 <20261214011648.1324877-3-skhawaja@google.com>
Date: Mon, 21 Dec 2026 18:31:14 -0500
Message-Id: <179789587493.2593083.7539178222683397161.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=20575; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=hcHCGPjGz1frhrCTSEwo+rlbi4gGeJ+cAyt8LgZLaZk=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrKbbF4XbJaIvwiwGI3Uq7wxUo/uI/bgIX12F1C
 Wr4uRYope2JAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCaym2xQAKCRC7dyhM23N6
 3klpEACnuGjyFoUrU0b86xzTOIkBscsal6aUXraGqwgVHKj/yZYmPedgNpON7ek4VfACWvDotdL
 vDBvS50Ed/HMcDHCDuhQGr8a57VuM/qllX0Azb/b1arq5VEjfuAHNh1+upvIabeZ1pkvmcSO1Jr
 Vj0guQV+bXTrAX5NeXsNkIs6ucfzbMMCmxaE2gSw+oY+JHJ9xeVyynLTP38vWCLTIHZi1bic7TO
 /d0Y0dhS/8UVUf3E5bu9fugc8Akx25GCbVWJ2bJTzBVUqd2TqzHFo8Il8ao88RWdLNHkZ/h1Xc1
 fpIlZSlyEdZOE7PnLk/czthhHUt4cRXFRcz2/wA3QTx4jn7gkBNM+71BxabY02WGaMSGxGOE11K
 7c8Nm5YodAoUjWcthBpPtCImJnjaOhuRxS8gyMSNdLJ9A2Wbw/yAskdsCy+fEz1k4wcxFYOsjI4
 iow3qiRoXG66lRA91HKMuSNlpU+twz5dQjitQwzskP1gACm66Pnhz7mOMdxgvPW80ZN4/YRjwAH
 z2TQqwBsjjc+OkjMesbrhXHCbmz0+fJuWyPy9SgbTc8VaSGD2H+1YsMrHMVCVscujaXMkEKZJzT
 waijVqXZIFaJ9Sz8Gt0Dc55Lrey0nEq950wF5AJhgWkYXBFgOu0lI4Lh5d/A34Pj/l/Xs1RcLTR
 BF1RgknRmB2tr4w==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569

> Add liveupdate FLB for IOMMU state preservation. Use KHO preserve memory
> alloc/free helper functions to allocate memory for the serialized FLB
> state, and KHO block sets to store the serialization structs for device,
> domain and iommu.
> 
> During retrieve, restore the serialized FLB state and its block sets
> from the previous kernel, and recreate the FLB obj.
> 
> Signed-off-by: Samiullah Khawaja <skhawaja@google.com>
> Reviewed-by: Ankit Soni <Ankit.Soni@amd.com>
> Reviewed-by: Pranjal Shrivastava <praan@google.com>
> ---
>  MAINTAINERS                      |   9 ++
>  drivers/iommu/Kconfig            |  12 ++
>  drivers/iommu/Makefile           |   1 +
>  drivers/iommu/liveupdate.c       | 253 +++++++++++++++++++++++++++++++
>  include/linux/iommu-liveupdate.h |  28 ++++
>  include/linux/kho/abi/iommu.h    | 208 +++++++++++++++++++++++++
>  6 files changed, 511 insertions(+)
>  create mode 100644 drivers/iommu/liveupdate.c
>  create mode 100644 include/linux/iommu-liveupdate.h
>  create mode 100644 include/linux/kho/abi/iommu.h
>
> diff --git a/MAINTAINERS b/MAINTAINERS
> index 20b3077703bf..f4e578c99feb 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -14205,6 +14205,15 @@ F:	include/linux/iova.h
>  F:	include/linux/of_iommu.h
>  F:	rust/kernel/iommu/
>  
> +IOMMU LIVEUPDATE
> +M:	Samiullah Khawaja <skhawaja@google.com>
> +R:	Pranjal Shrivastava <praan@google.com>
> +L:	iommu@lists.linux.dev
> +S:	Maintained
> +F:	drivers/iommu/liveupdate.c
> +F:	include/linux/iommu-liveupdate.h
> +F:	include/linux/kho/abi/iommu.h

What tree should the above files go to? I suspect we want them to be 
updated through:
T: git git://git.kernel.org/pub/scm/linux/kernel/git/liveupdate/linux.git
and L: liveupdate@lists.linux.dev

After the initial landing, so please add it.

> +
>  IOMMUFD
>  M:	Jason Gunthorpe <jgg@nvidia.com>
>  M:	Kevin Tian <kevin.tian@intel.com>
> diff --git a/drivers/iommu/Kconfig b/drivers/iommu/Kconfig
> index 85a8d7fdfa30..13d4759c3f4c 100644
> --- a/drivers/iommu/Kconfig
> +++ b/drivers/iommu/Kconfig
> @@ -421,6 +421,18 @@ config IOMMU_DEBUG_PAGEALLOC
>  	  line to activate the runtime checks.
>  
>  	  If unsure, say N.
> +
> +config IOMMU_LIVEUPDATE
> +	bool "IOMMU live update state preservation support"
> +	depends on LIVEUPDATE && IOMMUFD && 64BIT
> +	help
> +	  Enable support for preserving IOMMU state across a kexec live update.
> +
> +	  This allows devices managed by iommufd to maintain their DMA mappings
> +	  during kexec base kernel update.

Nit: s/kexec base/kexec-based/.

> +
> +	  If unsure, say N.
> +
>  endif # IOMMU_SUPPORT
>  
>  source "drivers/iommu/generic_pt/Kconfig"
> diff --git a/drivers/iommu/Makefile b/drivers/iommu/Makefile
> index 29a26d2a3af1..248adfabd1bc 100644
> --- a/drivers/iommu/Makefile
> +++ b/drivers/iommu/Makefile
> @@ -17,6 +17,7 @@ obj-$(CONFIG_IOMMU_IO_PGTABLE_LPAE) += io-pgtable-arm.o
>  obj-$(CONFIG_IOMMU_IO_PGTABLE_LPAE_KUNIT_TEST) += io-pgtable-arm-selftests.o
>  obj-$(CONFIG_IOMMU_IO_PGTABLE_DART) += io-pgtable-dart.o
>  obj-$(CONFIG_IOMMU_IOVA) += iova.o
> +obj-$(CONFIG_IOMMU_LIVEUPDATE) += liveupdate.o
>  obj-$(CONFIG_OF_IOMMU)	+= of_iommu.o
>  obj-$(CONFIG_MSM_IOMMU) += msm_iommu.o
>  obj-$(CONFIG_IPMMU_VMSA) += ipmmu-vmsa.o
> diff --git a/drivers/iommu/liveupdate.c b/drivers/iommu/liveupdate.c
> new file mode 100644
> index 000000000000..e98b92e41a96
> --- /dev/null
> +++ b/drivers/iommu/liveupdate.c
> @@ -0,0 +1,253 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +
> +/*
> + * Copyright (C) 2026, Google LLC
> + * Author: Samiullah Khawaja <skhawaja@google.com>
> + */
> +
> +/**
> + * DOC: IOMMU Live Update
> + *
> + * The IOMMU subsystem participates in the Live Update process to preserve its
> + * IOMMU domains and IOMMU specific state of preserved devices.
> + *
> + * File-Lifecycle-Bound (FLB) Data
> + * ===============================
> + *
> + * Preserved state of IOMMU HW needs to be restored during boot when the IOMMU is
> + * initialized and registered. The preserved IOMMU domains also need to be
> + * restored and associated with the preserved devices early during boot. For
> + * this reason, IOMMU subsystem uses LUO File-Lifecycle-Bound Data to store some
> + * state globally.
> + *
> + * During preservation of IOMMUFD into LUO, some of the state is stored in the
> + * IOMMU FLB so it can be restored during boot. Once the FDs are retrieved from LUO
> + * the restored state can be reassociated with the relevant IOMMUFDs.
> + *
> + * The FLB also contains the state of IOMMU HW that might be shared between
> + * multiple devices, domains and iommufds. This is restored early during boot
> + * and no re-association of this state is needed later.
> + *
> + * As the state is preserved using KHO, the FLB handler callbacks are called by
> + * LUO only when the KHO is enabled. So there is no need to check whether KHO is
> + * enabled in the callback implementation.
> + *
> + */
> +
> +#define pr_fmt(fmt)    "iommu: liveupdate: " fmt
> +
> +#include <linux/errno.h>
> +#include <linux/iommu-liveupdate.h>
> +#include <linux/iommu.h>
> +#include <linux/kexec_handover.h>
> +#include <linux/kho/block.h>
> +#include <linux/liveupdate.h>

Nit: IWYU, please include the headers used directly here (err.h,
export.h, io.h, mutex.h, panic.h, slab.h). Same for
<linux/errno.h> in include/linux/iommu-liveupdate.h.

> +
> +/**
> + * struct iommu_ser_set - Set of serialized objects of one type
> + * @bs: KHO block set holding the serialized objects
> + * @it: Iterator used to reserve new objects at the end of @bs
> + * @count: Number of reserved objects, including the deleted ones
> + * @head_pa: Field of struct iommu_flb_ser that records the head of @bs
> + */
> +struct iommu_ser_set {
> +	struct kho_block_set bs;
> +	struct kho_block_set_it it;
> +	u64 count;
> +	u64 *head_pa;
> +};
> +
> +struct iommu_flb_obj {
> +	/* Protects the serialized state and the object sets */
> +	struct mutex lock;
> +	struct iommu_flb_ser *ser;
> +
> +	struct iommu_ser_set iommu_set;
> +	struct iommu_ser_set domain_set;
> +	struct iommu_ser_set device_set;
> +};
> +
> +/*
> + * Restore a set of serialized objects from the previous kernel. The objects
> + * are read using the size recorded by the previous kernel in their header,
> + * which must be at least @min_size, the size of the first layout of the
> + * object.
> + *
> + * Failure to restore preserved IOMMU state is considered fatal. This is
> + * because the IOMMU translations for preserved IOMMUs were kept enabled in the
> + * previous kernel and the preserved devices have their IOMMU domains still
> + * present. Not being able to restore means that the memory mapped into
> + * preserved domains might be already corrupted by the preserved devices.
> + */
> +static void iommu_ser_set_restore(struct iommu_ser_set *set, u64 head_pa,
> +				  size_t min_size)
> +{
> +	size_t entry_size = min_size;
> +	struct kho_block_set_it it;
> +	struct iommu_hdr_ser *hdr;
> +
> +	if (head_pa) {
> +		struct kho_block_header_ser *block = phys_to_virt(head_pa);
> +
> +		hdr = (void *)(block + 1);
> +		entry_size = hdr->size;
> +	}

kho_block_set requires a uniform entry_size across all entries, so 
storing {iommu,domain,device}_ser_size once in struct iommu_flb_ser 
(like pci_ser.dev_ser_size) avoids duplicating size in every entry and 
peeking into kho_block_header_ser layout before kho_block_set_restore().

> +
> +	if (entry_size < min_size ||
> +	    entry_size > KHO_BLOCK_SIZE - sizeof(struct kho_block_header_ser))
> +		goto err_fatal;
> +
> +	kho_block_set_init(&set->bs, entry_size);
> +	if (kho_block_set_restore(&set->bs, head_pa))
> +		goto err_fatal;
> +
> +	/* No features are defined yet */
> +	kho_block_set_it_init(&it, &set->bs);
> +	while ((hdr = kho_block_set_it_read_entry(&it))) {
> +		if (hdr->features)
> +			goto err_fatal;
> +	}
> +
> +	return;
> +
> +err_fatal:
> +	panic("Failed to restore IOMMU Live Update FLB\n");
> +}

Please also reject unknown hdr->flags (e.g. hdr->flags & 
~IOMMU_SER_FLAG_DELETED), and include which set failed and why 
(entry_size, kho_block_set_restore() error, or hdr->features/flags) in 
the panic message so failures are debuggable.

> +
> +static void iommu_liveupdate_flb_free(struct iommu_flb_obj *obj)
> +{
> +	kho_block_set_destroy(&obj->domain_set.bs);
> +	kho_block_set_destroy(&obj->device_set.bs);
> +	kho_block_set_destroy(&obj->iommu_set.bs);
> +
> +	mutex_destroy(&obj->lock);
> +	kfree(obj);
> +}
> +
> +static int iommu_liveupdate_flb_preserve(struct liveupdate_flb_op_args *argp)
> +{
> +	struct iommu_flb_obj *obj;
> +	struct iommu_flb_ser *ser;
> +
> +	/* obj exists only in the current kernel to track preserved state */
> +	obj = kzalloc_obj(*obj, GFP_KERNEL);
> +	if (!obj)
> +		return -ENOMEM;
> +
> +	/* ser is allocated via KHO and will survive the kexec */
> +	ser = kho_alloc_preserve(sizeof(*ser));
> +	if (IS_ERR(ser)) {
> +		kfree(obj);
> +		return PTR_ERR(ser);
> +	}
> +
> +	mutex_init(&obj->lock);
> +	obj->ser = ser;
> +	ser->version = IOMMU_LUO_FLB_VERSION;
> +
> +	kho_block_set_init(&obj->domain_set.bs, sizeof(struct iommu_domain_ser));
> +	obj->domain_set.head_pa = &ser->domain_block_phys;
> +	kho_block_set_init(&obj->device_set.bs, sizeof(struct iommu_device_ser));
> +	obj->device_set.head_pa = &ser->device_block_phys;
> +	kho_block_set_init(&obj->iommu_set.bs, sizeof(struct iommu_hw_ser));
> +	obj->iommu_set.head_pa = &ser->iommu_block_phys;
> +
> +	argp->obj = obj;
> +	argp->data = virt_to_phys(ser);
> +	return 0;
> +}
> +
> +static void iommu_liveupdate_flb_unpreserve(struct liveupdate_flb_op_args *argp)
> +{
> +	struct iommu_flb_obj *obj = argp->obj;
> +
> +	kho_unpreserve_free(obj->ser);
> +	iommu_liveupdate_flb_free(obj);
> +}
> +
> +static void iommu_liveupdate_flb_finish(struct liveupdate_flb_op_args *argp)
> +{
> +	struct iommu_flb_obj *obj = argp->obj;
> +
> +	folio_put(virt_to_folio(obj->ser));
> +	iommu_liveupdate_flb_free(obj);
> +}
> +
> +static int iommu_liveupdate_flb_retrieve(struct liveupdate_flb_op_args *argp)
> +{
> +	struct iommu_flb_obj *obj;
> +	struct iommu_flb_ser *ser;
> +
> +	obj = kzalloc_obj(*obj, GFP_KERNEL);
> +	if (!obj) {
> +		/*
> +		 * If retrieve fails, the finish path won't be called as
> +		 * can_finish() will fail, preventing the restore.
> +		 */
> +		return -ENOMEM;
> +	}

Better to panic() directly here, matching  pci_flb_retrieve() and the 
rest of this function.

> +
> +	/* Data must be present and valid from the previous kernel */
> +	if (!kho_restore_folio(argp->data))
> +		panic("Failed to restore IOMMU Live Update FLB\n");
> +
> +	ser = phys_to_virt(argp->data);

Calling kho_restore_free(obj->ser) in finish() would match pci_flb and 
kho_block_set_destroy().

> +
> +	/*
> +	 * FLB version mismatch is considered fatal for security reasons for
> +	 * now. Check it before restoring the arrays, as their layout depends
> +	 * on the version.
> +	 */
> +	if (ser->version != IOMMU_LUO_FLB_VERSION)
> +		panic("Incoming IOMMU FLB version (v%llu) is incompatible with this kernel (v%d)\n",
> +		      ser->version, IOMMU_LUO_FLB_VERSION);
> +
> +	mutex_init(&obj->lock);
> +	obj->ser = ser;
> +
> +	iommu_ser_set_restore(&obj->domain_set, ser->domain_block_phys,
> +			      offsetofend(struct iommu_domain_ser, restored_domain));
> +	iommu_ser_set_restore(&obj->device_set, ser->device_block_phys,
> +			      offsetofend(struct iommu_device_ser, reserved));
> +	iommu_ser_set_restore(&obj->iommu_set, ser->iommu_block_phys,
> +			      offsetofend(struct iommu_hw_ser, reserved));
> +	argp->obj = obj;
> +	return 0;

define IOMMU_{DOMAIN,DEVICE,HW}_SER_MIN_SIZE in 
include/linux/kho/abi/iommu.h (like PCI_DEV_SER_MIN_SIZE) instead of 
hardcoding offsetofend() here.

> +}
> +
> +static struct liveupdate_flb_ops iommu_flb_ops = {
> +	.preserve = iommu_liveupdate_flb_preserve,
> +	.unpreserve = iommu_liveupdate_flb_unpreserve,
> +	.retrieve = iommu_liveupdate_flb_retrieve,
> +	.finish = iommu_liveupdate_flb_finish,
> +};

const and .owner = this_module.

> +
> +static struct liveupdate_flb iommu_flb = {
> +	.compatible = IOMMU_LUO_FLB_COMPATIBLE,
> +	.ops = &iommu_flb_ops,
> +};
> +
> +/**
> + * iommu_liveupdate_register_flb() - Register IOMMU Live Update FLB
> + * @handler: Live Update file handler to associate FLB with
> + *
> + * Register a Live Update FLB for IOMMU state preservation with the file
> + * handler.
> + *
> + * Return: 0 on success, or negative error code.
> + */
> +int iommu_liveupdate_register_flb(struct liveupdate_file_handler *handler)
> +{
> +	return liveupdate_register_flb(handler, &iommu_flb);
> +}
> +EXPORT_SYMBOL_GPL(iommu_liveupdate_register_flb);
> +
> +/**
> + * iommu_liveupdate_unregister_flb() - Unregister IOMMU Live Update FLB
> + * @handler: Live Update file handler to associate FLB with
> + */
> +void iommu_liveupdate_unregister_flb(struct liveupdate_file_handler *handler)
> +{
> +	liveupdate_unregister_flb(handler, &iommu_flb);
> +}
> +EXPORT_SYMBOL_GPL(iommu_liveupdate_unregister_flb);
> diff --git a/include/linux/iommu-liveupdate.h b/include/linux/iommu-liveupdate.h
> new file mode 100644
> index 000000000000..d12fe34ee83e
> --- /dev/null
> +++ b/include/linux/iommu-liveupdate.h
> @@ -0,0 +1,28 @@
> +/* SPDX-License-Identifier: GPL-2.0 */
> +
> +/*
> + * Copyright (C) 2026, Google LLC
> + * Author: Samiullah Khawaja <skhawaja@google.com>
> + */
> +
> +#ifndef _LINUX_IOMMU_LIVEUPDATE_H
> +#define _LINUX_IOMMU_LIVEUPDATE_H
> +
> +#include <linux/iommu.h>
> +#include <linux/liveupdate.h>
> +#include <linux/kho/abi/iommu.h>
> +
> +#ifdef CONFIG_IOMMU_LIVEUPDATE
> +int iommu_liveupdate_register_flb(struct liveupdate_file_handler *handler);
> +void iommu_liveupdate_unregister_flb(struct liveupdate_file_handler *handler);
> +#else
> +static inline int iommu_liveupdate_register_flb(struct liveupdate_file_handler *handler)
> +{
> +	return -EOPNOTSUPP;
> +}
> +
> +static inline void iommu_liveupdate_unregister_flb(struct liveupdate_file_handler *handler)
> +{
> +}
> +#endif
> +#endif /* _LINUX_IOMMU_LIVEUPDATE_H */
> diff --git a/include/linux/kho/abi/iommu.h b/include/linux/kho/abi/iommu.h
> new file mode 100644
> index 000000000000..c643776b292d
> --- /dev/null
> +++ b/include/linux/kho/abi/iommu.h
> @@ -0,0 +1,208 @@
> +/* SPDX-License-Identifier: GPL-2.0 */
> +
> +/*
> + * Copyright (C) 2026, Google LLC
> + * Author: Samiullah Khawaja <skhawaja@google.com>
> + */
> +
> +#ifndef _LINUX_KHO_ABI_IOMMU_H
> +#define _LINUX_KHO_ABI_IOMMU_H
> +
> +#include <linux/bits.h>
> +#include <linux/compiler.h>
> +#include <linux/kho/abi/block.h>
> +#include <linux/types.h>
> +
> +/**
> + * DOC: IOMMU File-Lifecycle Bound (FLB) Live Update ABI
> + *
> + * This header defines the ABI for preserving IOMMU state across kexec using
> + * Live Update File-Lifecycle Bound (FLB) data.
> + *
> + * This interface is a contract. New fields can only be appended at the end of
> + * the serialization structs defined here. Any other modification constitutes
> + * a breaking change. Such changes require incrementing the version number in
> + * IOMMU_LUO_FLB_VERSION.
> + *
> + * Memory Layout of Serialization Structures:
> + * ==========================================
> + *
> + * Each serialized type (IOMMU, Domain, Device) is stored in a set of KHO
> + * serialization blocks (see include/linux/kho/abi/block.h). Each block starts
> + * with a struct kho_block_header_ser, followed by the serialized objects of
> + * the respective type. Blocks are linked through the next field of the header.
> + *
> + * Top Level (struct iommu_flb_ser):
> + * +---------------------------+
> + * | - iommu_block_phys        |
> + * | - domain_block_phys       |
> + * | - device_block_phys       |
> + * +---------------------------+
> + *
> + * For example see below the representation of the domain blocks.
> + *
> + * +---------------------------+   +---------------------------+
> + * | kho_block_header_ser      |-->| kho_block_header_ser      |--> NULL
> + * | - next                    |   | - next                    |
> + * | - count                   |   | - count                   |
> + * |                           |   |                           |
> + * | [ iommu_domain_ser ]      |   | [ iommu_domain_ser ]      |
> + * | [ iommu_domain_ser ]      |   | [ iommu_domain_ser ]      |
> + * | ...                       |   | ...                       |
> + * +---------------------------+   +---------------------------+
> + *
> + * Each object in a block starts with a common header (iommu_hdr_ser). The
> + * size in the header is the size of each object in the block, as written by
> + * the previous kernel, so the next kernel can read the objects even if their
> + * size has changed. The next kernel only accesses the fields covered by this
> + * size. The minimum size of an object is the end of the last field of the
> + * first layout of its struct, and smaller objects are rejected. A field
> + * appended later is only read if the size covers it.
> + *
> + * The features in the header, and in the driver specific state, record the
> + * optional features used by the preserved state. No features are defined
> + * yet, so objects with any feature set are rejected.
> + *
> + * For example, the layout of struct iommu_domain_ser is:
> + *
> + *   +-----------------------------+
> + *   | iommu_domain_ser            |
> + *   | +-------------------------+ |
> + *   | | hdr (iommu_hdr_ser)     | |
> + *   | | - ref_count             | |
> + *   | | - flags                 | |
> + *   | | - size                  | |
> + *   | | - features              | |
> + *   | +-------------------------+ |
> + *   | - top_table_phys            |
> + *   | - top_level                 |
> + *   | - max_vasz_lg2              |
> + *   | - sign_extend               |
> + *   | - restored_domain           |
> + *   +-----------------------------+
> + *
> + * This pattern applies identically to iommu_device_ser and iommu_hw_ser.
> + */
> +
> +#define IOMMU_LUO_FLB_COMPATIBLE "iommu-liveupdate"
> +#define IOMMU_LUO_FLB_VERSION 1
> +
> +/**
> + * enum iommu_type_ser - Type of the IOMMU being preserved
> + * @IOMMU_SER_TYPE_INVALID: Invalid type of IOMMU
> + *
> + * IOMMU type is stored in the IOMMU HW state to differentiate between various
> + * IOMMU HWs.
> + */
> +enum iommu_type_ser {
> +	IOMMU_SER_TYPE_INVALID,
> +};
> +
> +#define IOMMU_SER_FLAG_DELETED	BIT(0)
> +#define IOMMU_SER_FLAG_INCOMING	BIT(1)
> +
> +/**
> + * struct iommu_hdr_ser - Common header for all serialized IOMMU objects
> + * @ref_count: Reference count for the object
> + * @flags: Bitmask of IOMMU_SER_FLAG_* flags indicating object state
> + * @size: Size of the serialized object
> + * @features: Bitmask of object specific features used by the preserved state
> + */
> +struct iommu_hdr_ser {
> +	u32 ref_count;
> +	u32 flags;
> +	u32 size;
> +	u32 features;
> +} __packed;

Remove __packed here an below (or it will be removed by Tarun in the versioning 
support series).

> +
> +/**
> + * struct iommu_domain_ser - Serialized state of an IOMMU domain
> + * @hdr: Common object header
> + * @top_table_phys: Physical address of the top-level page table
> + * @top_level: Level of the top-level page table
> + * @max_vasz_lg2: Maximum number of bits the VA can contain
> + * @sign_extend: FEAT_SIGN_EXTEND is enabled for this domain
> + * @padding: Padding
> + * @restored_domain: Pointer to the restored domain (valid only after restore)
> + */
> +struct iommu_domain_ser {
> +	struct iommu_hdr_ser hdr;
> +	u64 top_table_phys;
> +	u64 top_level;
> +	u32 max_vasz_lg2;
> +	u8 sign_extend;
> +	u8 padding[3];
> +	/*
> +	 * Only written by the next kernel when it restores the domain. The
> +	 * previous kernel always leaves it zero, so no pointer is passed
> +	 * across kexec.
> +	 */
> +	struct iommu_domain *restored_domain;

Please don't put a raw pointer inside a KHO ABI struct (also struct 
iommu_domain isn't forward-declared in this header).

-- 
Pasha

