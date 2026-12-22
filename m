Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797903679;
	b=zbmvrj3kxIbZWyFL0BXVImrbVMvNaYTz7xVZil6kQvwo6q9SODN44VFgSyJ8a7HEeKQw
	 pEl3GIuwA68yELqnI32kNa9cOdftmctEbx7PDiWdAhch5TnJRM/IV6OPMp/X71lsMj+Pu
	 t22b/15/wi61ERRHgo49g48ru5vhwX6A3VJbTmCJZI7OVQg0i0q2V3W2WJjFj2sQgqdyI
	 /LRGg53HjOlddeUKW4TYRtiRSuQ+ZCk66ftNfl6pn8nopw/oDHFkd4HxjsHoBKlIJgcXh
	 DuBTrDsc8l+yYwox2TsCwK9kKTVvIwSkG9cf0rzgchM0CtENTxLO53+QQFjmzTqtRcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797903679;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=JxeJBEPMdyJsyWSVFlPhSQGPSrGFclIdpVEFY5Zic5w=;
	b=zJ0No6EEBuMJEobuxxZXPFk+BdQEYtVMRlhf3QahA/WQu4hatswHmhTcQzrwtI7wZP59
	 auBipDCbQ6/GQYwiTJDS3W9rySjOLYUltAB2MDM5eDMzfwMBQo5ctfia9wodPxslCayNN
	 mGqiZOfv189kAL7d8uO5guX8Q6GjeVSby/bCs8r/gs5oEbYyXE2nuZdFbXlz/gXqkdyQ5
	 oGDd4JpsJrqYc0otDlRV4KxKc4Vy7IjYz4DWTtzGkzLIJwbHrNQeFwZT4nYLJioLdqwVE
	 BD6ht8y5dxt2deURw/KnfeAYac/kXgLNI+KUJNzHy7rul3f6aa/kDfPQT7MiscO0v5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="mU5v0Q/3";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C70FB606A687;
	Tue, 22 Dec 2026 01:41:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mU5v0Q/3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D2AFE1F000DA;
	Tue, 22 Dec 2026 01:41:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797903679;
	bh=JxeJBEPMdyJsyWSVFlPhSQGPSrGFclIdpVEFY5Zic5w=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=mU5v0Q/3eZ4dtSjLkY9p6vJsdPhWD/0uhl7vHnQV4V45pwSxeJmZ6457b7voVhupO
	 hfuNyCtyH47WjteCNg2M5OY08YObyop0J9YS9qghyJyi69RfxGP4670dzW7yoAMjGD
	 seec1Rp7wudgGK4Cyo6q08WYFbOxXW3uuWxziyzZt+YFRNet+F+fpGx9ETG/VAHIkO
	 kFCkJ3yQhpB71vA3CeevIgX5dp/qVoRhZEdIYOovikxbHutxTf/h1SM7dotcWxtzhG
	 fAF96UJxpjp8ZQUsEi/+O4h5AvuCVW3iOJW2bC/7lPaWYJ/YBi6o9bZrZbgls0RewV
	 xS2J1nYaHIA+g==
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
Subject: Re: [PATCH v9 07/18] iommu/vt-d: Implement device and iommu
 preserve/unpreserve ops
From: Pasha Tatashin <tatashin@kernel.org>
To: Samiullah Khawaja <skhawaja@google.com>
Cc: Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>, 
 Lu Baolu <baolu.lu@linux.intel.com>, Jason Gunthorpe <jgg@ziepe.ca>, 
 David Woodhouse <dwmw2@infradead.org>, Robin Murphy <robin.murphy@arm.com>, 
 Kevin Tian <kevin.tian@intel.com>, Alex Williamson <alex@shazbot.org>, 
 Shuah Khan <shuah@kernel.org>, iommu@lists.linux.dev, 
 linux-kernel@vger.kernel.org, kvm@vger.kernel.org, 
 Pratyush Yadav <pratyush@kernel.org>, 
 Pasha Tatashin <pasha.tatashin@soleen.com>, 
 David Matlack <dmatlack@google.com>, 
 Andrew Morton <akpm@linux-foundation.org>, 
 Pranjal Shrivastava <praan@google.com>, Vipin Sharma <vipinsh@google.com>, 
 Ankit Soni <Ankit.Soni@amd.com>, Nicolin Chen <nicolinc@nvidia.com>, 
 John Starks <dev@jstarks.net>, Pasha Tatashin <tatashin@kernel.org>
