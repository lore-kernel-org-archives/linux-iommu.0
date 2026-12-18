Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797618907;
	b=m0vLpZjCeW+pgCJSVi2HOQoejiSn9ZoUPQnJY2iNciMemZqNulg1ejosG7FE1zpiPyvW
	 5hFyScLb/mwgiRN+nVQ+1De/jsvrIHZIaA7EpW+z6FWaYJlkM8NynHJkJX65/kdffmY07
	 gmVWuA768vLl4zxaZKqY64D15VgNJo6onciL8DnOSx07HvJ16/oXSCmfOT4nbF3OmuHa0
	 5wtbW4I4Alke+DisiuV6ZlttvMV50CFmgkOYHG/vxSvVoyf1XZ/wqlOItnEKAKR1bLTy3
	 E+UV38GVzMIvZ+i9hkmTT+VDTxSi/V43CKH5HU5YSVAkLzP1kAVtuhemJ+eGopHAFMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797618907;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:In-Reply-To:References:Organization:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Spam-Status:
	 X-Spam-Checker-Version;
	bh=B1ToPotZwBkLD69UgF+pjljUTRLO4mBiXbpSvGQRSWQ=;
	b=Hja85OPg+sxptrFodb/KCe78MzjkQu8kEM3GAi1i+L5eupQNgvw5QlagP0v/yF2w2qc1
	 GQAsEkLk9hyyxZHbfCzHeB42NSp4LcqttEu7Es0LABeyT00TGRO9HEEij5v4Asq9+6EnZ
	 iGA1Suz8DlI/s6M0nsgP3dzqDT37g+J9Mgi7kGfAglQDNw5vKBrZVnK81YK0X4iMtpjcQ
	 CHUosThBloLVxBRAtARIW3MVrRreZ1WbjVWOiBNRHwxH14AwDcByrpybn6sUUsA5DtErf
	 7stvG+vGs4kk+44w9JmUE7trNKq7OtQw/cE0VgPftEEWKc+MlCv/87NYvD77/KznJTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=FPU+skrN;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 485FF606A32E
	for <iommu@lists.linux.dev>; Fri, 18 Dec 2026 18:35:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 485FF606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=FPU+skrN
Received: from localhost (unknown [4.194.122.162])
	by linux.microsoft.com (Postfix) with ESMTPSA id 07A7920B716E;
	Fri, 18 Dec 2026 10:35:01 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 07A7920B716E
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797618905;
	bh=B1ToPotZwBkLD69UgF+pjljUTRLO4mBiXbpSvGQRSWQ=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References:From;
	b=FPU+skrNc+fysmbS/m7z89RgG7mV3B665N1nzysHA5CsAnu5A4w4EwgqfUgaE19PS
	 LeJRuCi+b4LKt17llhg6mvTPkUWSkWjPLN4xqCmhO6C27YhY/HQDo6WFFiV8QqOBmF
	 bu6VrzddFX2MBFfTl5QOBDb8NN2Ji+oHZxAWQIMY=
Date: Fri, 18 Dec 2026 10:34:58 -0800
From: Jacob Pan <jacob.pan@linux.microsoft.com>
To: Robin Murphy <robin.murphy@arm.com>
Cc: "iommu@lists.linux.dev" <iommu@lists.linux.dev>,
 linux-kernel@vger.kernel.org, Joerg Roedel <joro@8bytes.org>, Will Deacon
 <will@kernel.org>, Jason Gunthorpe <jgg@nvidia.com>, jroedel@suse.de,
 mrathor@linux.microsoft.com, Zhang Yu <zhangyu1@linux.microsoft.com>,
 jacob.pan@linux.microsoft.com
Subject: Re: [PATCH] iommu/dma: Check deferred flush cap for DMA-FQ runtime
 transition
Message-ID: <20261218103458.00002351@linux.microsoft.com>
In-Reply-To: <7ecde5a5-692d-4036-b738-db3ed84db910@arm.com>
References: <20261214215843.2413410-1-jacob.pan@linux.microsoft.com>
	<f8ae550d-593f-4d9f-bfa5-d291208a399c@arm.com>
	<20261217210926.000002aa@linux.microsoft.com>
	<7ecde5a5-692d-4036-b738-db3ed84db910@arm.com>
Organization: LSG
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.51; x86_64-w64-mingw32)
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

Hi Robin,

On Fri, 18 Dec 2026 13:06:47 +0000
Robin Murphy <robin.murphy@arm.com> wrote:

> On 2026-12-18 5:09 am, Jacob Pan wrote:
> > Hi Robin,
> > 
> > On Tue, 15 Dec 2026 19:14:59 +0000
> > Robin Murphy <robin.murphy@arm.com> wrote:
> >   
> >> On 2026-12-14 9:58 pm, Jacob Pan wrote:  
> >>> For IOMMU drivers do not support IOMMU_CAP_DEFERRED_FLUSH, sysfs
> >>> transition to DMA-FQ should be prohibited. Otherwise, it may cause
> >>> null pointer dereference when flush queue is used w/o driver
> >>> provided flush_iotlb_all(). One example is the hyperv pv iommu
> >>> driver that implements hypercall based map/unmap ops without
> >>> direct IOTLB flush control.
> >>>
> >>> Fixes: a4fdd9762272 ("iommu: Use flush queue capability")  
> >>
> >> Hmm, I'm struggling to see how that commit affected this path at
> >> all? If anything this assumption might go all the way back to
> >> 452e69b58c28...
> >>  
> > My thinking was that a4fdd9762272 could have addressed both init and
> > sysfs path (missed), in that sense it is incomplete, thus "Fixes".
> > 
> > 452e69b58c28 introduced the special DMA to DMA-FQ shortcut
> > transition but does not prevent identity to DMA-FQ transition. But
> > this patch is trying to address all sysfs transitions to DMA-FQ.  
> 
> Prior to 452e69b58c28, any sysfs transition required reallocating the 
> default domain, so a request for DMA_FQ would just fall back to DMA
> if the driver didn't understand DMA_FQ. At that point the original
> check for flush_iotlb_all was long gone since it was implied by being
> able to allocate a DMA_FQ domain, so AFAICS, in adding that code to
> call init_fq() and rewrite the domain type *without* going through 
> domain_alloc or otherwise consulting the driver, apparently I created 
> this bug there and then. Oops, sorry!
> 
I will udpate the fixes tag. Thanks for the explanation.

