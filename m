Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796721687;
	b=nyFEHUmbBB6P8J71uE8oldaUdgoJmZCW/3TxdnOdLj2vCGvWODjd3UVPouzgs+uDP+pO
	 7lO1qwTXHLhcSNyLbn4YPB9IBx7yfA1MDEMgVM3bQsX+itU46WTYMGWnh7hL6AFbMOWrm
	 NaZalwaNp+pkwSvALekFLAQdMf07eGtrpc7iYM3f/MNsGyyWWG2Rq8bgW4IRLB7jb21kG
	 ihPu2GIJCSGEY54gAzO1z8AItGPB/LRolRPFnDRdrbdKmkH/6/jORJTuybXAynn2bQoOd
	 JQPkvFH1JksjL+Ez+OpW2nrRUXfEvE4pcNLzRM5/zCLHr8CCtviYlxcBYO/U04twtaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796721687;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-Proofpoint-Reinject:
	 X-QCInternal:X-QCInternal:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=dtPWnfgmgPIVuUGvYuvcdXClQK6dZBtHklQtOVLO1LE=;
	b=P5wVWbVW6NrAxr98z3AX2BcwgP/HO/rkSl3ReO79yjgg6alFZnAeOF+OK4Ck1Vrwuvsw
	 sDUtJ+6P1CrloKiez6IR97PiGj3a+9JRvmy+n5ne+9xpRJ4XGYQZBRTb2cZ5uSvXPd6nY
	 yrvOzp8+Vx9G/i921j0KLTJRAIGD8Zdt3D1w4GLGO+h6bDCgsga87ZDEuhHSlWcBXStVe
	 JjjNSJL1hrWW0dJyUPQcPwPbpbDPKFpN6o6a17I8Z9X+HwgEHU0vnEJDCwHuk+H4Elwg8
	 XzN2jAs6Q4WAKNoy8dbyFsXuVgsq96DGaH9/8LbIeW0df7tgJquGEz5y5b3jJ/gI1Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Asx1oVtO;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09A23606A31D;
	Tue,  8 Dec 2026 09:21:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09A23606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Asx1oVtO
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B861NfY956433;
	Tue, 8 Dec 2026 09:21:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=dtPWnfgmgPIVuUGvYuvcdXCl
	QK6dZBtHklQtOVLO1LE=; b=Asx1oVtOt36Z3awANcMctmykENCnULubvcMNL1k4
	17THCxiafQT2AxmRr30tCEB8gOEspp7B39uvYrB/jOErqm6w69FQtpK4eeHuptQ9
	qZumBBtWmgGoq86mkE9CA3efAYh/DHd+qWoGhSUFeqAI3ytNqOAPReb9OH7Meg8G
	9f6lYLvxVJgqYjrIiYvPfiD6vzF1Sb8nHvtaSNTZgLNvEspYDzEsPvVF4JDtQZ0G
	3tVFawt8lF+fGe0E7HpRSpUsxc4vzMNmxqriocwUcDh4+GujTl2KTWJ3JLOLHz1M
	PtFWWPc6Z5YQq3hn5JrCCKV/oFtwizai/2UmVur2nUl09Q==
Received: from apblrppmta02.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com [103.229.18.19])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je4hctejq-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 09:21:16 +0000 (GMT)
Received: from pps.filterd (apblrppmta02.qualcomm.com [127.0.0.1])
	by APBLRPPMTA02.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B89JNWl2487673;
	Tue, 8 Dec 2026 09:21:12 GMT
Received: from hu-devc-hyd-u22-c.qualcomm.com (hu-bibekkum-hyd.qualcomm.com [10.147.243.199])
	by APBLRPPMTA02.qualcomm.com (PPS) with ESMTPS id 6B89LCix2489880
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 08 Dec 2026 09:21:12 +0000 (GMT)
Received: by hu-devc-hyd-u22-c.qualcomm.com (Postfix, from userid 4253010)
	id 69DE4607; Tue,  8 Dec 2026 14:51:12 +0530 (+0530)