In-Reply-To: <20261214011648.1324877-8-skhawaja@google.com>
References: <20261214011648.1324877-1-skhawaja@google.com>
 <20261214011648.1324877-8-skhawaja@google.com>
Date: Mon, 21 Dec 2026 20:41:08 -0500
Message-Id: <179790366835.2593083.9315688057886362367.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=14862; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=tIKUQFjOHKV0yAWByh1kEdEl2rhyJBOnG93X9fk3A8c=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrKdU44ddWFnKkQFNM3HF498PkoWnCUraFLUzq2
 IOzyyNx3JOJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCaynVOAAKCRC7dyhM23N6
 3pasD/40uQUsLtr0KbJomD1xmWG+5W1ZifAfGmhijobAAGq2dsq/QYz952YLAd2I37zYrKk4/US
 CxPQLsLBEJkkR52a6h14A3OVkpaT5KdfUl2YYXRO8ouN/fgGgPl81BDq3TKpbO+nOO0QMoyzFXB
 P7vnMXTLCIETJXp653YkcoIU6qGg3G/F0J6qyKhlxGHFo5jPn7q9nyqzG4qSJ/vVii/HqvUC9iX
 Sixp3Ww9hvfBvmCjw/Z1Qs3opKMkyNF9rzm4TWr3NHKG8xHwlWL9RbFIUOVZT05Z3lBvIVCHMZC
 l+Y1L5IHANSgwi0g82sKPPgX/GMjAvCw8Gmw+6Qcv2fL0bCkcREqbIELDBMr31sv6jntPqseDeP
 UGh6CROMJO3eeNJ2j0IJxg4YZTB9u60ibQcAuGAv7SpbgtMpaah+jphohLOdy9ZL31liDrzsOxk
 NzCwBbB+rxnyLcKzCa3WcXRz+c1E+1G3njJU8NilAxUyFgFMclOq8Y8tl/h2/zzFDrwIVorDp/Q
 9JrLXQ+vxH2etz1aaY5OA75rqNGClTeBnN6VfEO/Lb+SmDEb/QYRLjKeqDJUQNHQtmAmhwjOEZJ
 5r62naE3I5RYoK0K/9V9ykyQvW6/q31P3r2meRJLR16UIW3HvXDWnDSXoeZOOvQogNIzyNNfV4O
 RKEdMEqXaBciz5w==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569

> Add implementation of the device and iommu preservation in a separate
> file. Also set the device and iommu preserve/unpreserve ops in the
> struct iommu_ops.
> 
> Preservation is refused for devices where ATS is supported. Carrying an
> active ATS configuration across kexec would require adopting the ATS
> state in the PCI core and in the context entries, and handling the
> disable-to-enable, enable-to-disable and STU mismatch cases for a live
> device.
> 
> Note that the preserved iommu root table, context table and device pasid
> table will need cleanup as devices do not go through the release flow
> during kexec. So the stale entries need to be removed during shutdown.
> This is done in the next commit.
> 
> Signed-off-by: Samiullah Khawaja <skhawaja@google.com>
> Reviewed-by: Lu Baolu <baolu.lu@linux.intel.com>
> ---
>  MAINTAINERS                      |   8 +
>  drivers/iommu/intel/Makefile     |   1 +
>  drivers/iommu/intel/iommu.c      |   9 +-
>  drivers/iommu/intel/iommu.h      |  13 ++
>  drivers/iommu/intel/liveupdate.c | 253 +++++++++++++++++++++++++++++++
>  include/linux/kho/abi/iommu.h    |  29 ++++
>  6 files changed, 311 insertions(+), 2 deletions(-)
>  create mode 100644 drivers/iommu/intel/liveupdate.c
>
> diff --git a/MAINTAINERS b/MAINTAINERS
> index f4e578c99feb..b6cdab832bd9 100644
> --- a/MAINTAINERS
> +++ b/MAINTAINERS
> @@ -13696,6 +13696,14 @@ S:	Supported
>  T:	git git://git.kernel.org/pub/scm/linux/kernel/git/iommu/linux.git
>  F:	drivers/iommu/intel/
>  
> +INTEL IOMMU LIVEUPDATE (VT-d)
> +M:	Samiullah Khawaja <skhawaja@google.com>
> +M:	Lu Baolu <baolu.lu@linux.intel.com>
> +L:	iommu@lists.linux.dev
> +S:	Maintained
> +T:	git git://git.kernel.org/pub/scm/linux/kernel/git/iommu/linux.git
> +F:	drivers/iommu/intel/liveupdate.c