> >>> Signed-off-by: Jacob Pan <jacob.pan@linux.microsoft.com>
> >>> ---
> >>>    drivers/iommu/dma-iommu.c | 11 ++++++++---
> >>>    drivers/iommu/dma-iommu.h |  5 +++--
> >>>    drivers/iommu/iommu.c     |  4 +++-
> >>>    3 files changed, 14 insertions(+), 6 deletions(-)
> >>>
> >>> diff --git a/drivers/iommu/dma-iommu.c b/drivers/iommu/dma-iommu.c
> >>> index 78742aeba932..868f85d120f9 100644
> >>> --- a/drivers/iommu/dma-iommu.c
> >>> +++ b/drivers/iommu/dma-iommu.c
> >>> @@ -86,6 +86,9 @@ struct iommu_dma_msi_cookie {
> >>>    static DEFINE_STATIC_KEY_FALSE(iommu_deferred_attach_enabled);
> >>>    bool iommu_dma_forcedac __read_mostly;
> >>>    
> >>> +static bool iommu_domain_supports_fq(struct device *dev,
> >>> +				     struct iommu_domain
> >>> *domain); +
> >>>    static int __init iommu_dma_forcedac_setup(char *str)
> >>>    {
> >>>    	int ret = kstrtobool(str, &iommu_dma_forcedac);
> >>> @@ -331,11 +334,14 @@ static int iommu_dma_init_fq_percpu(struct
> >>> iommu_dma_cookie *cookie) }
> >>>    
> >>>    /* sysfs updates are serialised by the mutex of the group
> >>> owning @domain */ -int iommu_dma_init_fq(struct iommu_domain
> >>> *domain) +int iommu_dma_init_fq(struct iommu_domain *domain,
> >>> struct device *dev) {
> >>>    	struct iommu_dma_cookie *cookie = domain->iova_cookie;
> >>>    	int rc;
> >>>    
> >>> +	if (!iommu_domain_supports_fq(dev, domain))  
> >>
> >> Just check domain->ops->flush_iotlb_all - that's the thing we
> >> actually depend on, and it was always the intent that even if a
> >> driver doesn't think flush queues are worthwhile by default, the
> >> user would still be able to try them out via sysfs to check any
> >> performance difference.  
> > But some drivers could have ops->flush_iotlb_all but don't want to
> > use it for certain devices. The cap check is per device,
> > device_iommu_capable()
> > 
> > e.g. 53f8e9ad7653 for s390.
> >   case IOMMU_CAP_DEFERRED_FLUSH:
> > 		return zdev->pft != PCI_FUNC_TYPE_ISM;
> >   
> 
> That is entirely the point I was getting at: since DMA_FQ was
> decoupled from explicit driver support, CAP_DEFERRED_FLUSH only
> indicates whether the driver knowingly implements optimisations that
> are likely to make flush queues significantly beneficial to
> performance, i.e. deferring the actual TLB maintenance work to
> iotlb_sync rather than issuing it directly from unmap_pages and only
> using iotlb_sync to wait for completion. Indeed that is free to be
> per-device if the driver really thinks so. However, if a driver
> implements domain_ops::flush_iotlb_all, it must work as expected,
> irrespective of which devices may or may not be attached to that
> domain, or the driver is just broken. Therefore, as long as the
Apparently, this is not true on s390. According to the commit message,
use flush_iotlb_all on s390 ISM device will render it in err state and
unusable.

Quote from53f8e9ad7653
    ISM devices keep their DMA allocations static and only very rarely
DMA unmap at all. For each IOTLB flush that occurs after unmap the ISM
devices will however inspect the area of the IOVA space indicated by
the flush. This means that for the global IOTLB flushes used by the
flush queue mechanism the entire IOVA space would be inspected. In
principle this would be fine, albeit potentially unnecessarily slow, it
turns out however that ISM devices are sensitive to seeing IOVA
addresses that are currently in use in the IOVA range being flushed.
Seeing such in-use IOVA addresses will cause the ISM device to enter an
error state and become unusable. 
> callback is present then the functional dependency for DMA_FQ to work
> is satisfied, so users should be able to choose it if they wish.
> 
> There's a big difference between the user telling us "I want to try 
> this", and us telling them "we think this is good enough that you 
> probably want it by default". The whole point of the sysfs interface
> is to give the user fine-grained control to change things *away* from 
> whatever our default choice was.
understood this sysfs knob can override perf policy, but I dont think
sysfs by design would let user to cause "device to enter an error state
and become unusable", where the kernel knowingly blocks such case.

This is not performance tuning knob for s390 ISM, maybe it is an abuse
of the original intention?

> Not to mention that that way it's also a trivial patch with no
> potential empty-group race concern...
> 
> Thanks,
> Robin.

