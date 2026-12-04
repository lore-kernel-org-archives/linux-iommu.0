Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.209.128.60
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796365938;
	b=3RCiUdsWz5VN/RSVu6Rsi+V1qF4qw+EWT1wYaKyThSzfqCV2dTR6AEqWxQQjQ604gO0e
	 mOz69ajFrP4Yjsf6yPqWcR/BaWCC+uw20RmiCucBM1Ft+ULIfMBgOaGZ+eeKARU+ClJen
	 2uV885UoHUBkZ67q9yi6AQMLeeDVD/mJU4mzSAWX3815CULf9Tb7WAmSSdfjQuZDcCRWg
	 4uDsToMugncbsbRFWTPlG+XJk1EraPG3uBbs4Mfd/2KGYbDQ19LM/vyJ3PqXaksdhIlxq
	 sM/RAsMrZfUdpmybSh9baTDtwWCTK2d22YGmHcgqD61nbNcXI6uB+WObub2kSYMLNiQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796365938;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=6Bs9CxZVghvSD4aB86l/wdOXLg3WZNnV9usz4W106+Q=;
	b=e8k47lfrlt2+jJrQBCBcFO6wztDBFak8r90A+20cXimbUdxl/gCzjyphMrZEtcfGT3mX
	 TIKnD6pwu1Be8oocZjPHQEs2q5feNePQkITAl0cJaqFFJr+jHrRfpOzkGIYzwZclLCWWu
	 PgghLpkaF8UwL7yKM81NrPJ86dfQhljvyN/OUUe3rAJDRRpcaxZ4Qu8+eo7tLHruLoJ1Z
	 cp/28jd79V6Mzul/CSAFSvPhPl4X3E6x4EVMqaBds3XwS4m9K5Www5CtKbNiyycGnzIu7
	 l7MewXohkt+UfwyU7I3COtsLmBf3EVlR7scWGry2F7K55dNIgY9neFRAX6g/vOTG4Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=LLSaBrX+;
	arc=none smtp.remote-ip=103.209.128.60
Received: from mail-m12860.netease.com (mail-m12860.netease.com [103.209.128.60])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18606606A322
	for <iommu@lists.linux.dev>; Fri,  4 Dec 2026 06:32:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18606606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=LLSaBrX+
Received: from [172.16.12.90] (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 5715b1bd8;
	Fri, 4 Dec 2026 14:32:04 +0800 (GMT+08:00)
Message-ID: <e725f663-43ab-4011-8635-f59eb016d148@rock-chips.com>
Date: Fri, 4 Dec 2026 14:32:03 +0800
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
Subject: Re: [RFC PATCH 1/3] iommu/rockchip: Report the reserved regions from
 the devicetree
To: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
Cc: Joerg Roedel <joro@8bytes.org>, Will Deacon <will@kernel.org>,
 Robin Murphy <robin.murphy@arm.com>, Sandy Huang <hjc@rock-chips.com>,
 Heiko Stuebner <heiko@sntech.de>, Andy Yan <andyshrk@163.com>,
 Damon Ding <damon.ding@rock-chips.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Jiaxing Hu <gahing@gahingwoo.com>,
 iommu@lists.linux.dev, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-rockchip@lists.infradead.org,
 linux-arm-kernel@lists.infradead.org
References: <cover.1796334467.git.pavone.lawyer@gmail.com>
 <172d332977751cca112c89e91aaff8f3ab71c1a0.1796334467.git.pavone.lawyer@gmail.com>
Content-Language: en-US
From: Chaoyi Chen <chaoyi.chen@rock-chips.com>
In-Reply-To: <172d332977751cca112c89e91aaff8f3ab71c1a0.1796334467.git.pavone.lawyer@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-HM-Tid: 0aa23fc0b66003a7kunma6e2a3bbfdf9f
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDGU1IVh4aTkgaGEoeTkJMGVYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pKQk1VSktLVUpCWQY+
DKIM-Signature: a=rsa-sha256;
	b=LLSaBrX+RB2ftKVquQ7a0MFpGJFKOEE376iEx2TgpvcK6m0LtqlTKwOkgJQCvKP06CsW3KMGhh4qc14pGvUoqxOUwiM1RI2Fv2QR9Lv8FQmLYvlEsXUJggA3FLTU+WSmIm+h++BUYehr2SWDvN6xLMlCvXHrubb20Ehz02+Q2ps=; s=default; c=relaxed/relaxed; d=rock-chips.com; v=1;
	bh=6Bs9CxZVghvSD4aB86l/wdOXLg3WZNnV9usz4W106+Q=;
	h=date:mime-version:subject:message-id:from;

Hi,

On 12/4/2026 2:24 PM, Francesco Saverio Pavone wrote:
> The driver has no .get_resv_regions callback, so a reserved-memory node
> that lists a device in "iommu-addresses" is ignored: the region is
> neither kept out of the IOVA allocator nor mapped 1:1 in the default
> domain.
> 
> This matters for the VOP when the bootloader leaves a window scanning
> out of its own framebuffer. On RK3588 the default DMA domain is
> installed on the VOP MMU as soon as the MMU is resumed, with an empty
> page table, and the running scanout faults. On a ROCK 5B+ started from
> EDK2 this shows as
> 
>   rk_iommu fdd97e00.iommu: Enable stall request timed out, status: 0x00001d
>   rk_iommu fdd97e00.iommu: Enable stall request timed out, status: 0x00030b
> 
> Use of_iommu_get_resv_regions() as the callback, so that the core maps
> such a region before the MMU is enabled: the probe does not touch the
> hardware, and the page table is first loaded from the runtime resume.
> 
> The driver is devicetree only, and calling the OF helper directly,
> instead of going through iommu_dma_get_resv_regions(), lets a consumer
> read the regions on 32-bit ARM too, where IOMMU_DMA is not available.
> The default domain is not a DMA domain there, so the core maps nothing
> and this patch alone changes nothing on 32-bit ARM.
> 
> The IOVA space of the driver is 32 bits wide, so a region above 4 GiB
> cannot be mapped 1:1. Nothing checks for that here.

Please consider condensing your commit message. 

It only adds the get_resv_regions functionality. There is no need
to describe it at such length.

> Signed-off-by: Francesco Saverio Pavone <pavone.lawyer@gmail.com>
> ---
>  drivers/iommu/rockchip-iommu.c | 2 ++
>  1 file changed, 2 insertions(+)
> 
> diff --git a/drivers/iommu/rockchip-iommu.c b/drivers/iommu/rockchip-iommu.c
> index 1fa3110b142ad..757532a86975c 100644
> --- a/drivers/iommu/rockchip-iommu.c
> +++ b/drivers/iommu/rockchip-iommu.c
> @@ -20,6 +20,7 @@
>  #include <linux/mm.h>
>  #include <linux/init.h>
>  #include <linux/of.h>
> +#include <linux/of_iommu.h>
>  #include <linux/of_platform.h>
>  #include <linux/platform_device.h>
>  #include <linux/pm_runtime.h>
> @@ -1204,6 +1205,7 @@ static const struct iommu_ops rk_iommu_ops = {
>  	.probe_device = rk_iommu_probe_device,
>  	.release_device = rk_iommu_release_device,
>  	.device_group = generic_single_device_group,
> +	.get_resv_regions = of_iommu_get_resv_regions,
>  	.of_xlate = rk_iommu_of_xlate,
>  	.default_domain_ops = &(const struct iommu_domain_ops) {
>  		.attach_dev	= rk_iommu_attach_device,

-- 
Best, 
Chaoyi