Add:
L: liveupdate@lists.linux.dev, and also 
C: irc://irc.oftc.net/liveupdate

also, do we want changes to drivers/iommu/intel/liveupdate.c go through 
liveupdate tree or iommu?  I would prefer for them to go through 
liveupdate tree.

> +
>  INTEL IPU BRIDGE
>  M:	Sakari Ailus <sakari.ailus@linux.intel.com>
>  M:	Dan Scally <dan.scally@ideasonboard.com>
> diff --git a/drivers/iommu/intel/Makefile b/drivers/iommu/intel/Makefile
> index ada651c4a01b..d38fc101bc35 100644
> --- a/drivers/iommu/intel/Makefile
> +++ b/drivers/iommu/intel/Makefile
> @@ -6,3 +6,4 @@ obj-$(CONFIG_INTEL_IOMMU_DEBUGFS) += debugfs.o
>  obj-$(CONFIG_INTEL_IOMMU_SVM) += svm.o
>  obj-$(CONFIG_IRQ_REMAP) += irq_remapping.o
>  obj-$(CONFIG_INTEL_IOMMU_PERF_EVENTS) += perfmon.o
> +obj-$(CONFIG_IOMMU_LIVEUPDATE) += liveupdate.o
> diff --git a/drivers/iommu/intel/iommu.c b/drivers/iommu/intel/iommu.c
> index 1a44c438603c..395a19613aee 100644
> --- a/drivers/iommu/intel/iommu.c
> +++ b/drivers/iommu/intel/iommu.c
> @@ -16,6 +16,7 @@
>  #include <linux/crash_dump.h>
>  #include <linux/dma-direct.h>
>  #include <linux/dmi.h>
> +#include <linux/iommu-liveupdate.h>
>  #include <linux/memory.h>
>  #include <linux/pci.h>
>  #include <linux/pci-ats.h>
> @@ -56,8 +57,6 @@ static int rwbf_quirk;
>   */
>  int intel_iommu_tboot_noforce;
>  
> -#define ROOT_ENTRY_NR (VTD_PAGE_SIZE/sizeof(struct root_entry))
> -
>  /*
>   * Take a root_entry and return the Lower Context Table Pointer (LCTP)
>   * if marked present.
> @@ -4080,6 +4079,12 @@ const struct iommu_ops intel_iommu_ops = {
>  	.is_attach_deferred	= intel_iommu_is_attach_deferred,
>  	.def_domain_type	= device_def_domain_type,
>  	.page_response		= intel_iommu_page_response,
> +#ifdef CONFIG_IOMMU_LIVEUPDATE
> +	.preserve_device	= intel_iommu_preserve_device,
> +	.unpreserve_device	= intel_iommu_unpreserve_device,
> +	.preserve_iommu		= intel_iommu_preserve,
> +	.unpreserve_iommu	= intel_iommu_unpreserve,
> +#endif
>  };
>  
>  static void quirk_iommu_igfx(struct pci_dev *dev)
> diff --git a/drivers/iommu/intel/iommu.h b/drivers/iommu/intel/iommu.h
> index 5b3d234ae265..a6c0ed55db30 100644
> --- a/drivers/iommu/intel/iommu.h
> +++ b/drivers/iommu/intel/iommu.h
> @@ -552,6 +552,8 @@ struct root_entry {
>  	u64     hi;
>  };
>  
> +#define ROOT_ENTRY_NR (VTD_PAGE_SIZE / sizeof(struct root_entry))
> +
>  /*
>   * low 64 bits:
>   * 0: present
> @@ -1305,6 +1307,17 @@ static inline int iopf_for_domain_replace(struct iommu_domain *new,
>  	return 0;
>  }
>  
> +#ifdef CONFIG_IOMMU_LIVEUPDATE
> +int intel_iommu_preserve_device(struct device *dev,
> +				struct iommu_device_ser *device_ser);
> +void intel_iommu_unpreserve_device(struct device *dev,
> +				   struct iommu_device_ser *device_ser);
> +int intel_iommu_preserve(struct iommu_device *iommu,
> +			 struct iommu_hw_ser *iommu_ser);
> +void intel_iommu_unpreserve(struct iommu_device *iommu,
> +			    struct iommu_hw_ser *iommu_ser);
> +#endif
> +
>  #ifdef CONFIG_INTEL_IOMMU_SVM
>  void intel_svm_check(struct intel_iommu *iommu);
>  struct iommu_domain *intel_svm_domain_alloc(struct device *dev,
> diff --git a/drivers/iommu/intel/liveupdate.c b/drivers/iommu/intel/liveupdate.c
> new file mode 100644
> index 000000000000..89335c2b9259
> --- /dev/null
> +++ b/drivers/iommu/intel/liveupdate.c
> @@ -0,0 +1,253 @@
> +// SPDX-License-Identifier: GPL-2.0-only
> +
> +/*
> + * Copyright (C) 2026, Google LLC
> + * Author: Samiullah Khawaja <skhawaja@google.com>
> + */
> +
> +#define pr_fmt(fmt)    "DMAR: liveupdate: " fmt
> +
> +#include <linux/kexec_handover.h>
> +#include <linux/liveupdate.h>
> +#include <linux/iommu-liveupdate.h>
> +#include <linux/module.h>
> +#include <linux/pci.h>
> +
> +#include "iommu.h"
> +#include "../iommu-pages.h"
> +
> +/* 2 tables per bus in scalable mode with upper table at odd bit */
> +#define CONTEXT_TABLE_PRESERVED_BIT(bus, devfn) (((bus) << 1) + ((devfn) >> 7))
> +static bool is_context_table_preserved(struct intel_iommu *iommu,
> +				       struct iommu_hw_ser *ser,
> +				       u8 bus, u8 devfn)
> +{
> +	return test_bit(CONTEXT_TABLE_PRESERVED_BIT(bus, devfn),
> +			(unsigned long *)&ser->intel.context_tables_bitmap[0]);
> +}
> +
> +static void unpreserve_context_table(struct intel_iommu *iommu,
> +				     struct iommu_hw_ser *ser,
> +				     u8 bus, u8 devfn)
> +{
> +	struct context_entry *context;
> +
> +	if (!is_context_table_preserved(iommu, ser, bus, devfn))
> +		return;
> +
> +	/*
> +	 * In the Intel IOMMU driver, context tables are never freed once they
> +	 * are allocated during runtime, as they can be shared across multiple
> +	 * devices. So taking the iommu lock here to protect against concurrent
> +	 * allocations inside iommu_context_addr() should be enough. Once the
> +	 * address is read, it is safe to use it without holding the lock.
> +	 */
> +	spin_lock(&iommu->lock);
> +	context = iommu_context_addr(iommu, bus, devfn, 0);
> +	spin_unlock(&iommu->lock);
> +	if (context) {
> +		iommu_unpreserve_pages(context);
> +		clear_bit(CONTEXT_TABLE_PRESERVED_BIT(bus, devfn),
> +			  (unsigned long *)&ser->intel.context_tables_bitmap[0]);
> +	}
> +}
> +
> +static int preserve_context_table(struct intel_iommu *iommu,
> +				  struct iommu_hw_ser *ser,
> +				  u8 bus, u8 devfn)
> +{
> +	struct context_entry *context;
> +	int ret;
> +
> +	/*
> +	 * The check and set of the context_tables_bitmap below is not atomic.
> +	 * This is fine as the IOMMU core serializes the preserve_device() and
> +	 * unpreserve() callbacks using the lock of its liveupdate FLB object.
> +	 * That lock is private to the IOMMU core, so it cannot be asserted here.
> +	 */
> +	if (is_context_table_preserved(iommu, ser, bus, devfn))
> +		return 0;
> +
> +	spin_lock(&iommu->lock);
> +	context = iommu_context_addr(iommu, bus, devfn, 0);
> +	spin_unlock(&iommu->lock);
> +
> +	/*
> +	 * Intel IOMMU context tables are never freed by the driver once
> +	 * allocated. It is safe to access the context pointer outside of the
> +	 * iommu->lock.
> +	 */
> +	if (context) {
> +		ret = iommu_preserve_pages(context);
> +		if (ret)
> +			return ret;
> +
> +		set_bit(CONTEXT_TABLE_PRESERVED_BIT(bus, devfn),
> +			(unsigned long *)&ser->intel.context_tables_bitmap[0]);
> +	}
> +
> +	return 0;
> +}
> +
> +static void unpreserve_iommu_context_tables(struct intel_iommu *iommu,
> +					    struct iommu_hw_ser *ser)
> +{
> +	int i;
> +
> +	for (i = 0; i < ROOT_ENTRY_NR; i++) {
> +		unpreserve_context_table(iommu, ser, i, 0);
> +
> +		if (!sm_supported(iommu))
> +			continue;
> +
> +		unpreserve_context_table(iommu, ser, i, 0x80);
> +	}
> +}
> +
> +static int preserve_iommu_context_tables(struct device_domain_info *info)
> +{
> +	struct iommu_hw_ser *iommu_ser;
> +	struct intel_iommu *iommu;
> +	int ret;
> +	int i;
> +
> +	/* IOMMU for this device should already be preserved. */
> +	iommu = info->iommu;
> +	iommu_ser = iommu_preserved_state(&iommu->iommu);
> +	if (!iommu_ser)
> +		return -EINVAL;
> +
> +	/*
> +	 * We could do preservation of context tables only for the bus of this
> +	 * device, but these devices can have PCI aliases, so context tables for
> +	 * those will also require preservation. Also unpreserve would require

Is this comment stale, in the previous patch you explicitly disasallow 
PCI DMA aliases.

> +	 * some kind of refcounting where the context table will only be
> +	 * unpreserved when the last device associated with it is unpreserved.
> +	 *
> +	 * This introduces unnecessary complication with minimum benefits as the
> +	 * unpreserved context tables will probably be recreated by the next
> +	 * kernel as these are all active devices. We follow simpler approach by
> +	 * just preserving the currently active context tables.
> +	 */
> +	for (i = 0; i < ROOT_ENTRY_NR; i++) {
> +		ret = preserve_context_table(iommu, iommu_ser, i, 0);
> +		if (ret)
> +			return ret;
> +
> +		if (!sm_supported(iommu))
> +			continue;
> +
> +		ret = preserve_context_table(iommu, iommu_ser, i, 0x80);
> +		if (ret)
> +			return ret;
> +	}
> +
> +	return 0;
> +}
> +
> +/**
> + * intel_iommu_preserve_device() - Intel IOMMU callback to preserve device state
> + * @dev: Target device
> + * @device_ser: Struct to populate with serialized device state
> + *
> + * Return: 0 on success, or negative error code.
> + */
> +int intel_iommu_preserve_device(struct device *dev,
> +				struct iommu_device_ser *device_ser)
> +{
> +	struct device_domain_info *info = dev_iommu_priv_get(dev);
> +	int ret;
> +
> +	if (!dev_is_pci(dev)) {
> +		dev_err(dev, "Cannot preserve non-PCI device\n");
> +		return -EOPNOTSUPP;
> +	}
> +
> +	if (dev_is_real_dma_subdevice(dev))
> +		return -EOPNOTSUPP;
> +
> +	if (!info || !info->domain)
> +		return -EINVAL;
> +
> +	if (info->ats_supported)
> +		return -EOPNOTSUPP;
> +
> +	/*
> +	 * intel_iommu_preserve() is only called once per IOMMU, when the first
> +	 * device behind it is preserved. The context tables are allocated on
> +	 * demand as devices are probed, so new context tables might have been
> +	 * allocated since then. Preserve all the currently allocated context
> +	 * tables every time a device is preserved, so the context tables of the
> +	 * device being preserved are always covered.
> +	 */
> +	ret = preserve_iommu_context_tables(info);
> +	if (ret)
> +		return ret;
> +
> +	device_ser->attachment.attachment_id = domain_id_iommu(info->domain,
> +							       info->iommu);
> +	return 0;
> +}
> +
> +/**
> + * intel_iommu_unpreserve_device() - Intel IOMMU callback to unpreserve device state
> + * @dev: Target device
> + * @device_ser: Struct containing serialized device state
> + */
> +void intel_iommu_unpreserve_device(struct device *dev,
> +				   struct iommu_device_ser *device_ser)
> +{
> +	/*
> +	 * The context tables preserved during device preservation, in the
> +	 * preserve_device() callback, might be shared with other devices, so
> +	 * those are unpreserved in the iommu unpreserve() callback. So this
> +	 * callback is kept empty.
> +	 *
> +	 * Once device PASID tables are preserved, the unpreservation of PASID
> +	 * tables will be added here.
> +	 */
> +}
> +
> +/**
> + * intel_iommu_preserve() - Intel IOMMU callback to preserve hardware state
> + * @iommu_dev: Generic IOMMU device handle
> + * @ser: Struct to populate with serialized hardware state
> + *
> + * Return: 0 on success, or negative error code.
> + */
> +int intel_iommu_preserve(struct iommu_device *iommu_dev,
> +			 struct iommu_hw_ser *ser)
> +{
> +	struct intel_iommu *iommu;
> +	int ret;
> +
> +	iommu = container_of(iommu_dev, struct intel_iommu, iommu);
> +
> +	ret = iommu_preserve_pages(iommu->root_entry);
> +	if (ret)
> +		return ret;
> +
> +	ser->intel.sm_enabled = sm_supported(iommu);
> +	ser->intel.phys_addr = iommu->reg_phys;
> +	ser->intel.root_table = __pa(iommu->root_entry);

Nit: use virt_to_phys(iommu->root_entry)

> +	ser->type = IOMMU_SER_TYPE_INTEL;
> +	ser->token = ser->intel.phys_addr;
> +
> +	return 0;
> +}
> +
> +/**
> + * intel_iommu_unpreserve() - Intel IOMMU callback to unpreserve hardware state
> + * @iommu_dev: Generic IOMMU device handle
> + * @ser: Struct containing serialized hardware state
> + */
> +void intel_iommu_unpreserve(struct iommu_device *iommu_dev,
> +			    struct iommu_hw_ser *ser)
> +{
> +	struct intel_iommu *iommu;
> +
> +	iommu = container_of(iommu_dev, struct intel_iommu, iommu);
> +
> +	unpreserve_iommu_context_tables(iommu, ser);
> +	iommu_unpreserve_pages(iommu->root_entry);
> +}
> diff --git a/include/linux/kho/abi/iommu.h b/include/linux/kho/abi/iommu.h
> index c643776b292d..e9910af7a634 100644
> --- a/include/linux/kho/abi/iommu.h
> +++ b/include/linux/kho/abi/iommu.h
> @@ -11,6 +11,7 @@
>  #include <linux/bits.h>
>  #include <linux/compiler.h>
>  #include <linux/kho/abi/block.h>
> +#include <linux/math.h>
>  #include <linux/types.h>
>  
>  /**
> @@ -90,12 +91,14 @@
>  /**
>   * enum iommu_type_ser - Type of the IOMMU being preserved
>   * @IOMMU_SER_TYPE_INVALID: Invalid type of IOMMU
> + * @IOMMU_SER_TYPE_INTEL: Intel VT-d IOMMU
>   *
>   * IOMMU type is stored in the IOMMU HW state to differentiate between various
>   * IOMMU HWs.
>   */
>  enum iommu_type_ser {
>  	IOMMU_SER_TYPE_INVALID,
> +	IOMMU_SER_TYPE_INTEL,
>  };
>  
>  #define IOMMU_SER_FLAG_DELETED	BIT(0)
> @@ -174,18 +177,44 @@ struct iommu_device_ser {
>  	u64 reserved[2];
>  } __packed;
>  
> +/* There are maximum 256 buses, so maximum 512 context tables */
> +#define VTD_PRESERVED_BITMAP_LONGS  DIV_ROUND_UP(512, BITS_PER_LONG_LONG)

Nit: use BITS_PER_TYPE(u64) to match u64 element type, also rename from 
longs to _u64

-- 
Pasha

