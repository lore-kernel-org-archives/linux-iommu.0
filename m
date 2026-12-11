Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797019224;
	b=pBBvExBCSBzY72zNEp9nNYZR3b7QnMLMpfaL6zIf+T6bKgGNIyZk7FSnbj239hn4dSvs
	 SSwGCI6Zlt8mx40m/4Gm5nhBL2sbP9GpBJMbu3bDpfcodrPIG4RDjweecRLpXbPE/2AXU
	 HZzm7txzwd+i0nxApZqOB/99WAeaPtBVkYqOfkZ06a07syWi3O+W2uiAOD6ak78syRYvc
	 7ijhMYNcwvxevqlLI5KwGMaoJ6hUMgI9qA7ffnDmiH+zwDaH3Iq3nSrQgkDKzqlzcvJlb
	 NIV/cDtunTvxFyYwKmE3go/o8A2IL1XHLQ3aEdy9XAAWSOmGB/NewTBo7KR1PltlPcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797019224;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=zQ249i17jCtZBo5eWYnc6xyXUzKqCdZT08DLUVx3BOg=;
	b=W4qx5RemQ9YAWPU0ayZ/YDpr09smDkWtPYtsUl5k9NZn0Mg83x3XovTPw9xAlXz0tuH+
	 LX5q83/+ggZ7I0fXporxU+ih9lYmSPCe6+KprDWr0I6mJyibOp4pS9Q+N3OpucLQ1vzar
	 rRdI8w7YJYhmCpXVT62GKmZMOXM8dm0NmablJzmAtEm8dEWziP1b+RZULB0PW/WcMJvxH
	 VKJ6WYs6s2xLwAozaOv7GAjGD0DvKBbJEJiP8keXLeIGa6OMBHFZAXEJ+lEfN4WOHEtOK
	 kCWNp61wcnzl0hXUI9a3B3jgCoVTb8BADB+lNUnYK6BQ/JOcsbFOZ7iAjEYml7rgJbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=AcbcsFvo;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A3647606A31D;
	Fri, 11 Dec 2026 20:00:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3647606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=AcbcsFvo
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id ECEB01476;
	Fri, 11 Dec 2026 12:00:19 -0800 (PST)
Received: from [10.2.212.23] (e121345-lin.cambridge.arm.com [10.2.212.23])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 4D2053F7B4;
	Fri, 11 Dec 2026 12:00:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797019222; bh=z4l++JNGYTOVXkXredrk9GrmOqHV2n6K7v4u/Kvf0pI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=AcbcsFvo+UKsICniF4LQn1Xce5O5CKx6/5Rwb8ddJU+xq48LLxYIh570V7mYr+2H/
	 7sFJl1vwuwqpomcHuT7BmePNe1c469GtcKyIi6WrNyReG/OlTfHvCc2XeKANlgievf
	 wwzmVspKD9bsX/VZymun23LmgqNwoaMu4JYEhQ88=
Message-ID: <13fb5b58-1945-4c4d-9b68-0dd6d048405e@arm.com>
Date: Fri, 11 Dec 2026 20:00:16 +0000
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
Subject: Re: [PATCH v4 5/6] iommu: Use the blocking domain for a bypassed
 confidential vIOMMU
To: Jason Gunthorpe <jgg@nvidia.com>, Nicolin Chen <nicolinc@nvidia.com>
Cc: joro@8bytes.org, Will Deacon <will@kernel.org>,
 Catalin Marinas <catalin.marinas@arm.com>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, rafael@kernel.org,
 Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
 Marek Szyprowski <m.szyprowski@samsung.com>, aneesh.kumar@kernel.org,
 Mark Rutland <mark.rutland@arm.com>, Pranjal Shrivastava <praan@google.com>,
 Mostafa Saleh <smostafa@google.com>, linux-kernel@vger.kernel.org,
 iommu@lists.linux.dev, driver-core@lists.linux.dev,
 Sonang Patel <sonangp@nvidia.com>, Ankit Agrawal <ankita@nvidia.com>,
 shameerali.kolothum.thodi@huawei.com
References: <cover.1796069375.git.nicolinc@nvidia.com>
 <940a7b791a0dd92686f885e0ade80cc75f9a9a58.1796069375.git.nicolinc@nvidia.com>
 <179675319894.947151.6138163221081549696.b4-review@b4>
