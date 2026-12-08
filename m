Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796757894;
	b=qx4Y/TbxObHrSJIFT/F4vleWqj4EWAyyIBOUns6+NeANAknhIHLXKLXl2JHRoylb9+WJ
	 3K+W17pfl+EUoikRrBOznbugoUmPwQMxyPGLpBgXqA3UJridgjvk1bV6htHwh9tf3apGw
	 zMP7EtAVKNJP0mf1pufP47o0VDi6FidDM9KsWgibSXT44q7ivDGCFHG92fmlB7KKQFaOU
	 DxajcW1uBus5pGBsTFlh50E57YovOXGjKEc/76VwF5s4r9yOrcXZ8kQ6s2TfoRk0hJSzf
	 S/brlBT2LnjuIHGDcQybrbDvY5jJ32S/5Z2PVUByeh1TYzHs00TLiQ7ORnUauX8FX3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796757894;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=aRhqnJHOY7LklEhsgJcWPOkbm9HlGXoMDpuchjT6F4w=;
	b=r1fAMQepNIDXwOThcu8o5i0eqh0ZZ92T10llixnFRnugUEdOeZiwdo9maUT49cg9tBxE
	 6py36/GyqKyk/m4HJyXcNE+sRs8EeGJzPOd/cx2bfsC2qpKKGkbre2p3G2ew9GddSmufW
	 d1Hy2V4d388TEsWdmlaIEOPCaJ8OjbM7O8zf2nNiSiMYUyycF9IZF0KpeKwoHG5F3vJca
	 01VHu1zdSL9LwaWGN6eG0dHqeFgtQt2RVbUq/i2wlIGrPsMDLmJaADuO2y0GGZQP7Kart
	 vgqyGsvDH6wU3DJvqhAGn0OoEtHTEZdZqBOl4qQi/lMfE937bQbd5cTul63d3juWA+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XLK8BF4M;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 965C3606A32D
	for <iommu@lists.linux.dev>; Tue,  8 Dec 2026 19:24:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 965C3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=XLK8BF4M
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb6860f867so6975e9.1
        for <iommu@lists.linux.dev>; Tue, 08 Dec 2026 11:24:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796757892; x=1797362692; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aRhqnJHOY7LklEhsgJcWPOkbm9HlGXoMDpuchjT6F4w=;
        b=XLK8BF4MwL9vFA1a5TqVxUgxjr48lvm8GE5f8iaj17zIRDX+vhhi1aekIGNMjGhSAh
         CTejWRQR3VbGu9SHEpmamab4V937+hFHjaUzh8t5Dqq8NIGZ8irvP22oa7oRaOOR6ALy
         DALEb2Fp9ivcJxSVK5CzrJzIiYyMRfnRo785bDY/mRIjxtiFnkRmsmuuHdWerPX24k3m
         rTkqTbd29zGq9bOcg8iM9tIQVTzXDxb5kAovZcNxYP1bUYVCV/zdkHFiDJfbk6ToL9Oa
         +JZ/te0AzxCejUg7PlZTijz1rTSqY75aH2CBIVd3bajdtYj9QvKqB/iQLWpJYa/7JLHr
         vsCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796757892; x=1797362692;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aRhqnJHOY7LklEhsgJcWPOkbm9HlGXoMDpuchjT6F4w=;
        b=i/Jwj7owVsdpDqEg4+LgXfzbRbMhzf7IoGAJpAOXGHZt8VosysL33yyf+kZs1tG+VB
         daB/tDkh7nli4Dyll9t+X7IgVaz9IA6w4Y821kGc0PvYMaf0rjRNb9ilXIQvWagVYIkJ
         sVM6eOHgTvvNkkw55btx0hyDuFGWvyJzLzKnMSAWo975QVFddSZY/it7FkKi9d4UGD7q
         Orpb/2uoMWZi9eUofGYMvu/Lver5Ne5Ps61d5JIz/wt7MgP8+gpTLG8Eu1zRP82MtguC
         PtCSzInu7jIY5QVItibwt6Fen1gEwU60XYH1/rAB0Qs52/IS64h+s9KHkfNXNSA4qm1D
         ivcA==
