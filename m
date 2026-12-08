Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796737712;
	b=2TS7trijWLTvv7yGt5A6oMW+qoXi/kwUuW2JKNUq1BWQFEPEFKiWJzp2SClUJfiA6nTC
	 wOhxC+xP/szcHuU7SiyNXXQVNAUfO8mRIjrjdNGS3wuobjuguaVRlq4jB0x2uHUPNJl19
	 wNKPtsD8Rj6Bku1ucqHYGZJTah5rcEjtaTh8gZHPoW7ZlsOe1A5ID+Kns9qUg2Y/fFSmw
	 1hd2e6CMc5KGrdfm/dVkzkDV4eh2Nt2P8JswifiaY1fahCzXk/sMZnml+8bdEEMEfPZHY
	 RG3uNylb2stpDUlnAVaPZHDbubNgkCk6mDwevh2PM8AXk/NvTSxoPGE/5BIduEHFaRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737712;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=CNFXrTtV6SzvuW96iam21UIWviWRkGKN+pg4eIUnWfg=;
	b=ZHfR4F2ODr9fx0hMlN3TPoHApYyAvxX+WawGO7glC+SJdUOT5RoYKODN579wBiYhkT6D
	 3i64ScYGccqJsHmKyM5pjAid9ytg7BqTOaw2QiOx2OFgF22t+S5Xnvtm3CeywGW5ftTDl
	 bfDNMVNtkLha8VpcCcS6BoqBqbDOSsKHJ/WohXfrqu8oiYH4mS4g+c+OCIT/nDrIuGWjB
	 tTate2U7ei9Shhs4f7Avyuq3Altr4Lxw/279TtjTZXaVH293mNTb/v0iHt9Vg/5ADJk62
	 j8p5EeJjmIJzVauD3Mx5MM20aLKs0b2d22Uy1ZhUVnJdxuJsRy4NdoopJ8tzvV9bnvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b="Pj9U/wsJ";
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E44E1606A31D
	for <iommu@lists.linux.dev>; Tue,  8 Dec 2026 13:48:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E44E1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Pj9U/wsJ
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id D44D11476;
	Tue,  8 Dec 2026 05:48:26 -0800 (PST)
Received: from [10.57.91.164] (unknown [10.57.91.164])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 11D473F632;
	Tue,  8 Dec 2026 05:48:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796737709; bh=vVhVLaFhsiXMbYJabD1AQ3dhpG6RJPtriHCtpY86dW8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=Pj9U/wsJtt7BsfLzTTTmNumxjh6CRjuxGWEPA34ONwbA8nf268XHPQAq6hB//T6JO
	 8eMTWKG/16qkSTBVK1UlUjAYhWzvDa4J2wehCilu7a0dWNcPhQWsU41PfYKy6UVRQi
	 5Ew289f8G2MdPwN65zWWlrmSqkbXpDD88c+wZ9SY=
Message-ID: <24a7e7da-314d-422b-b3c7-05c4306c7fdd@arm.com>
Date: Tue, 8 Dec 2026 13:48:24 +0000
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
Subject: Re: [PATCH RFC] iommu/arm-smmu: allow per-impl capability override
 and prot masking
To: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
 "Joerg Roedel (AMD)" <joro@8bytes.org>, iommu@lists.linux.dev,
 linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 Prakash Gupta <prakash.gupta@oss.qualcomm.com>,
 Mostafa Saleh <smostafa@google.com>
References: <20261201-vfio_non_coherent-v1-1-0e6f78e111bb@oss.qualcomm.com>
 <cc994cf3-0b04-4a4d-8160-c5a823edafff@arm.com>
 <20261207134057.yngkc63jhirbg5zn@hu-bibekkum-hyd.qualcomm.com>
 <20261208092112.e6pfenbo5lrjrt5a@hu-bibekkum-hyd.qualcomm.com>