From: Robin Murphy <robin.murphy@arm.com>
Content-Language: en-GB
In-Reply-To: <179675319894.947151.6138163221081549696.b4-review@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 08/12/2026 6:06 pm, Jason Gunthorpe wrote:
>> [ ... 14 lines skipped ... ]
>> Linux's model requires a device to either use T=0 or T=1. Aside from MSI,
>> it cannot use T=0 for normal DMA once moved into T=1 mode, since the device
>> will have IOVA's that are not valid in T=0.
>>
>> A strict IOMMU_RESV_DIRECT region sets require_direct for the device. One
>> such region is the MSI doorbell RMR that the VMM creates for an accelerated
>> vSMMU. The core then refuses the blocking domain for that device, and the
>> IOMMU fails to register. At release, the core also moves such a device to
>> an identity domain. Skip both for a device behind a bypassed vIOMMU. This
>> vIOMMU is not in the DMA path of the device, so it needs no 1:1 mappings.
>> Keep require_direct as reported by firmware, for a future paging domain.
> 
> This argument gets a bit lost.
> 
> We need to decide what RMR even means for a CC device. IMHO RMR is
> supposed to mean a translation that is continuously in effect from
> boot and into the OS. The only translations that could possibly meet
> that have to be T=0, so implicitly a RMR must be describing a T=0 DMA
> as well.
> 
> It has to be this way because the T=1 translation MUST be blocked
> during the period of LOCKED -> RUN, so it is nonsense to ask for a RMR
> on the T=1 space.
> 
> Thus if RMR only applies to T=0 traffic, by our definition, then we
> should ignore it in the vIOMMU driver that handles only T=1 traffic.

At least in Arm CCA terms, I would go as far as loudly rejecting any 
RMRs associated with a Realm SMMU at all as a firmware bug. If the 
physical device does have some pre-existing dependency on some 
Non-Secure memory reservation then we're clearly never going to give 
that memory to a Realm anyway, so there's not even anything meaningful 
to describe. And while boot firmware _within_ a Realm (e.g. EDK2) might 
choose to trust a device and do DMA for itself prior to starting Linux, 
once Linux takes over ownership of memory, I don't think it has any 
obligation to agree with EDK2's decision until it has been able to make 
its own attestation, therefore it should be free to stop and reset any 
device if that wasn't done already. Especially when there _isn't_ a 
stage 1 SMMU to offer any intra-Realm isolation.

Thanks,
Robin.

> With that explanation your prior approach to just fully ignore it
> (don't read it, don't set require_direct) looks better. When I looked
> at the last version I was thinking we'd want to set the RMR back up on
> the T=1 flow.. But I can't defend anyone doing that..
> 
>> Reject sysfs domain changes, driver-managed group attachment, and any PASID
>> attachments that would install a translating domain. The state is uniform
>> across each group, since all devices on a confidential IOMMU bypass it now.
> 
> I think this will not last, we need a way to set the target domain
> policy before we set the trust level and bind a driver. That should be
> done through this sysfs.
> 
> But, I think that can wait for another series which should more
> broadly make it so the iommu domain is left at blocking until a driver
> is bound. The default domain would still be allocated and can still be
> manipulated.
> 
>> [ ... 155 lines skipped ... ]
>> @@ -4268,8 +4315,9 @@ int iommu_dma_prepare_msi(struct msi_desc *desc, phys_addr_t msi_addr)
>>   		return ret;
>>   
>>   	mutex_lock(&group->mutex);
>> -	/* An IDENTITY domain must pass through */
>> -	if (group->domain && group->domain->type != IOMMU_DOMAIN_IDENTITY) {
>> +	/* An IDENTITY domain or a confidential vIOMMU passes MSI through */
>> +	if (group->domain && group->domain->type != IOMMU_DOMAIN_IDENTITY &&
>> +	    !dev->iommu->iommu_dev->cc_private) {
> 
> I would reword this comment
> 
> An IDENTITY domain must pass through. A device in a CC VM must always
> use T=0 for MSI, and T=0 is always identity if a private IOMMU is
> present.
> 

