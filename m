Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437183;
	b=XIvGUInsGbGyGMxqArBNlk5JdlrLybGvKPbVXAHYii3FjrdBCTOdpm8Qncg6A9+EJxDo
	 7iWvqWfFcmMy+dklKjd0CMSHtKlzWp4zktgH4hTTuLVBCNkhRO/TeeqvE1x0iJbL6WCLl
	 wQoVYXSq5TFIU3WFACwL4VWM6hUiKjVN0W1/Ee47bWDOOnnoNhw014mHmUQQLPLCR5Ssr
	 nLm1KgMSvY++JjzJZCMhalGE49wocBJiexuMHKfrYV+BMF+ycue8tO5pb/MGIEaqk5ko4
	 BPKjxEPYXa8RFWADNphaDcvnjGnKaPu8ATl51uO0ObzZ5R/Eonrm8AUQOB/ZR8iCNjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437183;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=U/JZLtrKjXK3VF4UQMl41xj50L2i88BIfD5iMk/nVB8=;
	b=ILID7Hw5Y1J+PDrfHep78Ntg4XfnpGd1Mf3Blx6nGlpQiZbxYGf7PGYWKCJpmwBe3RTp
	 ckZLBPc3RLmrhGhAB83I7Iwp/U9Kv1kn5IEdIx2Q21vH/DjNrdPcwq61hiEODed1Icm+L
	 2l0IlN5/J+UGo1a+2DZ6bf1L9071B5PN8uMGlukSuJHUqIfoTmO1YpTZEVEONhptJ/JnI
	 6z0nr0FIh5FZ+EbyWoGXJMxQhD1f39iLsCGjbjRmcT4YERjsncs1pWhlbKVS6C65sR+R/
	 KECHru5Zv2lQfi6Ujjw6UwXc05/gXaiaHlXD1jzpnB25N36LRskqtVMH6PHQM4ps4dw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=rjlc95fU;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 36252606A32D;
	Wed, 16 Dec 2026 16:06:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36252606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=rjlc95fU
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 7295D143D;
	Wed, 16 Dec 2026 08:06:18 -0800 (PST)
Received: from [10.2.212.23] (e121345-lin.cambridge.arm.com [10.2.212.23])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 9693A3F628;
	Wed, 16 Dec 2026 08:06:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797437181; bh=eJtW1hE8oTgr5KY2fBOqnjnLCFWLjlkVAxCodQUD3oM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=rjlc95fUl6g+mt7UJvzS9qtNYyiL4p4xwjS2GFzJM7hCjHk1OMXo7W6Z066YH+Huh
	 eFizP9+eNzHE3unTZTFn0NqwOOLxku1TFmlzbwGKyli3HA/XT35SMNmURa7LW0ZcJB
	 cMwJYdRtqN3vB06qIwYaak8F+BnROb4ZVNLZu+OY=
Message-ID: <e68352b9-7f0e-406f-80c2-680a239a9839@arm.com>
Date: Wed, 16 Dec 2026 16:06:12 +0000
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
To: Nicolin Chen <nicolinc@nvidia.com>, Jason Gunthorpe <jgg@nvidia.com>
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
 <13fb5b58-1945-4c4d-9b68-0dd6d048405e@arm.com>
 <20261211203448.GA3108195@nvidia.com> <axx1rksrpuHf7Yg8@nvidia.com>