From: Robin Murphy <robin.murphy@arm.com>
Content-Language: en-GB
In-Reply-To: <20261208092112.e6pfenbo5lrjrt5a@hu-bibekkum-hyd.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 2026-12-08 9:21 am, Bibek Kumar Patro wrote:
> On Dec 07, Bibek Kumar Patro wrote:
>> On Dec 01, Robin Murphy wrote:
>>> On 2026-12-01 3:56 pm, Bibek Kumar Patro wrote:
>>>> An SMMU can expose non-coherent translation interfaces while cache
>>>> coherency is managed outside the IOMMU driver. Such instances do not 
>>>> set
>>>> ARM_SMMU_FEAT_COHERENT_WALK, causing arm_smmu_capable() to reject
>>>> IOMMU_CAP_CACHE_COHERENCY and preventing VFIO and iommufd binding.
>>>>
>>>> iommufd also sets IOMMU_CACHE for its mappings. On a non-coherent
>>>> interconnect, io-pgtable translates this into Normal WB-RA-WA,
>>>> Inner-Shareable attributes that request snoops the interconnect cannot
>>>> provide.
>>>>
>>>> Add implementation hooks for overriding capability queries and masking
>>>> unsupported protection flags. Apply the protection mask only when
>>>> ARM_SMMU_FEAT_COHERENT_WALK is absent, preserving the existing behavior
>>>> for coherent instances.
>>>
>>> Heck no. If you want an unsafe VFIO mode that allows userspace to 
>>> abuse a lack of coherency to leak stale kernel data from newly- 
>>> allocated pages, propose a VFIO interface for that. Do not hack 
>>> individual IOMMU drivers to just lie and claim somethning is safe 
>>> that isn't.
>>>
>>
>> Agree though, this is a hack which is to start a discussion.
>> Instead of lying about the device coherency, maybe
>> we can a introduce a new IOMMU_CAP_NONCOHERENT_USER_MANAGED
>> capability along with a vfio ioclt 
>> VFIO_DEVICE_FEATURE_DMA_COHERENCY_OVERRIDE
>> so to let userspace manage coherency.

Yes, this is for sure less impactful than noiommu, closer to 
unsafe_interrupts, but it must be an application-level opt-in since it 
requires specific application awareness - just permitting non-coherent 
devices to be assigned to existing VIFO applications where they cannot 
function correctly is nothing but a recipe for confusion and unnecessary 
bug reports.

>> And for the leak stale kernel data concern, arch_sync_dma_for_device() 
>> should be called for each pages as it's mapped,
>> where coherency is managed through userspace
>> (indicated through hwpt->user_managed_coherent, set whenever
>> IOMMU_CAP_NONCOHERENT_USER_MANAGED apability is used)

I guess conceptually it's like KVM without S2FWB, but with the benefit 
of being bounded by VFIO_MAP_DMA calls giving us exactly what memory to 
clean and when. However conversely since it's just regular userspace 
without such firm boundaries as VM exit/entry, we probably need to be 
very clear about what the ABI is for if such VFIO-mapped memory is 
subsequently written "out-of-band" by syscalls/signal handlers/etc., 
since if we end up having to do kernel-side cache maintenance anywhere 
_other_ than VFIO_MAP_DMA in order to preserve userspace's expectations, 
then that might get very invasive indeed.

