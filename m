Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798473402;
	b=UlKB4diA4TDBWXCHeU1aARn7c3bGCqGH//wogIrJIG2SdQqMgd4QfzKu0TQRlwjCrxJe
	 nK3RMYuDMpCdvwHnW5+NsBxoptHwrVd9J+obSlD3marexY5S0whVFq+hWDWRc/Adf18e9
	 LRy7eCtNWIQ9WlkSMiMBRBN6gFq0NyEyCJYG0Fli0wxf4VRhFT/9izQE0rCAK6hR4Gg2I
	 WwtGXJopiqkD5rEUFdyIL65ubjKW09yJziS3HcHcAEICbysRIIZGrutImVB/d0hCsMBg7
	 +uXeVpmADYoodf9ho/3J3EvSzTWj5b+KGpqkFlbd5IVwDLJt8nVihwhaLrS4gcEX1pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798473402;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=v/vOusO4kMuj00VSGYk51x+uzy/KMCsU0CJ42iFdWRs=;
	b=afRA0FFxrlOSB6spusVMj+2xcJ6kxsZuoa4uCQn7USpMd5fdFpkQMddjQS+2Mn3g1Ba9
	 wFROZNUrQn9ZFEDIUqAVfNcwtXQ4wx8O2ZlYSsJPRB+oMB5VD5G0NzhMAZclbwUeG+2GS
	 oMcvlHVQP+7XTAeffQJQxlR8fJREd766BSOT0p2dlmKoYHDVtRmIWyHAryo5TAdl4x/wb
	 tnezqZEA++XSueAKOBnOz+50A4OluIfH4/NE6bvKiKjy8ji/CBOen0pdgaq4PlHulmHvm
	 Q3/5RUFtkWCCP6qybWhYFrxnIREbhCcetKgDKx8nj47MDH3yJtgyc6AAHDDeJxG/bfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hriwVRsd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17726606A31F
	for <iommu@lists.linux.dev>; Mon, 28 Dec 2026 15:56:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hriwVRsd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 576ED1F000DB;
	Mon, 28 Dec 2026 15:56:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798473401;
	bh=v/vOusO4kMuj00VSGYk51x+uzy/KMCsU0CJ42iFdWRs=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=hriwVRsd06KKRmEag4tFJZCyybaS+kqBU4K+mLDs/pUgVu1wtMmQPwBjuthaCKQd0
	 BBVpkBCIAygB1cO+WWWpOLfZZ+I62EjA7hUT1FUtaOfoqCh2f8cFjjPUxBM2XH6fy0
	 OT0oFhz0t6vuUxxNtDFWB75AaaWEnZOZW2e/qdNG1kjTsd93qRSytgOCXOXUme6lFt
	 X7+C/Jai7o6tdGwSGmP9U6CfiPtVxzIGoHw2yrnqLrxBCzJJ8VIRoUGQsANAQtlxc1
	 JirKOt+TLVBWi4/x9LbZ2hO04fYTf0CI+g6BfVySBTdUyzO0Ij2fzNTidIF2LXb16r
	 wW0FJ7BfwQ3JA==
Message-ID: <cdf76b77-6e73-4583-9e6d-a8c6babe7e9e@kernel.org>
Date: Mon, 28 Dec 2026 09:56:39 -0600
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
Subject: Re: [PATCH] iommu/amd: Mark v2 page tables incoherent on Renoir
To: Peter Jung <ptr1337@cachyos.org>, iommu@lists.linux.dev,
 Joerg Roedel <joro@8bytes.org>
Cc: Vasant Hegde <vasant.hegde@amd.com>,
 Suravee Suthikulpanit <suravee.suthikulpanit@amd.com>,
 Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>
References: <20261224201435.426939-1-ptr1337@cachyos.org>
Content-Language: en-US
From: Mario Limonciello <superm1@kernel.org>
In-Reply-To: <20261224201435.426939-1-ptr1337@cachyos.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/24/26 2:14 PM, Peter Jung wrote:
> Since commit bf5bdfd1f8d4 ("iommu/amd: Force identity mode for selected
> GPUs only"), discrete Radeon GPUs behind an ATI PCIe switch can use
> v2 page tables for DMA instead of an identity domain.
> 
> On two Ryzen 5 4500 systems (Renoir, family 17h, model 60h) running
> CachyOS 7.4, amdgpu fails to initialize a Radeon RX 6600 or RX 6600 XT.
> AMD-Vi reports IO_PAGE_FAULT events with GN set and PASID 0 before
> PSP firmware loading or VCN initialization fails, leaving the display
> blank.
> 
> Commit 10bcc637f7a6 ("iommu/amd: Mark v2 page tables incoherent on
> Cezanne") fixed similar failures on Cezanne by flushing page table
> updates from the CPU cache before the IOMMU walks the tables.
> 
> Extend that workaround to Renoir. With this change, the RX 6600
> reporter confirmed that both displays work and the GPU faults are
> gone without using iommu=pt.
> 
> OpenAI Codex helped analyze the fault logs, draft the changelog and
> verify the patch with a Clang build of iommu.o.

IMO No need to mention that OpenAI did this in the commit text.

But don't resend just for this.
Vasant can trim as he sees fit though when committing.

> 
> Fixes: bf5bdfd1f8d4 ("iommu/amd: Force identity mode for selected GPUs only")
> Link: https://github.com/CachyOS/linux-cachyos/issues/1262
> Link: https://github.com/CachyOS/linux-cachyos/issues/1262#issuecomment-8040104191
> Cc: stable@vger.kernel.org
> Signed-off-by: Peter Jung <ptr1337@cachyos.org>

Reviewed-by: Mario Limonciello (AMD) <superm1@kernel.org>

> ---
>   drivers/iommu/amd/iommu.c | 7 ++++---
>   1 file changed, 4 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/iommu/amd/iommu.c b/drivers/iommu/amd/iommu.c
> index 82217d28f12b..8a96bc08ae00 100644
> --- a/drivers/iommu/amd/iommu.c
> +++ b/drivers/iommu/amd/iommu.c
> @@ -2831,12 +2831,13 @@ static const struct iommu_domain_ops amdv2_ops = {
>   };
>   
>   /*
> - * Force a clflush on Cezanne (family 19h, model 50h) when the v2
> - * page-table is enabled.
> + * Force a clflush on Renoir (family 17h, model 60h) and Cezanne (family
> + * 19h, model 50h) when the v2 page-table is enabled.
>    */
>   static bool amd_iommu_force_incoherent(void)
>   {
> -	return boot_cpu_data.x86 == 0x19 && boot_cpu_data.x86_model == 0x50;
> +	return (boot_cpu_data.x86 == 0x17 && boot_cpu_data.x86_model == 0x60) ||
> +	       (boot_cpu_data.x86 == 0x19 && boot_cpu_data.x86_model == 0x50);
>   }
>   
>   static struct iommu_domain *amd_iommu_domain_alloc_paging_v2(struct device *dev,
> 
> base-commit: a79543c10b2022bbe6bc557a4c2f945f3b959e9e

