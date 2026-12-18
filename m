Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797570577;
	b=v14hBH4BCG7CVse2U9qMzK/3aNA0urcRpjDh8xNit1Pr4B6ZHNsnGZiNUPAkozLL0mXk
	 3ETez59apOJMYRwOBpH8sK2LXpmi8n5pfrSyCme/THFJ8+OdbGarVYfbKRTUOdTcKS+sw
	 OhuNBcJZTaCj6JaNPVd8uTrFqK2YWOh1vppxwhjkU5/6krkmP7RRiZYH4Dy5lwXiTeT+M
	 RbLzxaZaq8UkyXnUiZTnKcOUpYHOM9hj50FPRvd6ycnTdDFIePhCOzU90Uc2QGkFHlO25
	 89i4jDqe2zEYwQWrDtc8UHSZhqHf2h6ixdqekbsHdVMPwhpOlC3ayrpHoOWP0ltNWLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797570577;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:In-Reply-To:References:Organization:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Spam-Status:
	 X-Spam-Checker-Version;
	bh=MZQobM0AslXUnEvK4hh2DgnMDdUK8VvEIO4kZ3zN65k=;
	b=qGugCXUlmQc8ee7LEuJquRKMeMFzPSq906+6Otxv0dhLUm7iLDJVNRfYzVI7ZqLI1qA+
	 7UEw7SuyTPvpCU937Obw0xMnvUra2+lDq/EH1EoDNeV3Q3amBJXggEQNCVPcjJDe45c1V
	 fyrdRt2RLTuWwk2zr27ZxsOJEVhgv3oKW4grn6RxoZhtOPrfgCDoPFea72wtk9J0IcmW1
	 6atsHGz0xsoW4amiirxqo7dQcM2ESLp9Yvj7DU3pAMn9OLgIlWQyzQMsl0oEitRoa2ABr
	 6nbEfeGoL/ekuBdDaprfrITbVJ8eUoM3BQm0qdjO611512Lnu3TXoFT3fzag7j7uiqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=pz0hYgNu;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7DFC2606A336
	for <iommu@lists.linux.dev>; Fri, 18 Dec 2026 05:09:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7DFC2606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=pz0hYgNu
Received: from localhost (unknown [4.194.122.136])
	by linux.microsoft.com (Postfix) with ESMTPSA id 3C92520B716A;
	Thu, 17 Dec 2026 21:09:30 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 3C92520B716A
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797570575;
	bh=MZQobM0AslXUnEvK4hh2DgnMDdUK8VvEIO4kZ3zN65k=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References:From;
	b=pz0hYgNuFKTBM88EokCi2EVIMJivxZj0vHzXK32Ul/HMDejEW1L+OTYlO6gzy5emv
	 Dwha3cA0dtgGC6HoHJjf44uN5fbQT4RjPZAn0boLl669w4CYrVdeHkiPRURq6aBle6
	 8bOkNCc4jX1nHeSE6hV0wlGXuECLAKrauQUxOWpg=
Date: Thu, 17 Dec 2026 21:09:26 -0800
From: Jacob Pan <jacob.pan@linux.microsoft.com>
To: Robin Murphy <robin.murphy@arm.com>
Cc: "iommu@lists.linux.dev" <iommu@lists.linux.dev>,
 linux-kernel@vger.kernel.org, Joerg Roedel <joro@8bytes.org>, Will Deacon
 <will@kernel.org>, Jason Gunthorpe <jgg@nvidia.com>, jroedel@suse.de,
 mrathor@linux.microsoft.com, Zhang Yu <zhangyu1@linux.microsoft.com>,
 jacob.pan@linux.microsoft.com
Subject: Re: [PATCH] iommu/dma: Check deferred flush cap for DMA-FQ runtime
 transition
Message-ID: <20261217210926.000002aa@linux.microsoft.com>
In-Reply-To: <f8ae550d-593f-4d9f-bfa5-d291208a399c@arm.com>
References: <20261214215843.2413410-1-jacob.pan@linux.microsoft.com>
	<f8ae550d-593f-4d9f-bfa5-d291208a399c@arm.com>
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

On Tue, 15 Dec 2026 19:14:59 +0000
Robin Murphy <robin.murphy@arm.com> wrote:

> On 2026-12-14 9:58 pm, Jacob Pan wrote:
> > For IOMMU drivers do not support IOMMU_CAP_DEFERRED_FLUSH, sysfs
> > transition to DMA-FQ should be prohibited. Otherwise, it may cause
> > null pointer dereference when flush queue is used w/o driver
> > provided flush_iotlb_all(). One example is the hyperv pv iommu
> > driver that implements hypercall based map/unmap ops without direct
> > IOTLB flush control.
> > 
> > Fixes: a4fdd9762272 ("iommu: Use flush queue capability")  
> 
> Hmm, I'm struggling to see how that commit affected this path at all?
> If anything this assumption might go all the way back to
> 452e69b58c28...
> 
My thinking was that a4fdd9762272 could have addressed both init and
sysfs path (missed), in that sense it is incomplete, thus "Fixes".

452e69b58c28 introduced the special DMA to DMA-FQ shortcut transition
but does not prevent identity to DMA-FQ transition. But this patch is
trying to address all sysfs transitions to DMA-FQ.

> > Signed-off-by: Jacob Pan <jacob.pan@linux.microsoft.com>
> > ---
> >   drivers/iommu/dma-iommu.c | 11 ++++++++---
> >   drivers/iommu/dma-iommu.h |  5 +++--
> >   drivers/iommu/iommu.c     |  4 +++-
> >   3 files changed, 14 insertions(+), 6 deletions(-)
> > 
> > diff --git a/drivers/iommu/dma-iommu.c b/drivers/iommu/dma-iommu.c
> > index 78742aeba932..868f85d120f9 100644
> > --- a/drivers/iommu/dma-iommu.c
> > +++ b/drivers/iommu/dma-iommu.c
> > @@ -86,6 +86,9 @@ struct iommu_dma_msi_cookie {
> >   static DEFINE_STATIC_KEY_FALSE(iommu_deferred_attach_enabled);
> >   bool iommu_dma_forcedac __read_mostly;
> >   
> > +static bool iommu_domain_supports_fq(struct device *dev,
> > +				     struct iommu_domain *domain);
> > +
> >   static int __init iommu_dma_forcedac_setup(char *str)
> >   {
> >   	int ret = kstrtobool(str, &iommu_dma_forcedac);
> > @@ -331,11 +334,14 @@ static int iommu_dma_init_fq_percpu(struct
> > iommu_dma_cookie *cookie) }
> >   
> >   /* sysfs updates are serialised by the mutex of the group owning
> > @domain */ -int iommu_dma_init_fq(struct iommu_domain *domain)
> > +int iommu_dma_init_fq(struct iommu_domain *domain, struct device
> > *dev) {
> >   	struct iommu_dma_cookie *cookie = domain->iova_cookie;
> >   	int rc;
> >   
> > +	if (!iommu_domain_supports_fq(dev, domain))  
> 
> Just check domain->ops->flush_iotlb_all - that's the thing we
> actually depend on, and it was always the intent that even if a
> driver doesn't think flush queues are worthwhile by default, the user
> would still be able to try them out via sysfs to check any
> performance difference.
But some drivers could have ops->flush_iotlb_all but don't want to use
it for certain devices. The cap check is per device,
device_iommu_capable() 

e.g. 53f8e9ad7653 for s390.
 case IOMMU_CAP_DEFERRED_FLUSH:
		return zdev->pft != PCI_FUNC_TYPE_ISM;

