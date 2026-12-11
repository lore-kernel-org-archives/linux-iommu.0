Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796947621;
	b=CRELKhv1W1BHvIsbTSCe+uAF7tVgo8xlok7Qa5JsDcNCMU7n2mIjAyef9opZfjG28vSX
	 bsmmAMHc7cadMQcREJkMhmM5AKzY9DvFJUAMxMCmpfZOcbpP6+Q+zL15OjnpixcCMUufc
	 4/Io6aMm8uzuzAKQwzOTU2FzX/XOFizMyt5H6ins3Lfl/oYnIqXtpjedslq9fbHMfYYEX
	 n81dpax34utBoMsD3W2aFq9L28TzGu9MkpOncT9qRGaZE/a2cubj0WK4QM1yx1zk9rygn
	 uBk93Ku0HyPwtPckKNwElbABJtBWNhI5Goa5bjtbr1Blcs+O8W3BRKLnRuWj6H2KYGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796947621;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=oqSX7R1dYr70A/fGpKfDerckd6I79JlD58dpLhyV+A8=;
	b=Kqfgy7x7t2078zN9q7Fmw/kLjpsRqckYuESmJ2+dgay8/KYEW4DDZzkcyjH0mNmWBou7
	 cHiUxct32Nv0u50N1K7kQiJqjo4HJQxFh6B8ERrmC9Riu39f9FFq1qxygutKQRN/ysm3E
	 RkW/u44gUWlFDYrPTIxiiQG4RKuHgke/eQBy0KQPbnnFZ4in3xxFGvoxje6ShOlpDn8we
	 cN1Bcwua/Xo6bJN8QdD3d78MuLVmTolS/OEkK1H7tlwbRVqW+geu3sqBqaK+t1MNHNcr1
	 9kGjr3qxXHmUkOtuTdXRk1IZZsp73qwxquyLjF0Be2VA4it7e/ozkdpCDQLJVpID+cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H2892K1V;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3837B606A31A
	for <iommu@lists.linux.dev>; Fri, 11 Dec 2026 00:07:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H2892K1V
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 520A41F0092B;
	Fri, 11 Dec 2026 00:07:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796947620;
	bh=oqSX7R1dYr70A/fGpKfDerckd6I79JlD58dpLhyV+A8=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=H2892K1VnQeteRPbsakDJBuoFXE8p/fxlvKpw8kPEwBhqVRdR5xmuJ0gX+n2IizeR
	 Vix6r7g99EBn9OE6tZaSI/yLMk10hP1T50HAvbfJljvHSf6ydTil0d4X5GYps+Vsu/
	 LKDeUqHaFtebqrUVZZw07QGJ+ORu02BHYy/Epkdmv9Lo/gOET9RvRwYlbhvJT9SdJW
	 CkhRXtTW0wMMSaFsy37EYF2go797A5EpnMVDvHQTDIOOkSlRbWpmtjvXbpM3XugSN7
	 GD0CYrf9Yahifcxomy+8sbq2s8jg/zSfhWpI38/0Tnz8kaoT5vR9lNMEB7vYYkSG3F
	 F4QqgIK/ewuNg==
Message-ID: <d0c4bece-7d06-4b53-ae69-8184a6361dde@kernel.org>
Date: Thu, 10 Dec 2026 18:06:57 -0600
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
Subject: Re: [PATCH] iommu/amd: Don't force identity mode for GPU VFs
To: Chris Mason <mason@kernel.org>, Joerg Roedel <joro@8bytes.org>,
 Vasant Hegde <vasant.hegde@amd.com>,
 Suravee Suthikulpanit <suravee.suthikulpanit@amd.com>
Cc: iommu@lists.linux.dev, Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>
References: <20261204-superm1-iommu-apu-rom-v1-1-f6c40e4b16a7@amd.com>
 <20261210211946.31983-1-mason@kernel.org>
Content-Language: en-US
From: Mario Limonciello <superm1@kernel.org>
In-Reply-To: <20261210211946.31983-1-mason@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit



On 12/10/26 17:12, Chris Mason wrote:
> The virtual functions of an older discrete AMD GPU are forced into
> identity mode.
> 
> quirks_force_identity_mapping() is only meant for the GPU in an APU.
> Since "iommu/amd: Don't force identity mode for dGPUs with a ROM BAR",
> it skips older cards, but their VFs have no ROM BAR. So a VF is mistaken
> for the APU's GPU, and can also turn PerfOpt back on while that GPU is
> assigned to a guest.
> 
> The fix used here is to skip the quirk for virtual functions. This
> assumes that the GPU in an APU with PerfOpt has no VFs, because
> assigning a VF to a guest no longer turns PerfOpt off.
> 
> Fixes: bf5bdfd1f8d4 ("iommu/amd: Force identity mode for selected GPUs only")
> Signed-off-by: Chris Mason <mason@kernel.org>
> ---
> This is an AI generated fix, on top of Mario's patch.  The bots tested it
> in QEMU with an emulated VF, but not on real hardware.
> 
>   drivers/iommu/amd/iommu.c | 4 ++--
>   1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/iommu/amd/iommu.c b/drivers/iommu/amd/iommu.c
> index d3d281170a50a..f5f5ea0feb6c9 100644
> --- a/drivers/iommu/amd/iommu.c
> +++ b/drivers/iommu/amd/iommu.c
> @@ -3246,8 +3246,8 @@ static bool quirks_force_identity_mapping(struct pci_dev *pdev)
>   	if (bridge && bridge->vendor == PCI_VENDOR_ID_ATI)
>   		return false;
>   
> -	/* Older dGPUs lack the integrated switch, but have a ROM */
> -	if (gpu_has_rom_bar(pdev))
> +	/* Older dGPUs lack the integrated switch, but have a ROM (VFs don't) */
> +	if (pdev->is_virtfn || gpu_has_rom_bar(pdev))
>   		return false;
>   
>   	/* It is the GPU in an APU, force identity domain */

Thanks!

Reviewed-by: Mario Limonciello (AMD) <superm1@kernel.org>
