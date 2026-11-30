Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796038848;
	b=aELUuufVAb5at64JkL1aLH9kadspXkvExNt/yJsLDA3UCukNXsEMneKfk/mLyE5eu7gp
	 6cZCUWZl8RuT5IMC+YXlAHsuVut9KPSJ4jJ3RhRTnc7x8RnWukCCUsL8/j+weVHU1nuTr
	 5UdVC6beZZ/CWLDxP34LrbI1a76SfvcXHQnfFw9w+xzca1qrgfIYiNtu6t5ag9A36l6i9
	 gcQMpsv+0n/OLZ8hNiMCBnUEy4Aw2cFH6ElV8c4b+7JXsds8eEdqjP89Y38DEyiVWXgO7
	 AN86h7097ThwmshS+5AExzGAXXV7oFyQyZCCJ6/fenvOAjogDXm0b8+WSNHSx6aVojA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796038848;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=PlGCOLCNnNOvOtprs1Me95b7RU2QDBBeQHtGiELoj1o=;
	b=x3Zw7YBk+eIxsjgvODGUVGINOrSUx9iZ0Oe8sR4zMQaEXoV8Bam2FsccCAz5DocyfxY4
	 Lz3TTdeeDSZR8ct3NB7rhvD1EzX350JYziRACkBqFYao7NMocbN4CLkbxhWzgifkn8Svf
	 9qG3rcDXbfs5mPf1VAqmw+oN2kTmBwRynJycSjCKL/C2VKLYiFalL5VrbyTFL8Osu+xQc
	 BytA8bWgu4rasbGrpE+jrpAY800SsGVp2Nvnt/E4ILmsHbGaPMGeheyQh+OAifb6dIt7+
	 xJMwLovNgv0ROOxHx+bm6G5p/bkKdqq+CUwDptXSAr9rpjJUb0ARYEEGqjqDAz9c+zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=nqf9Aek2;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id ADAB3606A332
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 11:40:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADAB3606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=nqf9Aek2
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id A33C51570;
	Mon, 30 Nov 2026 03:40:42 -0800 (PST)
Received: from [10.57.72.109] (unknown [10.57.72.109])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 6A5C33F86F;
	Mon, 30 Nov 2026 03:40:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796038845; bh=TZB9MDTA7zE8c3DlnYHj0T60oG/29siGTFWRfcD8vUY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=nqf9Aek2iD/jJkYrIoKkF2pK9DUoyGckqZpQE38vSfBajpc7afBz5sQrOe6C25c6P
	 WtusWz/hRpdRTZS6x7bbGrJ8mk5cZLQ6/4fUko+aBAVGFleFlWeMoP1ZKUxnrKpBN/
	 K1LO66XykG9OD8bvDj+uHw8YF/LWQK8oYL0Vj4sU=
Message-ID: <d16afa17-f0ce-413c-87c0-bbc88e79def4@arm.com>
Date: Mon, 30 Nov 2026 11:40:38 +0000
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
 Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>,
 Heiko Stuebner <heiko@sntech.de>, Sandy Huang <hjc@rock-chips.com>,
 Andy Yan <andyshrk@163.com>
Cc: Chaoyi Chen <chaoyi.chen@rock-chips.com>,
 Damon Ding <damon.ding@rock-chips.com>,
 Jagan Teki <jagan@amarulasolutions.com>, Lucas Tanure <tanure@linux.com>,
 Jiaxing Hu <gahing@gahingwoo.com>,
 Sebastian Reichel <sebastian.reichel@collabora.com>,
 Cristian Ciocaltea <cristian.ciocaltea@collabora.com>,
 iommu@lists.linux.dev, dri-devel@lists.freedesktop.org,
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org
References: <16FDB47B-9986-417E-B081-89A381BE9411@gmail.com>
From: Robin Murphy <robin.murphy@arm.com>
Content-Language: en-GB
In-Reply-To: <16FDB47B-9986-417E-B081-89A381BE9411@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 2026-11-29 9:38 am, Francesco Saverio Pavone wrote:
> Hi,
> 
> On a ROCK 5B+ (RK3588) booted from EDK2 with the display on, plain
> v7.4-rc4 logs this around the VOP bind:
> 
>   platform fdd90000.vop: Adding to iommu group 7
>   ...
>   rk_iommu fdd97e00.iommu: Enable stall request timed out, status: 0x00001d
>   rk_iommu fdd97e00.iommu: Enable stall request timed out, status: 0x00030b
>   rockchip-drm display-subsystem: bound fdd90000.vop (ops vop2_component_ops)
>   rk_iommu fdd97e00.iommu: Page fault at 0x00000000e6810000 of type read
> 
> Bank 0 stalls. Bank 1 is paging with a page fault active, bus id 0xc,
> and never stalls. The stall lines and a page fault come once more
> about 13 s into the boot.
> 
> This looks like what Jagan Teki reported for RK3328 in 2023 [1], where
> Robin pointed out that resetting the IOMMU while bootloader framebuffer
> traffic is still going through is a problem of its own. Lucas Tanure's
> PX30 patch from 14 Nov [2] deals with the same kind of master at reboot.
> 
> What I traced here: the firmware leaves one window enabled (Esmart2 on
> VP2) and it keeps reading its framebuffer. Paging is first enabled from
> the IOMMU's runtime resume, the read faults because that address is not
> mapped, and the stall times out. b10d5920cafa acks the stale fault, but
> the window is still running and faults again at once. A 7.2-rc5 tree
> without that commit logs the same two lines. Jiaxing Hu's patch from
> 23 Nov [3] does not change them either: both banks report paging
> enabled, so its check does not trigger.
> 
> As an experiment, on a tree with Collabora's rockchip-devel on top, I
> disabled that window, put VP2 in standby and waited for it before
> letting the IOMMU enable paging. That took 22 and 31 ms in two boots
> and the two lines were gone in both. The hack does it from
> rockchip-iommu.c by writing VOP registers, so it is not a patch. I can
> post it for reference.
> 
> Where should this be handled? The driver has no get_resv_regions, so
> iommu-addresses on a firmware framebuffer node would not help today.
> The reset that Collabora's tree does in vop2_bind() comes after the
> first paging enable: with it the page fault line is gone, the two stall
> lines stay. Or is the firmware expected to turn the display
> off?

Yes, strictly the boot protocol per Documentation/arch/arm64/booting.rst 
includes "Quiesce all DMA capable devices [...]". However if you do want 
to properly support live splash screen handover then someone needs to 
hook up all the relevant reserved region handling in the IOMMU driver. 
The difference since 2023 is that we do now have common DT bindings and 
core infrastructure to allow for doing that in a standard and fairly 
straightforward way.

Thanks,
Robin.

> One board, one firmware (EDK2 v1.1.1 for the ROCK 5B+). The plain
> v7.4-rc4 log is from a single boot; the Collabora-based tree shows the
> two stall lines on every boot.
> 
> LLM agents (OpenAI Codex and Hermes) wrote the instrumentation and ran
> the boots on my board, and Claude helped write this mail. I went
> through the traces quoted here.
> 
> Francesco
> 
> [1] https://lore.kernel.org/all/20230330131746.1475514-2-jagan@amarulasolutions.com/
> [2] https://lore.kernel.org/all/20261114133738.52817-1-tanure@linux.com/
> [3] https://lore.kernel.org/all/20261123235154.315460-1-gahing@gahingwoo.com/

