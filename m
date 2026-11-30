Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.209.128.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796003353;
	b=hN5k60qSO3kwC/5d3gnIQwCSc4cFfmEv4S2MWowxl3wcsroE+Ql1a1ArzYPsGiYQPszY
	 MGUsBumEM9xLq5iaaOI53kCFKVO7hNkFmFiWLTXBOpL+T/FtY3aTtLB2d5Eg1oqahESxv
	 V/7nqo5IEdziUtsEI5m0v0EwLa0YRWkHuTuBiIs7y3e6kWeYXE/Xm5oJzZhUiwWtObvLs
	 eF0JkLsKSQAvVzIglAkqyupznEFJ4hezNF/xQ5gIJwFaW2GdYLUxLCF5mEQ/ebIxrVqff
	 cuoUxEF+BDjshzW+OW7+7hKfQYQGH3oQC1NM5P8X11s9csbyQfe9EdEwpp2Q66rTXkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796003353;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=Y5YeLQW6sQ1eut82i7RoVyOopuSEgRMJLsV/DiX99Uk=;
	b=LasjhT+CJTWWxKWqVPSu1qtyA8sBT55coX60tryuQp8iJ0qJVSDFDnsAEC2mLNshz0Oi
	 sr6y+GT7rd6xG51ELCxc//P+rs96fBSdtjQD56gxFqH4a9z1w18nG+PC+knzYymdMo93q
	 cWk6R87rO5H+UrQbtPVZkpAD32CI77OQr4qEFFM1jHHbXRULqayL2PjaU5MOyaEHF/AjM
	 DyBWZpS5nkpF8dj6imh8WjAL2vrLjExqzY2ZtQlvfH6BAn4RxIQkFRsgVL0/jxlBxv4Tx
	 BEmShKN+MAbFRrEakc3QeMrN6JVZOoyIHUCgQFoHGWXRr1raCs5ouXF/DClnEkTSqPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=WU68Buyg;
	arc=none smtp.remote-ip=103.209.128.144
Received: from mail-m128144.netease.com (mail-m128144.netease.com [103.209.128.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4D9F606A325
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 01:49:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4D9F606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=WU68Buyg
Received: from [172.16.12.90] (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 566c69bf2;
	Mon, 30 Nov 2026 09:49:00 +0800 (GMT+08:00)
Message-ID: <1c5a8286-d61f-4c7c-b2ff-33aac9018abe@rock-chips.com>
Date: Mon, 30 Nov 2026 09:48:47 +0800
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
Content-Language: en-US
From: Chaoyi Chen <chaoyi.chen@rock-chips.com>
In-Reply-To: <47C82988-469A-4998-97EE-1D7E770C4EFB@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-HM-Tid: 0aa22a241fd303a7kunm7261fa97131dd6d
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZTENJVkIfTh1MGhpIH0gYTVYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pKQk1VSktLVUpCWQY+
DKIM-Signature: a=rsa-sha256;
	b=WU68BuygVuuKZf6FkxZrmw57Wr59VfBv+U1ikhHkgX+O0kFrGoNxuQDsZ0bxihryngY28HLkZn51eDReLA71SzXgvNR+eI/NKdUkDxHH0bK832AfUxjds0h1F4d2C6TmP9LI2mjNwXNImnWUoYBp0nugd+8vx0P+c6FJMyFnihg=; s=default; c=relaxed/relaxed; d=rock-chips.com; v=1;
	bh=Y5YeLQW6sQ1eut82i7RoVyOopuSEgRMJLsV/DiX99Uk=;
	h=date:mime-version:subject:message-id:from;

Hi,

On 11/30/2026 12:40 AM, Francesco Saverio Pavone wrote:
> Hi Jiaxing,
> 
> Thanks, that fills in a lot.
> 
>> A CM5-IO running Fedora (where rockchipdrm is built as a module) showed
>> none of these faults across 16 boots in September (7.3.0-rc3-next). I
>> suspect clk_disable_unused gates the VOP clocks before the module gets
>> a chance to load, though I haven't verified that yet.
> 
> With rockchipdrm built in, the VOP here binds at 0.23 s, with the two
> stall timeouts, long before the late initcalls that switch off unused
> clocks and power domains (around 2.8 s). So I built plain v7.4-rc4 with
> DRM_ROCKCHIP=m and booted it three times on the ROCK 5B+, changing only
> the command line:
> 
>  (nothing added)     no rk_iommu errors
>  clk_ignore_unused   no rk_iommu errors
>  pd_ignore_unused    two stall timeouts and a page fault at 13 s

For clk_ignore_unused and pd_ignore_unused, see this series:

https://lore.kernel.org/linux-clk/20260626-clk-sync-state-v1-0-4156d8196dc8@redhat.com/

> 
> In all three the module binds the VOP about 0.5 s after the late
> initcalls, and the bind itself is clean. So with a module it looks like
> the power domain being switched off, not the clocks, is what stops the
> firmware window. One boot each, and all three had
> drm_client_lib.active= set; a built-in kernel with that option still
> shows the timeouts at bind.
> 
> I have not seen POST_BUF_EMPTY or a bus error here, only the timeouts,
> plus the page fault line on plain mainline. On mainline the same pair
> comes back once about 13 s into the boot, which may be your "on every
> DRM enable".
> 
> Quiescing at ExitBootServices sounds like the practical fix for now,
> and it is probably worth raising with the firmware project for this
> board too. The identity mapping would be nicer, since it keeps the
> picture, but that is the get_resv_regions work in rockchip-iommu, and I
> would rather hear from Robin or Joerg whether they want it done that
> way.

This looks more like some kind of hack.
Why not just use iommu_map() to establish a 1:1 mapping?


-- 
Best, 
Chaoyi