>> something along similar lines...
>>
>> --- a/include/linux/iommu.h
>> +++ b/include/linux/iommu.h
>> @@ enum iommu_cap {
>>        IOMMU_CAP_PCI_ATS_SUPPORTED,
>> +       /* let userspace opt to manage coherency */
>> +       IOMMU_CAP_NONCOHERENT_USER_MANAGED,
>> };
>>
>> --- a/include/uapi/linux/vfio.h
>> +++ b/include/uapi/linux/vfio.h
>> @@
>> +/* to be used with VFIO_DEVICE_FEATURE_SET. to revoke close the 
>> device fd */
>> +#define VFIO_DEVICE_FEATURE_DMA_COHERENCY_OVERRIDE 16
>>
>> --- a/drivers/iommu/iommufd/device.c
>> +++ b/drivers/iommu/iommufd/device.c
>> @@ iommufd_bind_iommu(struct iommufd_device *idev,
>> +                             bool user_managed_coherency)
>> {
>> -       if (!device_iommu_capable(dev, IOMMU_CAP_CACHE_COHERENCY))
>> -               return -EINVAL;
>> +       if (!device_iommu_capable(dev, IOMMU_CAP_CACHE_COHERENCY)) {
>> +               if (!user_managed_coherency ||
>> +                   !device_iommu_capable(dev, 
>> IOMMU_CAP_NONCOHERENT_USER_MANAGED))
>> +                       return -EINVAL;
>> +               idev->user_managed_coherency = true;
>> +       }
>>
>> --- a/drivers/iommu/iommufd/hw_pagetable.c
>> +++ b/drivers/iommu/iommufd/hw_pagetable.c
>> @@ iommufd_hwpt_paging_alloc()
>>        hwpt->pasid_compat = flags & IOMMU_HWPT_ALLOC_PASID;
>> +       hwpt->user_managed_coherency = idev->user_managed_coherency;
>>
>> --- a/drivers/iommu/iommufd/pages.c
>> +++ b/drivers/iommu/iommufd/pages.c
>> @@ batch_to_domain()
>> +               if (batch->kind != BATCH_MMIO && domain->iommufd_hwpt &&
>> +                   domain->iommufd_hwpt->user_managed_coherency) {
>> +                       arch_sync_dma_for_device(cur_phys, next_iova - 
>> iova,
>> +                                                DMA_BIDIRECTIONAL);
>> +                       arch_sync_dma_flush();
>> +               }
>>                if (disable_large_pages)
>>                        rc = batch_iommu_map_small(domain, iova, 
>> cur_phys, ...
>>
>> there may be other iommu_map() sites in iommufd that would need the 
>> same treatment though.
>>
>> Is this interface similar to what you had in mind?
>> lmk your thoughts.
>>
>> Thanks & regards,
>> Bibek
>>
>>> Thanks,
>>> Robin.
>>>
>>>> Wire the hooks into qcom_smmu_500_impl and mask IOMMU_CACHE for
>>>> non-coherent instances. Export arm_smmu_capable() for use as the 
>>>> default
>>>> fallback.
>>>>
>>>> Signed-off-by: Prakash Gupta <prakash.gupta@oss.qualcomm.com>
>>>> Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
> 
> SOB order is correct (since prakash.gupta@oss.qualcomm.com is author)
> but currently author is incorrectly marked as bibek.patro@oss.qualcomm.com.
> I missed updating the patch author when preparing the series with b4
> tree as I noticed now.
> 
> I'll correct it in the next revision.

Erm, I rather hope you do not send another version of anything which 
could still be considered _this_ patch, unless you want another NAK... 
But indeed if you are co-authoring (or just co-submitting), please do 
take care to get the tags straight on your brand new and entirely 
different VFIO patch ;)

Thanks,
Robin.

>>>> ---
>>>> On QCOM devices that are not DMA-coherent: the interconnect between
>>>> the device and memory does not keep CPU caches and device-visible 
>>>> memory
>>>> consistent. Such a device can still support valid IOMMU translation
>>>> and isolation, but the current VFIO/iommufd capability check requires
>>>> IOMMU_CAP_CACHE_COHERENCY, which these devices cannot report, so they
>>>> fail to bind. This is not specific to any one userspace framework;
>>>> any userspace driver capable of performing the required cache
>>>> maintenance faces the same restriction.
>>>>
>>>>                  USERSPACE  (setup, one-time)
>>>>    +---------------------------------------------------+
>>>>    |              Userspace device driver              |
>>>>    +---------------------------------------------------+
>>>>        Discover / request              Request DMA
>>>>        non-coherent mode                mapping
>>>>             |                              |
>>>>             +--------------+   +-----------+
>>>>                            |   |
>>>>                   ioctl(VFIO / iommufd)
>>>>  -------------------------|----- USER / KERNEL --------
>>>>                            v
>>>>      +-------------------------------------------------+
>>>>      | VFIO / iommufd device binding                   |
>>>>      |  - authorize userspace-managed coherency (*)    |
>>>>      |  - pin pages, build DMA mapping                 |
>>>>      +-------------------------------------------------+
>>>>                            |
>>>>                 Programs translation and
>>>>                 access permissions
>>>>                            v
>>>>                      +--------------+
>>>>                      |     SMMU     |
>>>>                      |  IOVA -> PA  |
>>>>                      +--------------+
>>>>
>>>>      (*) Only required when the device is not DMA-coherent;
>>>>          coherent devices bind without this step.
>>>>
>>>>              USERSPACE  (steady state, per operation)
>>>>    +---------------------------------------------------+
>>>>    |              Userspace device driver              |
>>>>    +---------------------------------------------------+
>>>>        CPU load/store +              (DMA proceeds using
>>>>        DC CVAC / DC CIVAC             the mapping built
>>>>        - no further ioctl             above)
>>>>             |                              |
>>>>             v                              v
>>>>      +----------------+          +----------------------+
>>>>      |  CPU / CPU     |          |  Device -> SMMU ->   |
>>>>      |  cache         |          |  memory (translated  |
>>>>      |                |          |  DMA access)         |
>>>>      +-------+--------+          +----------+-----------+
>>>>              |                              |
>>>>              +---------------+--------------+
>>>>                              |
>>>>                              v
>>>>                  +-------------------------+
>>>>                  |  Memory / interconnect  |
>>>>                  +-------------------------+
>>>>
>>>> Where coherency needs to be applied:
>>>>
>>>> - Before the device reads CPU-written data (including descriptor
>>>>   fields), the CPU must clean those cache lines, ordered ahead of
>>>>   publishing ownership (e.g. before a doorbell write).
>>>> - Before the CPU reads device-written data or status/descriptor
>>>>   updates, it must invalidate its stale cache lines over that
>>>>   region.
>>>> - Cache-line-shared objects cannot be blindly cleaned or
>>>>   invalidated while a neighbor on the same line is device-owned.
>>>>
>>>> How coherent DMA handles this inherently:
>>>>
>>>> A DMA-coherent device sits on an interconnect that snoops CPU caches,
>>>> so hardware keeps the CPU-cache and device-visible views consistent
>>>> without software cache maintenance. "dma-coherent" in firmware
>>>> describes this hardware property; it does not create it, and
>>>> declaring it on hardware that lacks it suppresses required
>>>> maintenance and causes stale reads. Coherent DMA still needs memory
>>>> barriers around ownership handoff - only the cache clean/invalidate
>>>> step becomes unnecessary.
>>>>
>>>> IOMMU_CACHE is a separate, page-table-level attribute: it tells the
>>>> IOMMU what memory type and shareability to encode in a mapping, not
>>>> whether the device's DMA is cache-coherent. It must not be set on an
>>>> interconnect that cannot honor those attributes, regardless of
>>>> whether the device is DMA-coherent.
>>>>
>>>> Existing alternatives fall short of a native, isolated userspace
>>>> driver:
>>>>
>>>> - AF_XDP: DMA sync stays in the kernel driver path; no native
>>>>   userspace driver with direct device access.
>>>> - Generic UIO: MMIO/interrupt access only, no VFIO/iommufd-style
>>>>   IOVA mapping and isolation ABI.
>>>> - VFIO no-IOMMU and out-of-tree non-cacheable remapping both drop
>>>>   IOMMU isolation or rely on an unsuitable production ABI:
>>>>   (https://github.com/nxp-qoriq/dpdk-extras/tree/main/linux/ 
>>>> kpage_ncache)
>>>>
>>>> VFIO/iommufd is not merely a conduit to the SMMU. It is the only
>>>> kernel mechanism giving userspace an isolated, pinned DMA mapping,
>>>> it owns the IOMMU_CAP_CACHE_COHERENCY check that blocks binding
>>>> today, and it sets the IOMMU page-table memory-type attributes for
>>>> the mapping - a kernel-only operation independent of what userspace
>>>> later does for its own cache lines. Any per-device opt-in
>>>> authorization has to live in VFIO/iommufd's binding lifecycle for
>>>> the same reason: it is the only place that decides whether the
>>>> device is exposed to userspace at all.
>>>>
>>>> This proposal -
>>>> 1. Keeps IOMMU page-table-walk coherency kernel-owned, unrelated to
>>>>   device DMA coherency.
>>>> 2. Targets the VFIO/iommufd binding check, which requires
>>>>   cache-coherent DMA operation even for a device that supports valid
>>>>   translated, isolated DMA. Removing the check alone is insufficient,
>>>>   since the kernel must still mask mapping attributes (such as
>>>>   IOMMU_CACHE) that the interconnect cannot honor.
>>>> 3. Needs a handshake so the kernel confirms and authorizes userspace
>>>>   coherency handling per device, instead of silently assuming
>>>>   coherence.
>>>>
>>>> The attached patch implements only the SMMU side of point 2 above:
>>>> the capability override and IOMMU_CACHE masking. It does not
>>>> implement the opt-in handshake of point 3, or any userspace-side
>>>> cache maintenance (the CPU/cache path shown above) - that remains the
>>>> userspace driver's responsibility once authorized, as illustrated
>>>> by the examples below. This RFC is asking for direction on that
>>>> handshake before it is written.
>>>>
>>>> We are seeking feedback on an explicit, per-device opt-in model:
>>>> 1. No change for devices/drivers using coherent DMA.
>>>> 2. VFIO/iommufd exposes whether a device needs userspace-managed
>>>>   coherency.
>>>> 3. Userspace explicitly requests and is authorized for that mode
>>>>   before binding.
>>>> 4. Without authorization, today's behavior and failure mode are
>>>>   unchanged.
>>>> 5. Once authorized, the userspace driver owns all DMA-buffer and
>>>>   descriptor cache maintenance for that device.
>>>>
>>>> Two examples of the userspace-side mechanism (neither implements
>>>> this opt-in contract, and this RFC is not DPDK-specific):
>>>> - DPDK stmmac PMD, ARM64 DC CVAC/DC CIVAC at ownership transitions,
>>>>   under review:
>>>>   https://lore.kernel.org/all/20261114145539.2470711-1- 
>>>> pkiran@qti.qualcomm.com/
>>>> - enetfec (DPDK + UIO) cache maintenance:
>>>>   https://mails.dpdk.org/archives/dev/2025-October/325443.html
>>>>
>>>> To conclude, the intended outcome is not a general coherency bypass.
>>>> It is a narrowly scoped, explicit, per-device contract that preserves
>>>> IOMMU translation and isolation while allowing an authorized userspace
>>>> driver to manage DMA-buffer coherency on hardware that cannot provide
>>>> coherent DMA transactions.
>>>> ---
>>>> drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c | 16 ++++++++++++++++
>>>> drivers/iommu/arm/arm-smmu/arm-smmu.c      | 18 +++++++++++++++++-
>>>> drivers/iommu/arm/arm-smmu/arm-smmu.h      | 24 ++++++++++++++++++++ 
>>>> ++++
>>>> 3 files changed, 57 insertions(+), 1 deletion(-)
>>>>
>>>> diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c b/drivers/ 
>>>> iommu/arm/arm-smmu/arm-smmu-qcom.c
>>>> index 795e8ec7e8fa..264f554ea7d3 100644
>>>> --- a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
>>>> +++ b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
>>>> @@ -608,6 +608,20 @@ static int qcom_sdm845_smmu500_reset(struct 
>>>> arm_smmu_device *smmu)
>>>>     return ret;
>>>> }
>>>> +static bool qcom_smmu_500_capable(struct device *dev, enum 
>>>> iommu_cap cap)
>>>> +{
>>>> +    struct arm_smmu_master_cfg *cfg = dev_iommu_priv_get(dev);
>>>> +
>>>> +    switch (cap) {
>>>> +    case IOMMU_CAP_CACHE_COHERENCY:
>>>> +        if (!(cfg->smmu->features & ARM_SMMU_FEAT_COHERENT_WALK))
>>>> +            return true;
>>>> +        fallthrough;
>>>> +    default:
>>>> +        return arm_smmu_capable_default(dev, cap);
>>>> +    }
>>>> +}
>>>> +
>>>> static const struct arm_smmu_impl qcom_smmu_v2_impl = {
>>>>     .init_context = qcom_smmu_init_context,
>>>>     .cfg_probe = qcom_smmu_cfg_probe,
>>>> @@ -623,6 +637,8 @@ static const struct arm_smmu_impl 
>>>> qcom_smmu_500_impl = {
>>>>     .reset = arm_mmu500_reset,
>>>>     .write_s2cr = qcom_smmu_write_s2cr,
>>>>     .tlb_sync = qcom_smmu_tlb_sync,
>>>> +    .capable = qcom_smmu_500_capable,
>>>> +    .prot_mask = IOMMU_CACHE,
>>>> #ifdef CONFIG_ARM_SMMU_QCOM_DEBUG
>>>>     .context_fault = qcom_smmu_context_fault,
>>>>     .context_fault_needs_threaded_irq = true,
>>>> diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu.c b/drivers/iommu/ 
>>>> arm/arm-smmu/arm-smmu.c
>>>> index 798ab2ed5369..324a9e729112 100644
>>>> --- a/drivers/iommu/arm/arm-smmu/arm-smmu.c
>>>> +++ b/drivers/iommu/arm/arm-smmu/arm-smmu.c
>>>> @@ -1271,6 +1271,11 @@ static int arm_smmu_map_pages(struct 
>>>> iommu_domain *domain, unsigned long iova,
>>>>     if (!ops)
>>>>         return -ENODEV;
>>>> +    /* Non-coherent walkers cannot safely use cacheable page-table 
>>>> attributes. */
>>>> +    if (smmu->impl && smmu->impl->prot_mask &&
>>>> +        !(smmu->features & ARM_SMMU_FEAT_COHERENT_WALK))
>>>> +        prot &= ~smmu->impl->prot_mask;
>>>> +
>>>>     arm_smmu_rpm_get(smmu);
>>>>     ret = ops->map_pages(ops, iova, paddr, pgsize, pgcount, prot, 
>>>> gfp, mapped);
>>>>     arm_smmu_rpm_put(smmu);
>>>> @@ -1394,7 +1399,7 @@ static phys_addr_t 
>>>> arm_smmu_iova_to_phys(struct iommu_domain *domain,
>>>>     return ops->iova_to_phys(ops, iova);
>>>> }
>>>> -static bool arm_smmu_capable(struct device *dev, enum iommu_cap cap)
>>>> +bool arm_smmu_capable_default(struct device *dev, enum iommu_cap cap)
>>>> {
>>>>     struct arm_smmu_master_cfg *cfg = dev_iommu_priv_get(dev);
>>>> @@ -1416,6 +1421,17 @@ static bool arm_smmu_capable(struct device 
>>>> *dev, enum iommu_cap cap)
>>>>     }
>>>> }
>>>> +bool arm_smmu_capable(struct device *dev, enum iommu_cap cap)
>>>> +{
>>>> +    struct arm_smmu_master_cfg *cfg = dev_iommu_priv_get(dev);
>>>> +
>>>> +    if (cfg->smmu->impl && cfg->smmu->impl->capable)
>>>> +        return cfg->smmu->impl->capable(dev, cap);
>>>> +
>>>> +    return arm_smmu_capable_default(dev, cap);
>>>> +}
>>>> +EXPORT_SYMBOL_GPL(arm_smmu_capable);
>>>> +
>>>> static
>>>> struct arm_smmu_device *arm_smmu_get_by_fwnode(struct fwnode_handle 
>>>> *fwnode)
>>>> {
>>>> diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu.h b/drivers/iommu/ 
>>>> arm/arm-smmu/arm-smmu.h
>>>> index 26d2e33cd328..edeb08fb33cf 100644
>>>> --- a/drivers/iommu/arm/arm-smmu/arm-smmu.h
>>>> +++ b/drivers/iommu/arm/arm-smmu/arm-smmu.h
>>>> @@ -455,8 +455,32 @@ struct arm_smmu_impl {
>>>>     void (*write_s2cr)(struct arm_smmu_device *smmu, int idx);
>>>>     void (*write_sctlr)(struct arm_smmu_device *smmu, int idx, u32 
>>>> reg);
>>>>     void (*probe_finalize)(struct arm_smmu_device *smmu, struct 
>>>> device *dev);
>>>> +    /**
>>>> +     * @capable: Per-implementation override for iommu_cap queries.
>>>> +     *
>>>> +     * When set, arm_smmu_capable() calls this hook instead of the
>>>> +     * default COHERENT_WALK / DEV_DMA_COHERENT feature check. The
>>>> +     * hook receives the full arm_smmu_master_cfg so it can inspect
>>>> +     * smmu->features (e.g. ARM_SMMU_FEAT_COHERENT_WALK) to decide
>>>> +     * whether to override or delegate back to arm_smmu_capable().
>>>> +     */
>>>> +    bool (*capable)(struct device *dev, enum iommu_cap cap);
>>>> +    /**
>>>> +     * @prot_mask: IOMMU_* protection bits to clear in
>>>> +     * arm_smmu_map_pages() before the flags reach io-pgtable.
>>>> +     *
>>>> +     * Applied only when ARM_SMMU_FEAT_COHERENT_WALK is absent on the
>>>> +     * SMMU instance, so coherent platforms that share the same impl
>>>> +     * are not affected. Non-coherent instances set IOMMU_CACHE here
>>>> +     * to prevent arm_lpae_prot_to_pte() from selecting WB+IS
>>>> +     * attributes on an interconnect that cannot honour them.
>>>> +     */
>>>> +    int prot_mask;
>>>> };
>>>> +bool arm_smmu_capable(struct device *dev, enum iommu_cap cap);
>>>> +bool arm_smmu_capable_default(struct device *dev, enum iommu_cap cap);
>>>> +
>>>> #define INVALID_SMENDX            -1
>>>> #define cfg_smendx(cfg, fw, i) \
>>>>     (i >= fw->num_ids ? INVALID_SMENDX : cfg->smendx[i])
>>>>
>>>> ---
>>>> base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
>>>> change-id: 20261201-vfio_non_coherent-7ad5a9908d1e
>>>>
>>>> Best regards,
>>>> -- 
>>>> Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
>>>>
>>>

