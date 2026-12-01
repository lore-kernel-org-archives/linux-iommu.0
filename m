Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796126174;
	b=nTEoHqkV26rWeZIMLqp5qvKDH5k2akHBak0FFHgx45dALC8uOtWAxrJnq7oRwsBzmH3I
	 HqUoG1WlCp0SJ+1GjG5dkoWm2xzpIUa7/lz4NqZB+GFDNpvBH7YzjaUdMqRc9ey06bV1/
	 rDasDpcNMU2o+rnZBDLJDkhEbmzfxaTKxv9fm2XsxrWG05QlSbAJlR24mbvxpD68MdJLW
	 YZrkL2XfGlsJUZdJ2qakAHcmWiV/vuTYGhbQvRu1a5CDkA9JZ0qDtS0rJWU3HaTdErdMu
	 MGpPMGQPrhAEclx9YT39SQXm/Chj6LYgZjF/GOlhcR/hNflaEhsqYagRwzFFOKO+5ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796126174;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=ROqDglMAm14LZ5zbRvXqRR2yOaFzAkZ/wIwl1bJFU3E=;
	b=VfKlUjN+p0xrFp9AEbMO2lFyoaxdS6jyWpkUfS1vC83oWG3MXbVDc6bQheT8Pz2/Q5Ei
	 YMSoya5yqxM/CztVc1pAkWX7s9pe6CPA3CZYyBQkJj97m9KoV14nP1h7Al9GekEjeRrAp
	 TjymKaLTQh8Kjt9fFEwSsaMZo+YjG1RSIm97J2yGOADiIN5CWaAo7Zk9oAbJoHEkm/i36
	 BW6T0xF+RVylLltxyjhrJbMGo0TlAgQ5wZ7r8Te8Ah5DOZZdq3j9JiYZXN7prUGFTzA5g
	 GRVxOYXQv5kHmChILeyWla6dcaIg6zxVSiDjZgYM3fOAAmq7HwByBNuKnGCSBkNKzLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Z84MTrTl;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 68584606A31A
	for <iommu@lists.linux.dev>; Tue,  1 Dec 2026 11:56:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68584606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Z84MTrTl
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 98059497;
	Tue,  1 Dec 2026 03:56:10 -0800 (PST)
Received: from [10.57.72.26] (unknown [10.57.72.26])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 6692E3F7D8;
	Tue,  1 Dec 2026 03:56:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796126173; bh=+uwdtW3AoBOMS74pjH8JNUI/zWedPWG3/iA+PBQTtmQ=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=Z84MTrTl1wuVAv8OmT2yYc6yN2VGaPtaNQdUTVOj+fbBXpBlk2auFMlhVpHb1A464
	 8PSwElZ/xIDvQlftItTrvT+JWDZToVDb67wcNZejP4RXY4yomoL+olmzi/CRJIBmMU
	 JHK5n5MeKmxKNfhEUYpWxmzF/4Ro1/qMMvGuA3BA=
Message-ID: <2ea06ad1-779d-47fd-aa7a-20aba129d14e@arm.com>
Date: Tue, 1 Dec 2026 11:56:00 +0000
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
Subject: Re: rk3588: VOP IOMMU faults at boot while the firmware window is on
To: Chaoyi Chen <chaoyi.chen@rock-chips.com>,
 Francesco Saverio Pavone <pavone.lawyer@gmail.com>,
 Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>,
 Heiko Stuebner <heiko@sntech.de>, Sandy Huang <hjc@rock-chips.com>,
 Andy Yan <andyshrk@163.com>
Cc: Damon Ding <damon.ding@rock-chips.com>,
 Jagan Teki <jagan@amarulasolutions.com>, Lucas Tanure <tanure@linux.com>,
 Jiaxing Hu <gahing@gahingwoo.com>,
 Sebastian Reichel <sebastian.reichel@collabora.com>,
 Cristian Ciocaltea <cristian.ciocaltea@collabora.com>,
 iommu@lists.linux.dev, dri-devel@lists.freedesktop.org,
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org
References: <16FDB47B-9986-417E-B081-89A381BE9411@gmail.com>
 <d16afa17-f0ce-413c-87c0-bbc88e79def4@arm.com>
 <d8fb719b-c30f-45cb-9f20-4dece304d8ff@rock-chips.com>
