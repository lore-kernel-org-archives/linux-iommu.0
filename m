Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797617696;
	b=COhUje8CVBT1vLNQ40S2Xab9ZJL61ox5Lm4S1iQz28eGKC2QbgNUu1UWXegIb8zTS+7Y
	 OhoJ8aECy/HWW0CckCtqPhEj7NU7rTrEngmoN8HqXJl3tSXjGbaMf3+YbiJUR7dFW4gKA
	 +GLELsZ3QCUk4nBzonX2I9l6ektVStH8f28Fv2SHSqEsl/xd8TuVvGH4tedHsUfN8ywHw
	 EG16diEOk4wlc3sCVzo5JBQw4/vqZCtwzKYC56o85xf8AtxdbjSkKQJwxIDcY+eg1pgFK
	 Wd80wBQHiELjItvJGXthHdWncMrVcWryRP7YkDd2BNiRLgVi3oHozJ5CdM0rYqRuOtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617696;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:In-Reply-To:References:Organization:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-Spam-Status:
	 X-Spam-Checker-Version;
	bh=jdiwv6bur7tF1eW8Af/Relb4RB42VHUZ83CqF9kRCAI=;
	b=cA0IPfJikYCgLv76yNuQX5II0cZ6Cnw2sAOI5jqC/fPABw9Wdu3/P2ZvrAcr7qhKOyRP
	 gH6xJSs0N2qOjGCeYqj9UbOfgo37IUh9JapgaxRxLeJtEwaUqjFTM///Wh8YfKAG87fQq
	 /LCtbSeSI9FOklz36uQeokbwnSD3ocK+8AWj3AOTnXYmosxtdHaPVBHlyZjJOZeSPKcbK
	 THoQYeghtr9+OY182EfwDPDLTsHnN5o9xoLyn4VvfTEOhSeP9ONgsT1AzWLA7/o1RRJGr
	 pGX4hRY074wb/ksAFux/7TwqqYUPmjhfdbQufyijKn+F9Xg+BcftkU/NUOgqq3bNzlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=r0PGcNqK;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4D66D606A684
	for <iommu@lists.linux.dev>; Fri, 18 Dec 2026 18:14:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4D66D606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=r0PGcNqK
Received: from localhost (unknown [4.194.122.136])
	by linux.microsoft.com (Postfix) with ESMTPSA id A43DB20B716D;
	Fri, 18 Dec 2026 10:14:49 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com A43DB20B716D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797617694;
	bh=jdiwv6bur7tF1eW8Af/Relb4RB42VHUZ83CqF9kRCAI=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References:From;
	b=r0PGcNqKta4ZmKOtg0SgW9cHxRn3z/bYMkTvHmxE4sb+PIUmcn8Rig7+BdI2g8mlO
	 Q0mJpe9sBWYfT1rjVXVykLNWeItAXucTrHLPgnfOPAyXbYUzLnyqVAqjqh88trI6sH
	 ZRE7JzIfIgKsUCjvbQ5appYgEwqTMhIIWPfldhYY=
Date: Fri, 18 Dec 2026 10:14:45 -0800
From: Jacob Pan <jacob.pan@linux.microsoft.com>
To: John Garry <john.garry@arm.com>
Cc: "iommu@lists.linux.dev" <iommu@lists.linux.dev>,
 linux-kernel@vger.kernel.org, Robin Murphy <robin.murphy@arm.com>, Joerg
 Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>, Jason Gunthorpe
 <jgg@nvidia.com>, jroedel@suse.de, mrathor@linux.microsoft.com, Zhang Yu
 <zhangyu1@linux.microsoft.com>, jacob.pan@linux.microsoft.com
Subject: Re: [PATCH] iommu/dma: Check deferred flush cap for DMA-FQ runtime
 transition
Message-ID: <20261218101445.00007ec6@linux.microsoft.com>
In-Reply-To: <11c8a7d3-a9a2-4eb4-8ef9-dbfe25353b84@arm.com>
References: <20261214215843.2413410-1-jacob.pan@linux.microsoft.com>
	<8b743f47-180f-4d0d-8402-46a3cba2d586@arm.com>
	<20261217212702.00001695@linux.microsoft.com>
	<11c8a7d3-a9a2-4eb4-8ef9-dbfe25353b84@arm.com>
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

On Fri, 18 Dec 2026 10:50:57 +0000
John Garry <john.garry@arm.com> wrote:

> On 12/18/26 05:27, Jacob Pan wrote:
> > Hi John,
> > 
> > On Wed, 16 Dec 2026 08:08:59 +0000
> > John Garry <john.garry@arm.com> wrote:
> >   
> >> On 12/14/26 21:58, Jacob Pan wrote:  
> >>>    	return -EINVAL;
> >>>    }
> >>> diff --git a/drivers/iommu/iommu.c b/drivers/iommu/iommu.c
> >>> index b486b8bbd1fc..15fb580609ad 100644
> >>> --- a/drivers/iommu/iommu.c
> >>> +++ b/drivers/iommu/iommu.c
> >>> @@ -3277,7 +3277,9 @@ static ssize_t iommu_group_store_type(struct
> >>> iommu_group *group, /* We can bring up a flush queue without
> >>> tearing down the domain. */ if (req_type == IOMMU_DOMAIN_DMA_FQ &&
> >>>    	    group->default_domain->type == IOMMU_DOMAIN_DMA) {
> >>> -		ret = iommu_dma_init_fq(group->default_domain);
> >>> +		gdev = list_first_entry(&group->devices,
> >>> +					struct group_device,
> >>> list);  
> >>
> >> There is a later check for no devices in the group when we don't do
> >> this special transistion:
> >>
> >> /* Otherwise, ensure that device exists and no driver is bound. */
> >> if (list_empty(&group->devices) || group->owner_cnt) {
> >>
> >> Please check that.  
> > I am not following. The check above for the shortcut transition is
> > reached only if the list is not empty. Because under the same group
> > mutex, default_domain gets cleared when the list is empty.
> > 
> > Maybe I missed your point?  
> 
> ok, if it is guaranteed that the group is not empty for this case
> then no problem. I was just pointing out that the later list_empty()
> implies that the group may be empty.
> 
> However, please note that I could create an artificial crash on
> mainline with the following change:
> 
> -------8<-------
> static ssize_t iommu_group_store_type(struct iommu_group group,
> const char buf, size_t count)
> {
> @@ -3272,6 +3273,7 @@ static ssize_t iommu_group_store_type(struct 
> iommu_group group,
> req_type = 0;
> 	else
> 		return -EINVAL;
> 
> +	msleep(10000);
> +
> 	mutex_lock(&group->mutex);
> 	/* We can bring up a flush queue without tearing down the
> domain. / ------->8-------  
> 
> # cat /sys/kernel/iommu_groups/6/type
> DMA
> # ls -l /sys/kernel/iommu_groups/6/devices
> total 0
> lrwxrwxrwx 1 root root 0 Dec 18 10:45 0000:00:1f.0 -> 
> ../../../../devices/platform/40000000.pci/pci0000:00/0000:00:1f.0
> # echo "DMA-FQ" > /sys/kernel/iommu_groups/6/type &
> # echo 1 > /sys/bus/pci/devices/0000:00:1f.0/remove
> [ 661.430578] sd 0:0:0:0: [sda] Stopping disk
> [ 758.779835] Unable to handle kernel NULL pointer dereference at 
> virtual address 0000000000000000
> 
> ...
> 
> [ 758.783514] Call trace:
> [ 758.783575] iommu_group_store_type+0x17c/0x238 (P)
> [ 758.783699] iommu_group_attr_store+0x24/0x38
> [ 758.783850] sysfs_kf_write+0x7c/0x94
> [ 758.783984] kernfs_fop_write_iter+0x134/0x1e8
> [ 758.784120] vfs_write+0x294/0x43c
> [ 758.784240] ksys_write+0x70/0x108
> [ 758.784368] __arm64_sys_write+0x18/0x24
> [ 758.784497] invoke_syscall+0x54/0x108
> [ 758.784657] el0_svc_common.constprop.0+0x40/0xe0
> [ 758.784824] do_el0_svc+0x1c/0x28
> [ 758.784984] el0_svc+0x38/0x1d0
> [ 758.785102] el0t_64_sync_handler+0xa0/0xe4
> [ 758.785233] el0t_64_sync+0x198/0x19c
> [ 758.785385] Code: 97dc85dd aa1603e0 941b8dd9 f9405260 (b9400001)
> [ 758.785472] ---[ end trace 0000000000000000 ]---
> 
> Maybe we need something like this:
> 
> -------8<-------
> 
> commit de54289e4a7e5b8e382b0eeecb0aef41ef780a1c (HEAD)
> Author: John Garry <john.garry@arm.com>
> Date:   Fri Dec 18 10:35:08 2026 +0000
> 
>      iommu: check group->default_domain under lock in 
> iommu_group_store_type()
> 
>      The group->default_domain is not checked under the group mutex in
>      iommu_group_store_type(). Then we deference the
> group->default_domain under the lock.
> 
>      If all devices are removed after checking the default_domain
> initially, then it becomes NULL and we get a NULL deref.
> 
>      Move the check to under the group lock.
> 
> diff --git a/drivers/iommu/iommu.c b/drivers/iommu/iommu.c
> index 5b2986210239..af2cd2725c80 100644
> --- a/drivers/iommu/iommu.c
> +++ b/drivers/iommu/iommu.c
> @@ -3260,7 +3260,7 @@ static ssize_t iommu_group_store_type(struct 
> iommu_group *group,
>          if (!capable(CAP_SYS_ADMIN) || !capable(CAP_SYS_RAWIO))
>                  return -EACCES;
> 
> -       if (WARN_ON(!group) || !group->default_domain)
> +       if (WARN_ON(!group))
>                  return -EINVAL;
> 
>          if (sysfs_streq(buf, "identity"))
> @@ -3276,6 +3276,10 @@ static ssize_t iommu_group_store_type(struct 
> iommu_group *group,
>          msleep(200000);
> 
>          mutex_lock(&group->mutex);
> +       if (!group->default_domain) {
> +               ret = -EINVAL;
> +               goto out_unlock;
> +       }
looks good to me, moving the default_domain check inside the mutex will
fix the race with deinit.

This is a separate bug fix patch, right?

>          /* We can bring up a flush queue without tearing down the 
> domain. */
>          if (req_type == IOMMU_DOMAIN_DMA_FQ &&
>              group->default_domain->type == IOMMU_DOMAIN_DMA) {
> ------->8-------  
> 
> Thanks,
> John

