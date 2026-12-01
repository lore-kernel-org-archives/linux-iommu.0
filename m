Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.236.53.92
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796094716;
	b=Em66CjENurMLz7U3fbZROHraLTc9NuP/kdXSymPiExWjU6WrPyk+xgLnVJFfqeIuueGc
	 6WONHYs/5a86BKqXUFMBnEv8PvgOmTDjHg0/s/Vp1eGZu5g16HlgRTiFYkSzuV1+DIcxC
	 jyBmR4M/4q/WwG1mF4uX0hQdtY0lG1mdGqg5mmxMylzjsOlTv8SrERFHcLBw+Stz3r1cJ
	 8pIZcyJy6SIcjKWm4Ngy9xP4e4MxmcqGHMMsLR088F23CbILZgJIbLxwjKdSxvVTtLkfh
	 jA+XiSuZzctVFlmiqGxJtus11JXm4S/i0tixEYafNcTGjb9fznkajwJF/cefGkb5GDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796094716;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=GcXr+P6LcF8GiCLSeoBiMmrUrbciqzxNICyL1SulK5U=;
	b=AM7uDmhg9hs1N9AMx/unmoGE7pVqOX+1HUaox7c1KGcwnk6eLuWh/U+d/++NhO3hlgGW
	 JmwaTBDx0o8cHnMSA70vCsFv6mThhPiJvSBa56zreaXp5+YfGtIjo/ySRpmBlegQ6lkvi
	 w7X26P/lcAu/GLUJYozGhHPNq7qFmiy2qTQTFtf1sC4+VwlmQYV7SyRQSW3vP36W6TotV
	 khZWG7XSLrLOi6LtqinXprlO8xPNwpb/jb2MRgkELfci4eGIoSsGMHymOY0Ywuy1Zr/kW
	 KaEHen0BD2W63ar4fTOUk0ySkdKCA5JOZQCg0RsKpy++p18fGYI3gN6GCBC+SYntueQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=jcofFuiP;
	arc=none smtp.remote-ip=160.236.53.92
Received: from mail-m1602365392.xmail.ntesmail.com (mail-m1602365392.xmail.ntesmail.com [160.236.53.92])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB858606A327
	for <iommu@lists.linux.dev>; Tue,  1 Dec 2026 03:11:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB858606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=jcofFuiP