Date: Tue, 8 Dec 2026 14:51:12 +0530
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
To: Robin Murphy <robin.murphy@arm.com>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, iommu@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        Prakash Gupta <prakash.gupta@oss.qualcomm.com>
Subject: Re: [PATCH RFC] iommu/arm-smmu: allow per-impl capability override
 and prot masking
Message-ID: <20261208092112.e6pfenbo5lrjrt5a@hu-bibekkum-hyd.qualcomm.com>
References: <20261201-vfio_non_coherent-v1-1-0e6f78e111bb@oss.qualcomm.com>
 <cc994cf3-0b04-4a4d-8160-c5a823edafff@arm.com>
 <20261207134057.yngkc63jhirbg5zn@hu-bibekkum-hyd.qualcomm.com>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Disposition: inline
In-Reply-To: <20261207134057.yngkc63jhirbg5zn@hu-bibekkum-hyd.qualcomm.com>
X-Proofpoint-Reinject: loops=2 maxloops=12
X-QCInternal: smtphost
X-QCInternal: smtphost
X-Authority-Analysis: v=2.4 cv=VeFir1p9 c=1 sm=1 tr=0 ts=6b17cc0c cx=c_pps
 a=Ou0eQOY4+eZoSc0qltEV5Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=NEAV23lmAAAA:8
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=8rWy6zfcAAAA:8 a=1G_XWcGQBfzE_8WM3KMA:9
 a=CjuIK1q_8ugA:10 a=YjdVzJdQTyZRADMV7wFX:22
X-Proofpoint-ORIG-GUID: OBwAglvu98gTfHXk0IUx1ENuEM4-ACqd
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX4QMv98cFATdZ
 iMZU+7+m7mdX90o8n9ZmAT/SXViHqSFg8uw/pICFweWIPqMzG4Ryi5KM+fbz38HnBgJFhxQNMXO
 5LLX+lL4vPRIDYz4THgoQdg89oVMb2YBZAB6F+0PJoW3QlaznOM+BRdd4DdzJQkhKYJJDtX1gcr
 diV+S+JM4CjiZG2GRvXA7FeO2AtAdrxNV77sbSNGr8vkI+5eNE4U4IlcAQ+L7l5kaEVigEXJLAK
 dGgyEUlQPDi059eKDq0Uys2xsQpOX2vzFza1LraI923TWGOz2lud9WKjOfFrhkLpfsN+6VqJbmm
 iN8gDzy8wl3Asfm6os+22dFOXjUUyvSb8VosMTPxqpZx+9H7pWVYBdykIJUkwJHWnvwhVHpY2hZ
 WD5Grjp5HJTFZ0FtlQvWzg4Egl7KFDr7KfW8Q5fMUvR4eTohQm/qy5U2SBU4HTFkgDuUdzjJ2JV
 U0EL92jTqkSzaBRQSQA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAzMCBTYWx0ZWRfX8TD3KGY+cR4K
 GbT0wvL1KEI5Uk0Df1b/+WbS46bc3hIbbNuVns7V91zBYs927/mtMnyqplrr6klKMLQQshXtCLT
 uwyL0kHLjhBghTDh0O/B7DUXTNtFV3s=
X-Proofpoint-GUID: OBwAglvu98gTfHXk0IUx1ENuEM4-ACqd
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 impostorscore=0 suspectscore=0 malwarescore=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080030