X-Forwarded-Encrypted: i=1; AL+hErGoZEpRjI6TqOl3ubCGF6W8/bVNjwuktC1X5zHLnlcO4xuufzk9Z15xjBesRRQvmyWu0k4Ajw==@lists.linux.dev
X-Gm-Message-State: APuU4Z+qIzH2gb47zBtV0NQlvOuwVCRL3M9e9BJFMnijuSaH+bXrjjZy
	MmhxZ8onbJcGP7u9nLlIGlXxD3po38Cxtbqz80jJqpnpMjgSxw+7kSBowM36sigJIT/GZYsZ89a
	FevcqXg==
X-Gm-Gg: AZFdTZdHLz5hiVt5Rh6H2PCOpF1Z+h4c7FOhd0EK0LZIksK0cxX6byvtx+n4rroYoFq
	DGwDXJ2m4cVh+0KiN/mX+NpG8mVFuuEBTJlcfb8b+20maSxAz8dtxQRV02q6hkEgQO/iMHQmTQt
	BpK2Ymfpk/1wCn7L8IFLKdwsFWNArva7MhPIvMogKeDt45EsLP209zum9XNqoxNbfw6ksdRu2ff
	M+YeAmFsVVW7me3jH8toNMlle0LBa8Zz3+kdfwSUryt4hXSxXJff9aUO+NVhiIR8VWefGIfEIE8
	r+VMwlAvfezDSYRgce6tNZ8qmQRSN9W2GSdK6WDtckq+uiSFGUX9ynpHTqTUUx4ey9qFF5jndf9
	z0MK2WupcHZmBMp5qqtgQ4tu1QEVgv+uIsDyjWdT/DvVEnvpsHqnm2AMc9YYsNcimZVpbdofnrm
	7vNZZsa9XLiIHOKAD633YePk/DbpE71AshqDHHV6n8oktxS22/1OqJD1EuIOVUpOit+FdN3CKzM
	CaBrs4rl6kt4lynqZUYZ4462yEi3S8lGNK6/9Ejbg8EA/zq6xg9y5dgEURlg6bI5zBiWY4f+p98
	7jCDVQ+q/ssbB9lzWmqIw2ijRYKwmvkBOOqP5ms9LYIw4hz02lxJT6xbEIvCfbLAWUGO3FjLLda
	61gqfqe0smahyYKU=
X-Received: by 2002:a7b:c7c6:0:b0:4bb:eada:44cd with SMTP id 5b1f17b1804b1-4bc0eef593dmr27225e9.20.1796757891280;
        Tue, 08 Dec 2026 11:24:51 -0800 (PST)
Received: from google.com (160.193.189.35.bc.googleusercontent.com. [35.189.193.160])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e023ca73ffsm1025743f8f.7.2026.12.08.11.24.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:24:49 -0800 (PST)
Date: Tue, 8 Dec 2026 19:24:46 +0000
From: Mostafa Saleh <smostafa@google.com>
To: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>, iommu@lists.linux.dev,
	linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	Prakash Gupta <prakash.gupta@oss.qualcomm.com>, praan@google.com,
	jgg@ziepe.ca
Subject: Re: [PATCH RFC] iommu/arm-smmu: allow per-impl capability override
 and prot masking
Message-ID: <axhZfqgvg8D2Enkn@google.com>
References: <20261201-vfio_non_coherent-v1-1-0e6f78e111bb@oss.qualcomm.com>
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
In-Reply-To: <20261201-vfio_non_coherent-v1-1-0e6f78e111bb@oss.qualcomm.com>