Received: from [172.16.12.90] (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 569ad8610;
	Tue, 1 Dec 2026 11:11:42 +0800 (GMT+08:00)
Message-ID: <2148a630-6aec-40ee-9c82-3541c65e87bc@rock-chips.com>
Date: Tue, 1 Dec 2026 11:11:27 +0800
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
To: Francesco Saverio Pavone <pavone.lawyer@gmail.com>,
 Jiaxing Hu <gahing@gahingwoo.com>
Cc: Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>,
 Robin Murphy <robin.murphy@arm.com>, Heiko Stuebner <heiko@sntech.de>,
 Sandy Huang <hjc@rock-chips.com>, Andy Yan <andyshrk@163.com>,
 Damon Ding <damon.ding@rock-chips.com>,
 Jagan Teki <jagan@amarulasolutions.com>, Lucas Tanure <tanure@linux.com>,
 Sebastian Reichel <sebastian.reichel@collabora.com>,
 Cristian Ciocaltea <cristian.ciocaltea@collabora.com>,
 iommu@lists.linux.dev, dri-devel@lists.freedesktop.org,
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org
References: <16FDB47B-9986-417E-B081-89A381BE9411@gmail.com>
 <20261129100436.290926-1-gahing@gahingwoo.com>
 <47C82988-469A-4998-97EE-1D7E770C4EFB@gmail.com>
 <1c5a8286-d61f-4c7c-b2ff-33aac9018abe@rock-chips.com>
 <20261130020431.487169-1-gahing@gahingwoo.com>
 <9FA73405-B940-488F-8070-8243C3FC012A@gmail.com>
Content-Language: en-US
From: Chaoyi Chen <chaoyi.chen@rock-chips.com>
In-Reply-To: <9FA73405-B940-488F-8070-8243C3FC012A@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-HM-Tid: 0aa22f9633ae03a7kunmf9812cd5147b414
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCHhlDVkgdHRgaHU9IGElPTVYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pKQk1VSktLVUpCWQY+
DKIM-Signature: a=rsa-sha256;
	b=jcofFuiPDcv2yLvJ29jWtBwCR1PDbUO25MgKiU7cx0cpARCiI1OzM5K6Kf/UB2wWzSSmngOT/L7y3aYcmmv3WrcgGjvK15d3JncMjNgRYcuhb2NNIWBgw2KFNpeJbHqxDMp6m45wcRkxqtL39+wq+CIM5IcD4oZNkKAiNxWIvs4=; s=default; c=relaxed/relaxed; d=rock-chips.com; v=1;
	bh=GcXr+P6LcF8GiCLSeoBiMmrUrbciqzxNICyL1SulK5U=;
	h=date:mime-version:subject:message-id:from;

Hi Francesco,

On 11/30/2026 7:13 PM, Francesco Saverio Pavone wrote:
> Hi Chaoyi, Jiaxing,
> 
> Chaoyi wrote:
>> Why not just use iommu_map() to establish a 1:1 mapping?
> 
> I tried that on the ROCK 5B+ with v7.4-rc4. It gets rid of the errors
> here, but it takes two mappings.
> 
> The stall timeouts at 0.23 s come before the DRM driver has a domain.
> The VOP is in the default DMA domain by then. So there are two changes:
> 
> 1. rockchip-iommu: .get_resv_regions = iommu_dma_get_resv_regions, so
>    the core maps into the default domain a reserved-memory region that
>    the VOP points at with memory-region and that names the VOP in
>    iommu-addresses;
> 2. rockchip_drm_init_iommu(): map the same direct regions 1:1 in the
>    DRM domain and reserve them in the drm_mm, before the first attach.
> 

The rockchip drm use its private domain, and when you enable the vop,
rockchip_drm_dma_attach_device() will make vop iommu switch to its 
private domain and then enable the iommu.

The client off/on here essentially advances/delays the timing of DRM's
first commit, so in my view it is of little significance.

I think you could send three patches:

1. Add .get_resv_regions to rockchip-iommu
2. Add memory-region to the VOP binding
3. Reserve the memory-region in rockchip_drm_init_iommu()

> To test them I added a node for the EDK2 buffer to the board DTS by
> hand (0xe6810000, 2560x1440x4). Boots with rk_iommu errors:
> 
>                              fbdev client off   fbdev client on
>  plain v7.4-rc4              10 of 10           -
>  1+2, node removed           7 of 8             -
>  1 only, node                0 of 2             2 of 2
>  1+2, node                   0 of 6             0 of 2
> 
> "Client off" is drm_client_lib.active=, where the first modeset is the
> compositor's. With the client on and only patch 1, the timeouts at
> 0.23 s are gone, but the VOP faults on the firmware buffer at the fbdev
> modeset, 0.39 to 0.40 s:
> 
>  rk_iommu fdd97e00.iommu: Page fault at 0x00000000e6810400 of type read
> 
> and again at 14 to 15 s, together with the two timeouts. So the second
> mapping is needed, and the window is still being read long after the
> first modeset. I have not looked at why patch 1 alone is enough with
> the client off, and I do not know why one of the eight boots without
> the node was clean. With the node and both patches the picture stayed
> on the TV through the boot, with no black screen.
> 
> Jiaxing wrote:
>> On EFI boots the address would have to come from screen_info
> 
> As far as I can tell there is none to read on this board. It boots
> EDK2, then GRUB with a DTB loaded by GRUB, and no efifb or simpledrm
> comes up, with the TV on or off. I have not found out why. So here the
> node would have to be written by the firmware, and I only know the
> address for this one mode.
> 
>> the 1:1 mapping has to outlive the initial modeset
> 
> I keep it until the domain is freed.
> 
> Still open: the VOP bindings do not allow memory-region; with
> IOMMU_DMA=n (32-bit ARM) both changes do nothing; and only the first
> VOP is asked for its regions, which is wrong for RK3399. If this is the
> direction you want, I can fix those and send the two as an RFC with a
> binding patch. I have not tested with the clk sync_state series.
> 
> The two patches were written with Claude (Anthropic). I ran the boots
> above on my board and checked the logs quoted here.
> 
> Francesco

-- 
Best, 
Chaoyi