On Dec 07, Bibek Kumar Patro wrote:
>On Dec 01, Robin Murphy wrote:
>>On 2026-12-01 3:56 pm, Bibek Kumar Patro wrote:
>>>An SMMU can expose non-coherent translation interfaces while cache
>>>coherency is managed outside the IOMMU driver. Such instances do not set
>>>ARM_SMMU_FEAT_COHERENT_WALK, causing arm_smmu_capable() to reject
>>>IOMMU_CAP_CACHE_COHERENCY and preventing VFIO and iommufd binding.
>>>
>>>iommufd also sets IOMMU_CACHE for its mappings. On a non-coherent
>>>interconnect, io-pgtable translates this into Normal WB-RA-WA,
>>>Inner-Shareable attributes that request snoops the interconnect cannot
>>>provide.
>>>
>>>Add implementation hooks for overriding capability queries and masking
>>>unsupported protection flags. Apply the protection mask only when
>>>ARM_SMMU_FEAT_COHERENT_WALK is absent, preserving the existing behavior
>>>for coherent instances.
>>
>>Heck no. If you want an unsafe VFIO mode that allows userspace to 
>>abuse a lack of coherency to leak stale kernel data from 
>>newly-allocated pages, propose a VFIO interface for that. Do not 
>>hack individual IOMMU drivers to just lie and claim somethning is 
>>safe that isn't.
>>
>
>Agree though, this is a hack which is to start a discussion.
>Instead of lying about the device coherency, maybe
>we can a introduce a new IOMMU_CAP_NONCOHERENT_USER_MANAGED
>capability along with a vfio ioclt VFIO_DEVICE_FEATURE_DMA_COHERENCY_OVERRIDE
>so to let userspace manage coherency.
>
>And for the leak stale kernel data concern,  
>arch_sync_dma_for_device() should be called for each pages as it's 
>mapped,
>where coherency is managed through userspace
>(indicated through hwpt->user_managed_coherent, set whenever
>IOMMU_CAP_NONCOHERENT_USER_MANAGED apability is used)
>
>something along similar lines...
>
>--- a/include/linux/iommu.h
>+++ b/include/linux/iommu.h
>@@ enum iommu_cap {
>        IOMMU_CAP_PCI_ATS_SUPPORTED,
>+       /* let userspace opt to manage coherency */
>+       IOMMU_CAP_NONCOHERENT_USER_MANAGED,
> };
>
>--- a/include/uapi/linux/vfio.h
>+++ b/include/uapi/linux/vfio.h
>@@
>+/* to be used with VFIO_DEVICE_FEATURE_SET. to revoke close the device fd */
>+#define VFIO_DEVICE_FEATURE_DMA_COHERENCY_OVERRIDE 16
>
>--- a/drivers/iommu/iommufd/device.c
>+++ b/drivers/iommu/iommufd/device.c
>@@ iommufd_bind_iommu(struct iommufd_device *idev,
>+                             bool user_managed_coherency)
> {
>-       if (!device_iommu_capable(dev, IOMMU_CAP_CACHE_COHERENCY))
>-               return -EINVAL;
>+       if (!device_iommu_capable(dev, IOMMU_CAP_CACHE_COHERENCY)) {
>+               if (!user_managed_coherency ||
>+                   !device_iommu_capable(dev, IOMMU_CAP_NONCOHERENT_USER_MANAGED))
>+                       return -EINVAL;
>+               idev->user_managed_coherency = true;
>+       }
>
>--- a/drivers/iommu/iommufd/hw_pagetable.c
>+++ b/drivers/iommu/iommufd/hw_pagetable.c
>@@ iommufd_hwpt_paging_alloc()
>        hwpt->pasid_compat = flags & IOMMU_HWPT_ALLOC_PASID;
>+       hwpt->user_managed_coherency = idev->user_managed_coherency;
>
>--- a/drivers/iommu/iommufd/pages.c
>+++ b/drivers/iommu/iommufd/pages.c
>@@ batch_to_domain()
>+               if (batch->kind != BATCH_MMIO && domain->iommufd_hwpt &&
>+                   domain->iommufd_hwpt->user_managed_coherency) {
>+                       arch_sync_dma_for_device(cur_phys, next_iova - iova,
>+                                                DMA_BIDIRECTIONAL);
>+                       arch_sync_dma_flush();
>+               }
>                if (disable_large_pages)
>                        rc = batch_iommu_map_small(domain, iova, cur_phys, ...
>
>there may be other iommu_map() sites in iommufd that would need the 
>same treatment though.
>
>Is this interface similar to what you had in mind?
>lmk your thoughts.
>
>Thanks & regards,
>Bibek
>
>>Thanks,
>>Robin.
>>
>>>Wire the hooks into qcom_smmu_500_impl and mask IOMMU_CACHE for
>>>non-coherent instances. Export arm_smmu_capable() for use as the default
>>>fallback.
>>>
>>>Signed-off-by: Prakash Gupta <prakash.gupta@oss.qualcomm.com>
>>>Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>

SOB order is correct (since prakash.gupta@oss.qualcomm.com is author)
but currently author is incorrectly marked as bibek.patro@oss.qualcomm.com.
I missed updating the patch author when preparing the series with b4
tree as I noticed now.

I'll correct it in the next revision.

>>>---
>>>On QCOM devices that are not DMA-coherent: the interconnect between
>>>the device and memory does not keep CPU caches and device-visible memory
>>>consistent. Such a device can still support valid IOMMU translation
>>>and isolation, but the current VFIO/iommufd capability check requires
>>>IOMMU_CAP_CACHE_COHERENCY, which these devices cannot report, so they
>>>fail to bind. This is not specific to any one userspace framework;
>>>any userspace driver capable of performing the required cache
>>>maintenance faces the same restriction.
>>>
>>>                  USERSPACE  (setup, one-time)
>>>    +---------------------------------------------------+
>>>    |              Userspace device driver              |
>>>    +---------------------------------------------------+
>>>        Discover / request              Request DMA
>>>        non-coherent mode                mapping
>>>             |                              |
>>>             +--------------+   +-----------+
>>>                            |   |
>>>                   ioctl(VFIO / iommufd)
>>>  -------------------------|----- USER / KERNEL --------
>>>                            v
>>>      +-------------------------------------------------+
>>>      | VFIO / iommufd device binding                   |
>>>      |  - authorize userspace-managed coherency (*)    |
>>>      |  - pin pages, build DMA mapping                 |
>>>      +-------------------------------------------------+
>>>                            |
>>>                 Programs translation and
>>>                 access permissions
>>>                            v
>>>                      +--------------+
>>>                      |     SMMU     |
>>>                      |  IOVA -> PA  |
>>>                      +--------------+
>>>
>>>      (*) Only required when the device is not DMA-coherent;
>>>          coherent devices bind without this step.
>>>
>>>              USERSPACE  (steady state, per operation)
>>>    +---------------------------------------------------+
>>>    |              Userspace device driver              |
>>>    +---------------------------------------------------+
>>>        CPU load/store +              (DMA proceeds using
>>>        DC CVAC / DC CIVAC             the mapping built
>>>        - no further ioctl             above)
>>>             |                              |
>>>             v                              v
>>>      +----------------+          +----------------------+
>>>      |  CPU / CPU     |          |  Device -> SMMU ->   |
>>>      |  cache         |          |  memory (translated  |
>>>      |                |          |  DMA access)         |
>>>      +-------+--------+          +----------+-----------+
>>>              |                              |
>>>              +---------------+--------------+
>>>                              |
>>>                              v
>>>                  +-------------------------+
>>>                  |  Memory / interconnect  |
>>>                  +-------------------------+
>>>
>>>Where coherency needs to be applied:
>>>
>>> - Before the device reads CPU-written data (including descriptor
>>>   fields), the CPU must clean those cache lines, ordered ahead of
>>>   publishing ownership (e.g. before a doorbell write).
>>> - Before the CPU reads device-written data or status/descriptor
>>>   updates, it must invalidate its stale cache lines over that
>>>   region.
>>> - Cache-line-shared objects cannot be blindly cleaned or
>>>   invalidated while a neighbor on the same line is device-owned.
>>>
>>>How coherent DMA handles this inherently:
>>>
>>>A DMA-coherent device sits on an interconnect that snoops CPU caches,
>>>so hardware keeps the CPU-cache and device-visible views consistent
>>>without software cache maintenance. "dma-coherent" in firmware
>>>describes this hardware property; it does not create it, and
>>>declaring it on hardware that lacks it suppresses required
>>>maintenance and causes stale reads. Coherent DMA still needs memory
>>>barriers around ownership handoff - only the cache clean/invalidate
>>>step becomes unnecessary.
>>>
>>>IOMMU_CACHE is a separate, page-table-level attribute: it tells the
>>>IOMMU what memory type and shareability to encode in a mapping, not
>>>whether the device's DMA is cache-coherent. It must not be set on an
>>>interconnect that cannot honor those attributes, regardless of
>>>whether the device is DMA-coherent.
>>>
>>>Existing alternatives fall short of a native, isolated userspace
>>>driver:
>>>
>>> - AF_XDP: DMA sync stays in the kernel driver path; no native
>>>   userspace driver with direct device access.
>>> - Generic UIO: MMIO/interrupt access only, no VFIO/iommufd-style
>>>   IOVA mapping and isolation ABI.
>>> - VFIO no-IOMMU and out-of-tree non-cacheable remapping both drop
>>>   IOMMU isolation or rely on an unsuitable production ABI:
>>>   (https://github.com/nxp-qoriq/dpdk-extras/tree/main/linux/kpage_ncache)
>>>
>>>VFIO/iommufd is not merely a conduit to the SMMU. It is the only
>>>kernel mechanism giving userspace an isolated, pinned DMA mapping,
>>>it owns the IOMMU_CAP_CACHE_COHERENCY check that blocks binding
>>>today, and it sets the IOMMU page-table memory-type attributes for
>>>the mapping - a kernel-only operation independent of what userspace
>>>later does for its own cache lines. Any per-device opt-in
>>>authorization has to live in VFIO/iommufd's binding lifecycle for
>>>the same reason: it is the only place that decides whether the
>>>device is exposed to userspace at all.
>>>
>>>This proposal -
>>>1. Keeps IOMMU page-table-walk coherency kernel-owned, unrelated to
>>>   device DMA coherency.
>>>2. Targets the VFIO/iommufd binding check, which requires
>>>   cache-coherent DMA operation even for a device that supports valid
>>>   translated, isolated DMA. Removing the check alone is insufficient,
>>>   since the kernel must still mask mapping attributes (such as
>>>   IOMMU_CACHE) that the interconnect cannot honor.
>>>3. Needs a handshake so the kernel confirms and authorizes userspace
>>>   coherency handling per device, instead of silently assuming
>>>   coherence.
>>>
>>>The attached patch implements only the SMMU side of point 2 above:
>>>the capability override and IOMMU_CACHE masking. It does not
>>>implement the opt-in handshake of point 3, or any userspace-side
>>>cache maintenance (the CPU/cache path shown above) - that remains the
>>>userspace driver's responsibility once authorized, as illustrated
>>>by the examples below. This RFC is asking for direction on that
>>>handshake before it is written.
>>>
>>>We are seeking feedback on an explicit, per-device opt-in model:
>>>1. No change for devices/drivers using coherent DMA.
>>>2. VFIO/iommufd exposes whether a device needs userspace-managed
>>>   coherency.
>>>3. Userspace explicitly requests and is authorized for that mode
>>>   before binding.
>>>4. Without authorization, today's behavior and failure mode are
>>>   unchanged.
>>>5. Once authorized, the userspace driver owns all DMA-buffer and
>>>   descriptor cache maintenance for that device.
>>>
>>>Two examples of the userspace-side mechanism (neither implements
>>>this opt-in contract, and this RFC is not DPDK-specific):
>>> - DPDK stmmac PMD, ARM64 DC CVAC/DC CIVAC at ownership transitions,
>>>   under review:
>>>   https://lore.kernel.org/all/20261114145539.2470711-1-pkiran@qti.qualcomm.com/
>>> - enetfec (DPDK + UIO) cache maintenance:
>>>   https://mails.dpdk.org/archives/dev/2025-October/325443.html
>>>
>>>To conclude, the intended outcome is not a general coherency bypass.
>>>It is a narrowly scoped, explicit, per-device contract that preserves
>>>IOMMU translation and isolation while allowing an authorized userspace
>>>driver to manage DMA-buffer coherency on hardware that cannot provide
>>>coherent DMA transactions.
>>>---
>>> drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c | 16 ++++++++++++++++
>>> drivers/iommu/arm/arm-smmu/arm-smmu.c      | 18 +++++++++++++++++-
>>> drivers/iommu/arm/arm-smmu/arm-smmu.h      | 24 ++++++++++++++++++++++++
>>> 3 files changed, 57 insertions(+), 1 deletion(-)
>>>
>>>diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
>>>index 795e8ec7e8fa..264f554ea7d3 100644
>>>--- a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
>>>+++ b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
>>>@@ -608,6 +608,20 @@ static int qcom_sdm845_smmu500_reset(struct arm_smmu_device *smmu)
>>> 	return ret;
>>> }
>>>+static bool qcom_smmu_500_capable(struct device *dev, enum iommu_cap cap)
>>>+{
>>>+	struct arm_smmu_master_cfg *cfg = dev_iommu_priv_get(dev);
>>>+
>>>+	switch (cap) {
>>>+	case IOMMU_CAP_CACHE_COHERENCY:
>>>+		if (!(cfg->smmu->features & ARM_SMMU_FEAT_COHERENT_WALK))
>>>+			return true;
>>>+		fallthrough;
>>>+	default:
>>>+		return arm_smmu_capable_default(dev, cap);
>>>+	}
>>>+}
>>>+
>>> static const struct arm_smmu_impl qcom_smmu_v2_impl = {
>>> 	.init_context = qcom_smmu_init_context,
>>> 	.cfg_probe = qcom_smmu_cfg_probe,
>>>@@ -623,6 +637,8 @@ static const struct arm_smmu_impl qcom_smmu_500_impl = {
>>> 	.reset = arm_mmu500_reset,
>>> 	.write_s2cr = qcom_smmu_write_s2cr,
>>> 	.tlb_sync = qcom_smmu_tlb_sync,
>>>+	.capable = qcom_smmu_500_capable,
>>>+	.prot_mask = IOMMU_CACHE,
>>> #ifdef CONFIG_ARM_SMMU_QCOM_DEBUG
>>> 	.context_fault = qcom_smmu_context_fault,
>>> 	.context_fault_needs_threaded_irq = true,
>>>diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu.c b/drivers/iommu/arm/arm-smmu/arm-smmu.c
>>>index 798ab2ed5369..324a9e729112 100644
>>>--- a/drivers/iommu/arm/arm-smmu/arm-smmu.c
>>>+++ b/drivers/iommu/arm/arm-smmu/arm-smmu.c
>>>@@ -1271,6 +1271,11 @@ static int arm_smmu_map_pages(struct iommu_domain *domain, unsigned long iova,
>>> 	if (!ops)
>>> 		return -ENODEV;
>>>+	/* Non-coherent walkers cannot safely use cacheable page-table attributes. */
>>>+	if (smmu->impl && smmu->impl->prot_mask &&
>>>+	    !(smmu->features & ARM_SMMU_FEAT_COHERENT_WALK))
>>>+		prot &= ~smmu->impl->prot_mask;
>>>+
>>> 	arm_smmu_rpm_get(smmu);
>>> 	ret = ops->map_pages(ops, iova, paddr, pgsize, pgcount, prot, gfp, mapped);
>>> 	arm_smmu_rpm_put(smmu);
>>>@@ -1394,7 +1399,7 @@ static phys_addr_t arm_smmu_iova_to_phys(struct iommu_domain *domain,
>>> 	return ops->iova_to_phys(ops, iova);
>>> }
>>>-static bool arm_smmu_capable(struct device *dev, enum iommu_cap cap)
>>>+bool arm_smmu_capable_default(struct device *dev, enum iommu_cap cap)
>>> {
>>> 	struct arm_smmu_master_cfg *cfg = dev_iommu_priv_get(dev);
>>>@@ -1416,6 +1421,17 @@ static bool arm_smmu_capable(struct device *dev, enum iommu_cap cap)
>>> 	}
>>> }
>>>+bool arm_smmu_capable(struct device *dev, enum iommu_cap cap)
>>>+{
>>>+	struct arm_smmu_master_cfg *cfg = dev_iommu_priv_get(dev);
>>>+
>>>+	if (cfg->smmu->impl && cfg->smmu->impl->capable)
>>>+		return cfg->smmu->impl->capable(dev, cap);
>>>+
>>>+	return arm_smmu_capable_default(dev, cap);
>>>+}
>>>+EXPORT_SYMBOL_GPL(arm_smmu_capable);
>>>+
>>> static
>>> struct arm_smmu_device *arm_smmu_get_by_fwnode(struct fwnode_handle *fwnode)
>>> {
>>>diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu.h b/drivers/iommu/arm/arm-smmu/arm-smmu.h
>>>index 26d2e33cd328..edeb08fb33cf 100644
>>>--- a/drivers/iommu/arm/arm-smmu/arm-smmu.h
>>>+++ b/drivers/iommu/arm/arm-smmu/arm-smmu.h
>>>@@ -455,8 +455,32 @@ struct arm_smmu_impl {
>>> 	void (*write_s2cr)(struct arm_smmu_device *smmu, int idx);
>>> 	void (*write_sctlr)(struct arm_smmu_device *smmu, int idx, u32 reg);
>>> 	void (*probe_finalize)(struct arm_smmu_device *smmu, struct device *dev);
>>>+	/**
>>>+	 * @capable: Per-implementation override for iommu_cap queries.
>>>+	 *
>>>+	 * When set, arm_smmu_capable() calls this hook instead of the
>>>+	 * default COHERENT_WALK / DEV_DMA_COHERENT feature check. The
>>>+	 * hook receives the full arm_smmu_master_cfg so it can inspect
>>>+	 * smmu->features (e.g. ARM_SMMU_FEAT_COHERENT_WALK) to decide
>>>+	 * whether to override or delegate back to arm_smmu_capable().
>>>+	 */
>>>+	bool (*capable)(struct device *dev, enum iommu_cap cap);
>>>+	/**
>>>+	 * @prot_mask: IOMMU_* protection bits to clear in
>>>+	 * arm_smmu_map_pages() before the flags reach io-pgtable.
>>>+	 *
>>>+	 * Applied only when ARM_SMMU_FEAT_COHERENT_WALK is absent on the
>>>+	 * SMMU instance, so coherent platforms that share the same impl
>>>+	 * are not affected. Non-coherent instances set IOMMU_CACHE here
>>>+	 * to prevent arm_lpae_prot_to_pte() from selecting WB+IS
>>>+	 * attributes on an interconnect that cannot honour them.
>>>+	 */
>>>+	int prot_mask;
>>> };
>>>+bool arm_smmu_capable(struct device *dev, enum iommu_cap cap);
>>>+bool arm_smmu_capable_default(struct device *dev, enum iommu_cap cap);
>>>+
>>> #define INVALID_SMENDX			-1
>>> #define cfg_smendx(cfg, fw, i) \
>>> 	(i >= fw->num_ids ? INVALID_SMENDX : cfg->smendx[i])
>>>
>>>---
>>>base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
>>>change-id: 20261201-vfio_non_coherent-7ad5a9908d1e
>>>
>>>Best regards,
>>>--
>>>Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
>>>
>>