From: Robin Murphy <robin.murphy@arm.com>
Content-Language: en-GB
In-Reply-To: <axx1rksrpuHf7Yg8@nvidia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 11/12/2026 10:14 pm, Nicolin Chen wrote:
> On Fri, Dec 11, 2026 at 04:34:48PM -0400, Jason Gunthorpe wrote:
>> On Fri, Dec 11, 2026 at 08:00:16PM +0000, Robin Murphy wrote:
>>> On 08/12/2026 6:06 pm, Jason Gunthorpe wrote:
>>>>> [ ... 14 lines skipped ... ]
>>>>> Linux's model requires a device to either use T=0 or T=1. Aside from MSI,
>>>>> it cannot use T=0 for normal DMA once moved into T=1 mode, since the device
>>>>> will have IOVA's that are not valid in T=0.
>>>>>
>>>>> A strict IOMMU_RESV_DIRECT region sets require_direct for the device. One
>>>>> such region is the MSI doorbell RMR that the VMM creates for an accelerated
>>>>> vSMMU. The core then refuses the blocking domain for that device, and the
>>>>> IOMMU fails to register. At release, the core also moves such a device to
>>>>> an identity domain. Skip both for a device behind a bypassed vIOMMU. This
>>>>> vIOMMU is not in the DMA path of the device, so it needs no 1:1 mappings.
>>>>> Keep require_direct as reported by firmware, for a future paging domain.
>>>>
>>>> This argument gets a bit lost.
>>>>
>>>> We need to decide what RMR even means for a CC device. IMHO RMR is
>>>> supposed to mean a translation that is continuously in effect from
>>>> boot and into the OS. The only translations that could possibly meet
>>>> that have to be T=0, so implicitly a RMR must be describing a T=0 DMA
>>>> as well.
>>>>
>>>> It has to be this way because the T=1 translation MUST be blocked
>>>> during the period of LOCKED -> RUN, so it is nonsense to ask for a RMR
>>>> on the T=1 space.
>>>>
>>>> Thus if RMR only applies to T=0 traffic, by our definition, then we
>>>> should ignore it in the vIOMMU driver that handles only T=1 traffic.
>>>
>>> At least in Arm CCA terms, I would go as far as loudly rejecting any RMRs
>>> associated with a Realm SMMU at all as a firmware bug.
> 
> In that case, maybe arm_smmu_rmr_install_bypass_ste() should error
> out for T=1 vSMMU, instead of silently skipping?

Yes, that is where I believe we should start from, at least. If we're 
booting up our confidential environment and find we're being told "oh 
hey here's this unidentified device you didn't necessarily ask for and 
by the way you must give it uninterrupted access to all your private 
memory at all times", does it really seem like a good idea to blindly 
accept that?

>> I would love that, unfortunately we still rely on RMR to setup the MSI
>> mappings for the guest due to the unresolved issues over there..
>>
>> Ah, but maybe we just shouldn't do that anymore?? If there is no T=0
>> vIOMMU then we don't need the RMR!

Right. the VMM still needs to do all the host-side S2 IOMMUFD stuff to 
marshal T=0 traffic same as any regular Non-Secure assignment, 
accordingly with however it's doing any kind of interception and 
rewriting of MSI address/payload data, but all of that is invisible to 
the Realm itself, since the Non-Secure (T=0) address space is entirely 
separate from even the Realm (T=1) view of shared pages from NS PAS.

Also remember that IORT RMRs can't specifically express "MSI" regions 
anyway, so it would take some pretty grotty hacks in the IORT code to 
attempt to guess what might mean what beyond the existing hard-coded 
HiSilicon quirk.

>> Nicolin what do you think about that from a qemu side?
> 
> I gave it a try. QEMU uses a separate model/driver for a T=1 vSMMU.
> It can just skip the RMR in IORT, while a regular T=0 vSMMU should
> still expose one.
> 
>> Though I heard rumors we might see T=1 MSI down the road, so we'd have
>> to really fix the MSI troubles before we get there.

As I've said before, T=1 should actually be much less of a concern, 
because the fact that the MSI-X capability is locked means that 
VFIO-style interception is then impossible from the host side anyway. 
The VMM just has to make sure that whatever the Realm might program into 
the endpoint will work, which means the only real option is presenting a 
vITS topology which can just be statically mapped to the underlying 
Realm ITS(es) at S2 (and the main issue is getting the Realm ITS driver 
to agree with the RMM/host about EventIDs).

Thanks,
Robin.

> We have some shared interest with riscv, as you might remember:
> https://lore.kernel.org/linux-iommu/atoeGhJkcgy2G1tO@orel/
> 
> It'd be nice that we should push it forward eventually.
> 
> Thanks
> Nicolin