On Tue, Dec 01, 2026 at 09:26:33PM +0530, Bibek Kumar Patro wrote:
> An SMMU can expose non-coherent translation interfaces while cache
> coherency is managed outside the IOMMU driver. Such instances do not set
> ARM_SMMU_FEAT_COHERENT_WALK, causing arm_smmu_capable() to reject
> IOMMU_CAP_CACHE_COHERENCY and preventing VFIO and iommufd binding.
> 
> iommufd also sets IOMMU_CACHE for its mappings. On a non-coherent
> interconnect, io-pgtable translates this into Normal WB-RA-WA,
> Inner-Shareable attributes that request snoops the interconnect cannot
> provide.
> 
> Add implementation hooks for overriding capability queries and masking
> unsupported protection flags. Apply the protection mask only when
> ARM_SMMU_FEAT_COHERENT_WALK is absent, preserving the existing behavior
> for coherent instances.
> 
> Wire the hooks into qcom_smmu_500_impl and mask IOMMU_CACHE for
> non-coherent instances. Export arm_smmu_capable() for use as the default
> fallback.
> 
> Signed-off-by: Prakash Gupta <prakash.gupta@oss.qualcomm.com>
> Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
> ---
> On QCOM devices that are not DMA-coherent: the interconnect between 
> the device and memory does not keep CPU caches and device-visible memory
> consistent. Such a device can still support valid IOMMU translation
> and isolation, but the current VFIO/iommufd capability check requires
> IOMMU_CAP_CACHE_COHERENCY, which these devices cannot report, so they
> fail to bind. This is not specific to any one userspace framework;
> any userspace driver capable of performing the required cache
> maintenance faces the same restriction.
> 
>                   USERSPACE  (setup, one-time)
>     +---------------------------------------------------+
>     |              Userspace device driver              |
>     +---------------------------------------------------+
>         Discover / request              Request DMA
>         non-coherent mode                mapping
>              |                              |
>              +--------------+   +-----------+
>                             |   |
>                    ioctl(VFIO / iommufd)
>   -------------------------|----- USER / KERNEL --------
>                             v
>       +-------------------------------------------------+
>       | VFIO / iommufd device binding                   |
>       |  - authorize userspace-managed coherency (*)    |
>       |  - pin pages, build DMA mapping                 |
>       +-------------------------------------------------+
>                             |
>                  Programs translation and
>                  access permissions
>                             v
>                       +--------------+
>                       |     SMMU     |
>                       |  IOVA -> PA  |
>                       +--------------+
> 
>       (*) Only required when the device is not DMA-coherent;
>           coherent devices bind without this step.
> 
>               USERSPACE  (steady state, per operation)
>     +---------------------------------------------------+
>     |              Userspace device driver              |
>     +---------------------------------------------------+
>         CPU load/store +              (DMA proceeds using
>         DC CVAC / DC CIVAC             the mapping built
>         - no further ioctl             above)
>              |                              |
>              v                              v
>       +----------------+          +----------------------+
>       |  CPU / CPU     |          |  Device -> SMMU ->   |
>       |  cache         |          |  memory (translated  |
>       |                |          |  DMA access)         |
>       +-------+--------+          +----------+-----------+
>               |                              |
>               +---------------+--------------+
>                               |
>                               v
>                   +-------------------------+
>                   |  Memory / interconnect  |
>                   +-------------------------+
> 
> Where coherency needs to be applied:
> 
>  - Before the device reads CPU-written data (including descriptor
>    fields), the CPU must clean those cache lines, ordered ahead of
>    publishing ownership (e.g. before a doorbell write).
>  - Before the CPU reads device-written data or status/descriptor
>    updates, it must invalidate its stale cache lines over that
>    region.
>  - Cache-line-shared objects cannot be blindly cleaned or
>    invalidated while a neighbor on the same line is device-owned.
> 
> How coherent DMA handles this inherently:
> 
> A DMA-coherent device sits on an interconnect that snoops CPU caches,
> so hardware keeps the CPU-cache and device-visible views consistent
> without software cache maintenance. "dma-coherent" in firmware
> describes this hardware property; it does not create it, and
> declaring it on hardware that lacks it suppresses required
> maintenance and causes stale reads. Coherent DMA still needs memory
> barriers around ownership handoff - only the cache clean/invalidate
> step becomes unnecessary.
> 
> IOMMU_CACHE is a separate, page-table-level attribute: it tells the
> IOMMU what memory type and shareability to encode in a mapping, not
> whether the device's DMA is cache-coherent. It must not be set on an
> interconnect that cannot honor those attributes, regardless of
> whether the device is DMA-coherent.
> 
> Existing alternatives fall short of a native, isolated userspace
> driver:
> 
>  - AF_XDP: DMA sync stays in the kernel driver path; no native
>    userspace driver with direct device access.
>  - Generic UIO: MMIO/interrupt access only, no VFIO/iommufd-style
>    IOVA mapping and isolation ABI.
>  - VFIO no-IOMMU and out-of-tree non-cacheable remapping both drop
>    IOMMU isolation or rely on an unsuitable production ABI:
>    (https://github.com/nxp-qoriq/dpdk-extras/tree/main/linux/kpage_ncache)
> 
> VFIO/iommufd is not merely a conduit to the SMMU. It is the only
> kernel mechanism giving userspace an isolated, pinned DMA mapping,
> it owns the IOMMU_CAP_CACHE_COHERENCY check that blocks binding
> today, and it sets the IOMMU page-table memory-type attributes for
> the mapping - a kernel-only operation independent of what userspace
> later does for its own cache lines. Any per-device opt-in
> authorization has to live in VFIO/iommufd's binding lifecycle for
> the same reason: it is the only place that decides whether the
> device is exposed to userspace at all.
> 
> This proposal -
> 1. Keeps IOMMU page-table-walk coherency kernel-owned, unrelated to
>    device DMA coherency.
> 2. Targets the VFIO/iommufd binding check, which requires
>    cache-coherent DMA operation even for a device that supports valid
>    translated, isolated DMA. Removing the check alone is insufficient,
>    since the kernel must still mask mapping attributes (such as
>    IOMMU_CACHE) that the interconnect cannot honor.
> 3. Needs a handshake so the kernel confirms and authorizes userspace
>    coherency handling per device, instead of silently assuming
>    coherence.
> 
> The attached patch implements only the SMMU side of point 2 above:
> the capability override and IOMMU_CACHE masking. It does not
> implement the opt-in handshake of point 3, or any userspace-side
> cache maintenance (the CPU/cache path shown above) - that remains the
> userspace driver's responsibility once authorized, as illustrated
> by the examples below. This RFC is asking for direction on that
> handshake before it is written.
> 
> We are seeking feedback on an explicit, per-device opt-in model:
> 1. No change for devices/drivers using coherent DMA.
> 2. VFIO/iommufd exposes whether a device needs userspace-managed
>    coherency.
> 3. Userspace explicitly requests and is authorized for that mode
>    before binding.
> 4. Without authorization, today's behavior and failure mode are
>    unchanged.
> 5. Once authorized, the userspace driver owns all DMA-buffer and
>    descriptor cache maintenance for that device.

I have been looking into non-coherent device assignment with
VFIO-platform, and AFAIU, we need 2 things:
1) VFIO/IOMMUFD DMA ioctls to handle this case:
   There was a proposal on the list to do this [1] which basically
   does CMOs before/after DMA_MAP/UNMAP ioctls.