From: Robin Murphy <robin.murphy@arm.com>
Content-Language: en-GB
In-Reply-To: <d8fb719b-c30f-45cb-9f20-4dece304d8ff@rock-chips.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

On 2026-12-01 1:47 am, Chaoyi Chen wrote:
> Hi Robin,
> 
> On 11/30/2026 7:40 PM, Robin Murphy wrote:
>> On 2026-11-29 9:38 am, Francesco Saverio Pavone wrote:
>>> Hi,
>>>
>>> On a ROCK 5B+ (RK3588) booted from EDK2 with the display on, plain
>>> v7.4-rc4 logs this around the VOP bind:
>>>
>>>    platform fdd90000.vop: Adding to iommu group 7
>>>    ...
>>>    rk_iommu fdd97e00.iommu: Enable stall request timed out, status: 0x00001d
>>>    rk_iommu fdd97e00.iommu: Enable stall request timed out, status: 0x00030b
>>>    rockchip-drm display-subsystem: bound fdd90000.vop (ops vop2_component_ops)
>>>    rk_iommu fdd97e00.iommu: Page fault at 0x00000000e6810000 of type read
>>>
>>> Bank 0 stalls. Bank 1 is paging with a page fault active, bus id 0xc,
>>> and never stalls. The stall lines and a page fault come once more
>>> about 13 s into the boot.
>>>
>>> This looks like what Jagan Teki reported for RK3328 in 2023 [1], where
>>> Robin pointed out that resetting the IOMMU while bootloader framebuffer
>>> traffic is still going through is a problem of its own. Lucas Tanure's
>>> PX30 patch from 14 Nov [2] deals with the same kind of master at reboot.
>>>
>>> What I traced here: the firmware leaves one window enabled (Esmart2 on
>>> VP2) and it keeps reading its framebuffer. Paging is first enabled from
>>> the IOMMU's runtime resume, the read faults because that address is not
>>> mapped, and the stall times out. b10d5920cafa acks the stale fault, but
>>> the window is still running and faults again at once. A 7.2-rc5 tree
>>> without that commit logs the same two lines. Jiaxing Hu's patch from
>>> 23 Nov [3] does not change them either: both banks report paging
>>> enabled, so its check does not trigger.
>>>
>>> As an experiment, on a tree with Collabora's rockchip-devel on top, I
>>> disabled that window, put VP2 in standby and waited for it before
>>> letting the IOMMU enable paging. That took 22 and 31 ms in two boots
>>> and the two lines were gone in both. The hack does it from
>>> rockchip-iommu.c by writing VOP registers, so it is not a patch. I can
>>> post it for reference.
>>>
>>> Where should this be handled? The driver has no get_resv_regions, so
>>> iommu-addresses on a firmware framebuffer node would not help today.
>>> The reset that Collabora's tree does in vop2_bind() comes after the
>>> first paging enable: with it the page fault line is gone, the two stall
>>> lines stay. Or is the firmware expected to turn the display
>>> off?
>>
>> Yes, strictly the boot protocol per Documentation/arch/arm64/booting.rst includes "Quiesce all DMA capable devices [...]". However if you do want to properly support live splash screen handover then someone needs to hook up all the relevant reserved region handling in the IOMMU driver. The difference since 2023 is that we do now have common DT bindings and core infrastructure to allow for doing that in a standard and fairly straightforward way.
> 
> I think you mean this series? Thank you, that's very helpful.
> 
> https://lore.kernel.org/all/20230120174251.4004100-3-thierry.reding@gmail.com/

Yup, that's the one. The common get_resv_regions helper should handle 
that side of things; what needs a bit of care is the IOMMU driver's own 
initial probe and reset to make sure that it doesn't inadvertently block 
reserved region in the period before we get to the default domain setup 
in iommu_device_register() or a subsequent device_add notifier. With RPM 
we might also need to do something to prevent suspending the IOMMU until 
we're properly linked to the RPM state of a reserved-region consumer - 
I've not thought about that aspect before...

Thanks,
Robin.
