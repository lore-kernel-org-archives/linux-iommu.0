Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797571633;
	b=gFwVYFyUpAUczz7ppSQQbIvmN2JuSOiNRHIo9ZO48+ctUilzP5KyN5Abx74F7UxHVO0b
	 ARdzZLL9hx5K2vKmGnXpt955Usy+X0Q9M5KHvSaaoN8ruxn4cvQw3J3v8LNqgvFhdaKPL
	 1JYUlzPL9AOYTJ2dmyJPftPWsPq1brNZ4Boep30Tc4yWpbRnxx8SHt6R1bR73llbHoYKj
	 80PRbkHvFIcA7psW8QYkFkmeROriWhwaCrTWwmMxdxDo0r68yTIXGLhYFk0jDKW7PZ5X2
	 xRlOmv0k5KJXP5VkM/T9c9OH3KrxNDXK2XlXu2IF9s8pIdpz7LsWyL2KLqFn2LeVEfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797571633;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:In-Reply-To:References:Organization:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Spam-Status:
	 X-Spam-Checker-Version;
	bh=7n5NAaaGp5b2mJsBlWzSpafVKIR7xegqWl1fX5JFczk=;
	b=0qaVdAQovoyoF4Fb78PE0Fy0ODO7mok9Aqsr1W+aMY42OHS3+P7ix+i/PMU8lXa9XUFr
	 spgSZ2y7Mo0FATFs/C7Y/KVhfrH2pVlErq7wecgrqpL2/cc6TiV3agcaEOUguGLzrTTj+
	 QQJyHxOsGRalYuB/C6ltk1JlWM8aA2y+tgJdFb3aqOR0Z6vs1ZKlCMy0T4hwdw/ojb1Dx
	 qqWcYZJob3e+Ce9g//smxZI7sRzoJ123o4Cpgn+5EOW8JaX2Jw8M+KFAEWnIewEIv3lic
	 Q5/pHHbrRgCmd/z5lMj5Nqwid81oN5jmx2BbxBa3vIR4lI0htlu8g1aSEfXNl/YVqlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=lxHt3HBY;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id BB191606A32C
	for <iommu@lists.linux.dev>; Fri, 18 Dec 2026 05:27:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB191606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=lxHt3HBY
Received: from localhost (unknown [4.194.122.136])
	by linux.microsoft.com (Postfix) with ESMTPSA id 689F020B716C;
	Thu, 17 Dec 2026 21:27:07 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com 689F020B716C
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797571631;
	bh=7n5NAaaGp5b2mJsBlWzSpafVKIR7xegqWl1fX5JFczk=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References:From;
	b=lxHt3HBYsT6d7OUEuMfqSrOI3lUdXlZ1OBCfU8YSK7PSZdyAJk4JmVAMS1CYPUISo
	 jPaxvODy+ysAA0gFlkcOtTuMgr7+EX+u/NwyHIovPW9OvNOGIi9o3CWeEJeMZkpsvU
	 8NMm4pmI+hGOMNQTpEjIEpjR1LQE8jeIAR/vFjDY=
Date: Thu, 17 Dec 2026 21:27:02 -0800
From: Jacob Pan <jacob.pan@linux.microsoft.com>
To: John Garry <john.garry@arm.com>
Cc: "iommu@lists.linux.dev" <iommu@lists.linux.dev>,
 linux-kernel@vger.kernel.org, Robin Murphy <robin.murphy@arm.com>, Joerg
 Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>, Jason Gunthorpe
 <jgg@nvidia.com>, jroedel@suse.de, mrathor@linux.microsoft.com, Zhang Yu
 <zhangyu1@linux.microsoft.com>, jacob.pan@linux.microsoft.com
Subject: Re: [PATCH] iommu/dma: Check deferred flush cap for DMA-FQ runtime
 transition
Message-ID: <20261217212702.00001695@linux.microsoft.com>
In-Reply-To: <8b743f47-180f-4d0d-8402-46a3cba2d586@arm.com>
References: <20261214215843.2413410-1-jacob.pan@linux.microsoft.com>
	<8b743f47-180f-4d0d-8402-46a3cba2d586@arm.com>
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

Hi John,

On Wed, 16 Dec 2026 08:08:59 +0000
John Garry <john.garry@arm.com> wrote:

> On 12/14/26 21:58, Jacob Pan wrote:
> >   	return -EINVAL;
> >   }
> > diff --git a/drivers/iommu/iommu.c b/drivers/iommu/iommu.c
> > index b486b8bbd1fc..15fb580609ad 100644
> > --- a/drivers/iommu/iommu.c
> > +++ b/drivers/iommu/iommu.c
> > @@ -3277,7 +3277,9 @@ static ssize_t iommu_group_store_type(struct
> > iommu_group *group, /* We can bring up a flush queue without
> > tearing down the domain. */ if (req_type == IOMMU_DOMAIN_DMA_FQ &&
> >   	    group->default_domain->type == IOMMU_DOMAIN_DMA) {
> > -		ret = iommu_dma_init_fq(group->default_domain);
> > +		gdev = list_first_entry(&group->devices,
> > +					struct group_device,
> > list);  
> 
> There is a later check for no devices in the group when we don't do
> this special transistion:
> 
> /* Otherwise, ensure that device exists and no driver is bound. */
> if (list_empty(&group->devices) || group->owner_cnt) {
> 
> Please check that.
I am not following. The check above for the shortcut transition is
reached only if the list is not empty. Because under the same group
mutex, default_domain gets cleared when the list is empty.

Maybe I missed your point?

> 
> > +		ret = iommu_dma_init_fq(group->default_domain,
> > gdev->dev); if (ret)
> >   			goto out_unlock;
> >   
> > --   