2) KVM hypervisor support:
   Series [1] had patches for x86, for arm64 it should be much easier
   as the hypervisor already does the required CMOs when FWB is not
   used as the guest CPU can map memory as NC anyway, so you'd need a
   change to disable FWB in that guest, based on
   kvm_arch_register_noncoherent_dma() for example, or fully disable
   FWB from the host [2].

   In Android I have a change to disable FWB for a VM with any device
   assigned [3], it's not ideal, but actually discovering if a device
   can issue non-coherent DMA or not is complicated, I had this
   discussion before with Jason [4].


So the direction forward, I'd suggest to be out of IOMMU drivers as
much as possible, and by making sure that the memory view is
consistent between all the parties, based on the changes above.
I'd guess this can be enabled initially for arm64 as it doesn't
require heavy changes in the hypervisor side.

[1] https://lore.kernel.org/all/20240507061802.20184-1-yan.y.zhao@intel.com/
[2] https://lore.kernel.org/all/20261023205610.1044532-20-oupton@kernel.org/
[3] https://android.googlesource.com/kernel/common/+/refs/heads/android17-6.18/arch/arm64/kvm/hyp/nvhe/pkvm.c#1017
[4] https://lore.kernel.org/all/20240820202138.GH3773488@nvidia.com/

Thanks,
Mostafa

