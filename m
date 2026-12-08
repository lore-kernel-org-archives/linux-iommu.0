Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796732782;
	b=m/fA3Ly6o+9vt4fpSu8gCirlumEsI5C/+hHVGbVFKmTf9UmyUZjJqVDkqz9lnFt1UFx8
	 BiliFIG8466PjwlVcQff/m3gAdpdKW8lu2VmMqFW3vx12FzxkExUvC74Me7SCkL+749Eu
	 +h/MNiVDT/TjTO8s3ByXPmkFyItVVVeDrXtIFOLwJKKEKN3B4+g7UqyjjA52MSA4RcsqA
	 yLDVnNBspXXQ+Gv3fpkJt6dQwZ26wuMMZ5WxFG8KvlLvPSLiTEq+B6/zUU4szTd8UmQE0
	 ycgmadymGOucQ/wfUAqk45dPiNgtCONqN6t6lZBEH24dCDNVLTG3mQJw8LawAgIE8pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796732782;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=xEvSPCVVxWd+wWkZIxg+Pg3o5voQEBM8sUH9DwDa/BQ=;
	b=AqnSiRrJPNf6Z5HuPI6NxG0zl+uwNLLWLnzBcMGBXeMogyX9vgv7HBQRhg7Y/eMhcHFc
	 sHW1DKjFz8ScxA1kFY/maxlV+yRTknFrIRs/XXeXmKEFzTyWcpflxKnvPeiLtAq5NSPmW
	 Z4p6rR9vClri3UoVjr8nzS1PobdKAQLX/9zdVpYEnRqNByW6qH4VUXIibOicCC/wcDPrC
	 qmUqtq4FU1cRGXK+t7iB74VzPoiUgD3sVpQD4EuB05mu4Mm0KMJb46J2ijuEYsPtxLym4
	 fZJTf7lTAUdUu/yUREO6E2t1cCW03qumw63fO2yHempuJ4b/KIyIZjqXLkKaFPAi5SA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=k1BOEoXp;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 08F63606A32D
	for <iommu@lists.linux.dev>; Tue,  8 Dec 2026 12:26:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08F63606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=k1BOEoXp
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 6645C1477;
	Tue,  8 Dec 2026 04:26:18 -0800 (PST)
Received: from [10.57.91.164] (unknown [10.57.91.164])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 8A0223F86F;
	Tue,  8 Dec 2026 04:26:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796732781; bh=JHoy5zhaUOCeBO+BSCMW23AJRnIUU0x87coj594kN5k=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:From;
	b=k1BOEoXp21ykSOnBrNlwgLaeJ1vBmi+Wq/XggQwo9lr6S61IPM/OVCK7IlnWrAd+G
	 GBsjf4wkPes/6oIxz51BHJwmFWo7oMWHUyHUCr8fE5CodkO1YeT+MSrzldL2fYh+pq
	 zqqrOZ9PD+rrDNe64Jv3NB0nZiuNQOR5UDGfkGVY=
Message-ID: <21fc9b85-616c-498a-b8ba-19ed8e383e95@arm.com>
Date: Tue, 8 Dec 2026 12:26:17 +0000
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
Subject: Re: [PATCH] dma-contiguous: reject missing and empty CMA cmdline
 parameter values
To: Marek Szyprowski <m.szyprowski@samsung.com>,
 "open list:DMA MAPPING HELPERS" <iommu@lists.linux.dev>
Cc: Yajun Deng <yajun.deng@linux.dev>
References: <CGME20261207082018eucas1p1c13bd45fc817a2e67cd56979be01d921@eucas1p1.samsung.com>
 <20261207082006.2889138-1-m.szyprowski@samsung.com>
From: Robin Murphy <robin.murphy@arm.com>
Content-Language: en-GB
In-Reply-To: <20261207082006.2889138-1-m.szyprowski@samsung.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 2026-12-07 8:20 am, Marek Szyprowski wrote:
> The early parameter parser passes NULL to callbacks when a command-line
> parameter has no equals sign. Passing numa_cma or cma_pernuma without a
> value therefore causes a NULL pointer dereference during early boot.
> 
> Reject both missing and empty values for all three CMA related
> parameters before parsing them. Also rely on the early parameter
> parser's malformed option warning instead of printing a second message
> for the 'cma' parameter.

I suppose we could allow bare "cma_pernuma" to mean "whatever the 
current default CMA area size is, make that per-node", but then again if 
nobody's asking for it, meh.

Reviewed-by: Robin Murphy <robin.murphy@arm.com>

> Fixes: bf29bfaa5490 ("dma-contiguous: support numa CMA for specified node")
> Closes: https://sashiko.dev/#/bug/linux-0f8b196f-a479-4d59-99de-d062d235cff0
> Signed-off-by: Marek Szyprowski <m.szyprowski@samsung.com>
> ---
>   kernel/dma/contiguous.c | 10 +++++++---
>   1 file changed, 7 insertions(+), 3 deletions(-)
> 
> diff --git a/kernel/dma/contiguous.c b/kernel/dma/contiguous.c
> index 90937dc7c627..e44869407ff4 100644
> --- a/kernel/dma/contiguous.c
> +++ b/kernel/dma/contiguous.c
> @@ -102,10 +102,8 @@ static phys_addr_t limit_cmdline __initdata;
>   
>   static int __init early_cma(char *p)
>   {
> -	if (!p) {
> -		pr_err("Config string not provided\n");
> +	if (!p || !*p)
>   		return -EINVAL;
> -	}
>   
>   	size_cmdline = memparse(p, &p);
>   	if (*p != '@')
> @@ -144,6 +142,9 @@ static int __init early_numa_cma(char *p)
>   	phys_addr_t size;
>   	char *s = p;
>   
> +	if (!p || !*p)
> +		return -EINVAL;
> +
>   	while (*s) {
>   		if (sscanf(s, "%lu%n", &node, &count) != 1)
>   			break;
> @@ -172,6 +173,9 @@ early_param("numa_cma", early_numa_cma);
>   
>   static int __init early_cma_pernuma(char *p)
>   {
> +	if (!p || !*p)
> +		return -EINVAL;
> +
>   	pernuma_size_bytes = memparse(p, &p);
>   	numa_cma_configured = true;
>   	return 0;