> 
> Two examples of the userspace-side mechanism (neither implements
> this opt-in contract, and this RFC is not DPDK-specific):
>  - DPDK stmmac PMD, ARM64 DC CVAC/DC CIVAC at ownership transitions,
>    under review:
>    https://lore.kernel.org/all/20261114145539.2470711-1-pkiran@qti.qualcomm.com/
>  - enetfec (DPDK + UIO) cache maintenance:
>    https://mails.dpdk.org/archives/dev/2025-October/325443.html
> 
> To conclude, the intended outcome is not a general coherency bypass.
> It is a narrowly scoped, explicit, per-device contract that preserves
> IOMMU translation and isolation while allowing an authorized userspace
> driver to manage DMA-buffer coherency on hardware that cannot provide
> coherent DMA transactions.
> ---
>  drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c | 16 ++++++++++++++++
>  drivers/iommu/arm/arm-smmu/arm-smmu.c      | 18 +++++++++++++++++-
>  drivers/iommu/arm/arm-smmu/arm-smmu.h      | 24 ++++++++++++++++++++++++
>  3 files changed, 57 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
> index 795e8ec7e8fa..264f554ea7d3 100644
> --- a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
> +++ b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
> @@ -608,6 +608,20 @@ static int qcom_sdm845_smmu500_reset(struct arm_smmu_device *smmu)
>  	return ret;
>  }
>  
> +static bool qcom_smmu_500_capable(struct device *dev, enum iommu_cap cap)
> +{
> +	struct arm_smmu_master_cfg *cfg = dev_iommu_priv_get(dev);
> +
> +	switch (cap) {
> +	case IOMMU_CAP_CACHE_COHERENCY:
> +		if (!(cfg->smmu->features & ARM_SMMU_FEAT_COHERENT_WALK))
> +			return true;
> +		fallthrough;
> +	default:
> +		return arm_smmu_capable_default(dev, cap);
> +	}
> +}
> +
>  static const struct arm_smmu_impl qcom_smmu_v2_impl = {
>  	.init_context = qcom_smmu_init_context,
>  	.cfg_probe = qcom_smmu_cfg_probe,
> @@ -623,6 +637,8 @@ static const struct arm_smmu_impl qcom_smmu_500_impl = {
>  	.reset = arm_mmu500_reset,
>  	.write_s2cr = qcom_smmu_write_s2cr,
>  	.tlb_sync = qcom_smmu_tlb_sync,
> +	.capable = qcom_smmu_500_capable,
> +	.prot_mask = IOMMU_CACHE,
>  #ifdef CONFIG_ARM_SMMU_QCOM_DEBUG
>  	.context_fault = qcom_smmu_context_fault,
>  	.context_fault_needs_threaded_irq = true,
> diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu.c b/drivers/iommu/arm/arm-smmu/arm-smmu.c
> index 798ab2ed5369..324a9e729112 100644
> --- a/drivers/iommu/arm/arm-smmu/arm-smmu.c
> +++ b/drivers/iommu/arm/arm-smmu/arm-smmu.c
> @@ -1271,6 +1271,11 @@ static int arm_smmu_map_pages(struct iommu_domain *domain, unsigned long iova,
>  	if (!ops)
>  		return -ENODEV;
>  
> +	/* Non-coherent walkers cannot safely use cacheable page-table attributes. */
> +	if (smmu->impl && smmu->impl->prot_mask &&
> +	    !(smmu->features & ARM_SMMU_FEAT_COHERENT_WALK))
> +		prot &= ~smmu->impl->prot_mask;
> +
>  	arm_smmu_rpm_get(smmu);
>  	ret = ops->map_pages(ops, iova, paddr, pgsize, pgcount, prot, gfp, mapped);
>  	arm_smmu_rpm_put(smmu);
> @@ -1394,7 +1399,7 @@ static phys_addr_t arm_smmu_iova_to_phys(struct iommu_domain *domain,
>  	return ops->iova_to_phys(ops, iova);
>  }
>  
> -static bool arm_smmu_capable(struct device *dev, enum iommu_cap cap)
> +bool arm_smmu_capable_default(struct device *dev, enum iommu_cap cap)
>  {
>  	struct arm_smmu_master_cfg *cfg = dev_iommu_priv_get(dev);
>  
> @@ -1416,6 +1421,17 @@ static bool arm_smmu_capable(struct device *dev, enum iommu_cap cap)
>  	}
>  }
>  
> +bool arm_smmu_capable(struct device *dev, enum iommu_cap cap)
> +{
> +	struct arm_smmu_master_cfg *cfg = dev_iommu_priv_get(dev);
> +
> +	if (cfg->smmu->impl && cfg->smmu->impl->capable)
> +		return cfg->smmu->impl->capable(dev, cap);
> +
> +	return arm_smmu_capable_default(dev, cap);
> +}
> +EXPORT_SYMBOL_GPL(arm_smmu_capable);
> +
>  static
>  struct arm_smmu_device *arm_smmu_get_by_fwnode(struct fwnode_handle *fwnode)
>  {
> diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu.h b/drivers/iommu/arm/arm-smmu/arm-smmu.h
> index 26d2e33cd328..edeb08fb33cf 100644
> --- a/drivers/iommu/arm/arm-smmu/arm-smmu.h
> +++ b/drivers/iommu/arm/arm-smmu/arm-smmu.h
> @@ -455,8 +455,32 @@ struct arm_smmu_impl {
>  	void (*write_s2cr)(struct arm_smmu_device *smmu, int idx);
>  	void (*write_sctlr)(struct arm_smmu_device *smmu, int idx, u32 reg);
>  	void (*probe_finalize)(struct arm_smmu_device *smmu, struct device *dev);
> +	/**
> +	 * @capable: Per-implementation override for iommu_cap queries.
> +	 *
> +	 * When set, arm_smmu_capable() calls this hook instead of the
> +	 * default COHERENT_WALK / DEV_DMA_COHERENT feature check. The
> +	 * hook receives the full arm_smmu_master_cfg so it can inspect
> +	 * smmu->features (e.g. ARM_SMMU_FEAT_COHERENT_WALK) to decide
> +	 * whether to override or delegate back to arm_smmu_capable().
> +	 */
> +	bool (*capable)(struct device *dev, enum iommu_cap cap);
> +	/**
> +	 * @prot_mask: IOMMU_* protection bits to clear in
> +	 * arm_smmu_map_pages() before the flags reach io-pgtable.
> +	 *
> +	 * Applied only when ARM_SMMU_FEAT_COHERENT_WALK is absent on the
> +	 * SMMU instance, so coherent platforms that share the same impl
> +	 * are not affected. Non-coherent instances set IOMMU_CACHE here
> +	 * to prevent arm_lpae_prot_to_pte() from selecting WB+IS
> +	 * attributes on an interconnect that cannot honour them.
> +	 */
> +	int prot_mask;
>  };
>  
> +bool arm_smmu_capable(struct device *dev, enum iommu_cap cap);
> +bool arm_smmu_capable_default(struct device *dev, enum iommu_cap cap);
> +
>  #define INVALID_SMENDX			-1
>  #define cfg_smendx(cfg, fw, i) \
>  	(i >= fw->num_ids ? INVALID_SMENDX : cfg->smendx[i])
> 
> ---
> base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
> change-id: 20261201-vfio_non_coherent-7ad5a9908d1e
> 
> Best regards,
> --  
> Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
> 
