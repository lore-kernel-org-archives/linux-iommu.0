Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797583509;
	b=PVOdMXPJYQdTfntd2caCgwbWkQ1YcdMDuce2Mz5Wvv8BdzeNRtBygqpltsTMKxzHxdDd
	 351Efod86gnnVeVaLCfmHL90aae2tR8W1w+jyWOe9V9ZQfoAaVfQpe//QcgT2iQh8GKFY
	 FS4nRyKjBzj9lVW6CfWCZtlaqpbttfIjSZ9GXqmyX8LMSkNsIvRzMHupy+fZajsX6B3dv
	 vCa/kwYHsx+CBhnl4LOvrKkGFhD/kcXedfs9VHHJFZc8vCy81rA92AFrb8fEUpU1gKXX4
	 2nlF9PZdC7UuT+ivD7vMsvE15QPKmQDFp0gur7HUCcne3bj2ssZeKis7YcH3XEOpAOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797583509;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ow6Oe3Am7uX60iduwjg5Sq/Wy7z9GRypogUaFdhU9Fo=;
	b=SNLir8vtrZqvrSQ6McLV7pLqpNBw5qE3l+9TipWoNsUm7HFh7NIwHFYBmfbBz08SGgCB
	 DaQENL0Dro1TwpQlPejDo595fiD4kuVAbryP3RQuLHxUMKM9mzpr1OfScVE19yxLPAWGs
	 0HJZTDj8gDrPkbaOaIfUyutYFv1OZ4kc1aQaV8yzDgiYvSFPGhjSgg0bLXMU5do0L6MH1
	 tGofBQjBGYQfdWTim6F7mCoXvObyKJvvISAGSG4ec2cBujt2I3BhK/DMreBxwsb4eglQ5
	 D8pvRqAztFjzM9lCrCJ5QB6iz5RcTLj+eYa8zTUBjOXR9FWXQFQA4gNVMNzseLAkShg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iMTSpl8t;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MnkX1KZy;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24CE4606A333
	for <iommu@lists.linux.dev>; Fri, 18 Dec 2026 08:45:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24CE4606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iMTSpl8t;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MnkX1KZy
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QB4V2015670
	for <iommu@lists.linux.dev>; Fri, 18 Dec 2026 08:45:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ow6Oe3Am7uX60iduwjg5Sq/Wy7z9GRypogUaFdhU9Fo=; b=iMTSpl8th9TY00xh
	/esG/Y19LlTF66GnbaTTlYJfUCK3qWMRn0X0dmvaEVfU6mzupwa6unTzr5Ex0cH1
	UK/Tz4CtfI7eIpHtchwRp3K/AoY/dMyu0MhqwMTkEQ9N0IBxBzFVijt7f96a6hR8
	WhvSmsuVDjZxiTDBfXPgD82zhm2o+/0lwrU6+pcmxnh4Hi21nvwhT3Q27YJQgctb
	SBsbhJrNYdD81q/B7uhvUcvSB8oTkpdWEd3mFJ8gweRy9d51t0LfvKg79fH0PPpU
	eQkYnLQiupTtmO/+13ojhVp5deZHTqd9D5h81pp0a4SZLXi8oTkKKA54vHEQgVKz
	J+zIMg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7aasqv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Fri, 18 Dec 2026 08:45:07 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b9511fb4efso2089025a91.0
        for <iommu@lists.linux.dev>; Fri, 18 Dec 2026 00:45:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797583507; x=1798188307; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ow6Oe3Am7uX60iduwjg5Sq/Wy7z9GRypogUaFdhU9Fo=;
        b=MnkX1KZyFoFgcVShtJFZvx641dKFzIY8ZLTXy412vWNXDuow5xIy/2mhjhR4QK6O5g
         b/uR5+Z9sWutwJRz3ulpCsxCSZUhbW6JraPu9TIA6PNsjLDg8580lsWrXTcmoDdEVSXp
         24JznvoP0oZ+YY3fTf6woElFVs1S6IsNr2O9cYpay6t35IVWe4+4X851ARA9pEXWagQA
         ErgMQDeyVQZmpLNKCcLewgnpKfNSXax/CaRqGSIWcz206v/WRgPCVzOps17zKmWQ5mj7
         oDzaljlsqE8DCgAmnx3JsKnqs1OqaO9DGgTfxcJNDseM4JAT3zpIU3LzvLooWn1b9jeo
         UlAg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797583507; x=1798188307;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ow6Oe3Am7uX60iduwjg5Sq/Wy7z9GRypogUaFdhU9Fo=;
        b=FFsF+QxI0gTtqgaCWJFQWUTBuoPCjPStBfrR6pzEGAI9vs3nDg9tv2YmZs2W7haxTF
         y6bNhFRett8qlFtnhdQv8lPotfMhxvhgCTeRr5+vr+Wm88EWb9oLaDx+TBpx+PSYnh/s
         BaCViBY9glfjUO/ig/JdDcwicLF7VCn+u/c4IRTIAhs2IQYUMp8Ekc9qnY+inth07wXW
         UL3vRDeiNtz1dv5n9a80yzC4JRFUZAL21DwIFy1BRKox05ENfCSF0Zav81/DRAB3nhVC
         0AqNeVXABHJHTxpM7Ztp2kTsCihFnlX5PoEtrOD1TafRLfkKKodzs/vCCk57XtWWeMI5
         D+/Q==
X-Forwarded-Encrypted: i=1; AL+hErE14B3W/SL6LhBBEERh++egTA9cxFeBVtMarxdJYqqMIZhvOzfcQJ7HehxuSBhfvF8pzIu+fQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uFjqRqf+jWQRmuG6YsJ8MpuDAEi1PdwnhU0hc5RDoyJcJipgpbb
	6agaQSwUAfmQDiRZh25QM2ea/LgldiPbL6fclczZfP3HMZRKLwSfp6fmXNbPR/vrHRgCMhTjXWM
	rlAJ27z4CjZZ6ZY6ffsthvAvE0WUdfVqNl6bAvZ7/gy9Sovy6n+rN+PrzNw==
X-Gm-Gg: AZFdTZfjRpRTcgcVrk5I/7rctlZL+2ZSLvG2Zu0ZH9mBkprrS59AW28wTeM4/x38oEX
	zqkb2UAFbUAwCsn2/izYbkB+Pua7mycnUA3tCQ/aMIVw09h1yXSULVpbHcJUrBBpvLRhS4cuaNZ
	6aoEgQeELakg1pgF5Cl2FG90lOSKPX7V8uiFDO2RpjjATs19FXC9wOCoER7z872v9An0RYnjg9W
	sF7FCxrXNlkxsdM91N57aMIRGr4Kzg1Xd31HOEovr1DXdj/3mvP+CRA4tkphqWuYyd4hHZaeLCA
	OVeL9Pn44mCO2uoFt2y1TShlYlK72LM+1QgEIcODfxos899tHwNOly47igmfRn4xSmXOZdxROny
	nisnFv7/T7z05TVVwPFUbrG1jQAXeInFoqdLkaL5Hyk+hEfyRT/IvZYQtwhRvu3LbALCKOq4Xx/
	G6m3TDuntt/MzS8CIQHz0yVQx0iZIoI6QTgi7aIBn4
X-Received: by 2002:a17:90b:52c4:b0:3b8:a67d:9154 with SMTP id 98e67ed59e1d1-3b96ffa5d0amr4312751a91.41.1797583506504;
        Fri, 18 Dec 2026 00:45:06 -0800 (PST)
X-Received: by 2002:a17:90b:52c4:b0:3b8:a67d:9154 with SMTP id 98e67ed59e1d1-3b96ffa5d0amr4312716a91.41.1797583505886;
        Fri, 18 Dec 2026 00:45:05 -0800 (PST)
Received: from [10.133.33.157] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934bbc2f8sm21120782a91.11.2026.12.18.00.45.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 00:45:05 -0800 (PST)
Message-ID: <edbc4086-7c66-421d-a5a5-438eba8be77f@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 16:45:01 +0800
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
Subject: Re: [PATCH v6 1/3] iommu/io-pgtable-arm: Add support for contiguous
 hint bit
To: Vijayanand Jitta <vijayanand.jitta@oss.qualcomm.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>
Cc: linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        iommu@lists.linux.dev, linux-kernel@vger.kernel.org,
        Prakash Gupta <prakash.gupta@oss.qualcomm.com>
References: <20261201-iommu_contig_hint-v6-0-674811c372d5@oss.qualcomm.com>
 <20261201-iommu_contig_hint-v6-1-674811c372d5@oss.qualcomm.com>
Content-Language: en-US
From: Yijie Yang <yijie.yang@oss.qualcomm.com>
In-Reply-To: <20261201-iommu_contig_hint-v6-1-674811c372d5@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=feo4WEQF c=1 sm=1 tr=0 ts=6b24f293 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=7CQSdrXTAAAA:8 a=5FUyZtuFr3fXgL-TBx8A:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzNCBTYWx0ZWRfX2eaV7v6OEzUx
 A3pTiOC+iJY5SUBh//xfJJ/15tg6z7jWKa0BpkUgpqXFqGCmeWsfjZwpmHo8NUXaCenKtJipfXg
 7dsQpLil3pWtrqs51/tR6NILqa/6Qs8=
X-Proofpoint-GUID: yF5z2ta-YU-3n1sweP3oUcH3Bc6uRvX8
X-Proofpoint-ORIG-GUID: yF5z2ta-YU-3n1sweP3oUcH3Bc6uRvX8
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzNCBTYWx0ZWRfX2aBeOhy3pNTE
 R5OA/sfW/0tiZqOtTaS6SD1G8EfQiluPkvw+ePrbem3iV2mxQdMKssccg0DB37UX8t0cp0N5aRg
 qWo/3jO57XMNZw6dM3vk1nLO/6F7gg75vJX4e8guQB14n4rWjEUADVBrVvpR4wF+wwvynhdTVSJ
 UnIwOOx9mMFX1Taj2ezLQJUeBWqXuyWIoOZjBR8wE2iCEE0MNMbdLhMHuUIAdh3LyKtWztNYBWD
 ztqKojT2u9VgNKLqZxPQyLqry226IyZwB5mlEFZbjFELat0dmpKtaObM2zNWZoe11zFyt0yFoWu
 DeG4WlMvvoDEdLA+dZ3OKviPFbhJ2D5fWfbE/ZuBP1B6owQIW1ZAk9M8zxbm6QiooACjl1JH6jI
 ukNE2gTNU6Q3burlQB36rOycuKi+u4v3NvbuyjuSMe0jImMnpNxcVMy63dN9ytE4JevHxareS4m
 HoVW9nU9W9RAbuVhYpw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 spamscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180034



On 12/1/2026 5:37 PM, Vijayanand Jitta wrote:
> From: Prakash Gupta <prakash.gupta@oss.qualcomm.com>
> 
> Add opt-in support for the contiguous hint (CONT) bit in ARM LPAE page
> tables. When a naturally aligned, contiguous range is mapped using a
> supported effective CONT size, set CONT on every constituent descriptor so
> the hardware can combine translations and improve TLB reach.
> 
> Advertise effective CONT sizes in pgsize_bitmap only if the caller selects
> IO_PGTABLE_QUIRK_ARM_CONT_HINT. The normal IOMMU page-size selection path
> can then select those sizes, while io-pgtable-arm expands each request into
> its native leaf or block descriptors. This keeps unaudited consumers opted
> out.
> 
> Dirty tracking updates individual descriptors, but a CONT group requires
> identical attributes. Therefore ARM_HD takes precedence and disables the
> CONT opt-in.
> 
> Suggested-by: Robin Murphy <robin.murphy@arm.com>
> Signed-off-by: Vijayanand Jitta <vijayanand.jitta@oss.qualcomm.com>
> Signed-off-by: Prakash Gupta <prakash.gupta@oss.qualcomm.com>
> ---
>   drivers/iommu/io-pgtable-arm.c | 120 ++++++++++++++++++++++++++++++++++++++---
>   include/linux/io-pgtable.h     |   6 +++
>   2 files changed, 119 insertions(+), 7 deletions(-)
> 
> diff --git a/drivers/iommu/io-pgtable-arm.c b/drivers/iommu/io-pgtable-arm.c
> index 476c0e25631af..333343084d70b 100644
> --- a/drivers/iommu/io-pgtable-arm.c
> +++ b/drivers/iommu/io-pgtable-arm.c
> @@ -86,6 +86,9 @@
>   /* Software bit for solving coherency races */
>   #define ARM_LPAE_PTE_SW_SYNC		(((arm_lpae_iopte)1) << 55)
>   
> +/* PTE Contiguous Bit */
> +#define ARM_LPAE_PTE_CONT		(((arm_lpae_iopte)1) << 52)
> +
>   /* Stage-1 PTE */
>   #define ARM_LPAE_PTE_AP_UNPRIV		(((arm_lpae_iopte)1) << 6)
>   #define ARM_LPAE_PTE_AP_RDONLY_BIT	7
> @@ -453,6 +456,49 @@ static arm_lpae_iopte arm_lpae_install_table(arm_lpae_iopte *table,
>   	return old;
>   }
>   
> +static int arm_lpae_num_cont(size_t size)
> +{
> +	switch (size) {
> +	case SZ_4K:
> +	case SZ_2M:
> +		return 16;
> +	case SZ_1G:
> +		return sizeof(size_t) >= sizeof(u64) ? 16 : 1;
> +	case SZ_64K:
> +	case SZ_32M:
> +		return 32;
> +	case SZ_512M:
> +		return sizeof(size_t) >= sizeof(u64) ? 32 : 1;
> +	case SZ_16K:
> +		return 128;
> +	default:
> +		return 1;
> +	}
> +}
> +
> +static bool arm_lpae_cont_size(size_t block_size, int num_cont,
> +			       size_t *cont_size)
> +{
> +	if (num_cont <= 1)
> +		return false;
> +
> +	*cont_size = block_size * num_cont;
> +	return true;
> +}
> +
> +static bool arm_lpae_cont_enabled(const struct io_pgtable_cfg *cfg)
> +{
> +	return cfg->quirks & IO_PGTABLE_QUIRK_ARM_CONT_HINT;
> +}
> +
> +static bool arm_lpae_cont_size_supported(size_t cont_size,
> +					 const struct io_pgtable_cfg *cfg)
> +{
> +	unsigned int shift = ilog2(cont_size);
> +
> +	return shift < BITS_PER_LONG && shift <= cfg->ias && shift <= cfg->oas;
> +}
> +
>   static int __arm_lpae_map(struct arm_lpae_io_pgtable *data, unsigned long iova,
>   			  phys_addr_t paddr, size_t size, size_t pgcount,
>   			  arm_lpae_iopte prot, int lvl, arm_lpae_iopte *ptep,
> @@ -462,7 +508,15 @@ static int __arm_lpae_map(struct arm_lpae_io_pgtable *data, unsigned long iova,
>   	size_t block_size = ARM_LPAE_BLOCK_SIZE(lvl, data);
>   	size_t tblsz = ARM_LPAE_GRANULE(data);
>   	struct io_pgtable_cfg *cfg = &data->iop.cfg;
> -	int ret = 0, num_entries, max_entries, map_idx_start;
> +	int ret = 0, num_cont, num_entries, max_entries, map_idx_start;
> +
> +	num_cont = arm_lpae_num_cont(block_size);
> +	if (arm_lpae_cont_enabled(cfg) && num_cont > 1 &&
> +	    size == block_size * num_cont) {
> +		size = block_size;
> +		pgcount *= num_cont;
> +		prot |= ARM_LPAE_PTE_CONT;
> +	}
>   
>   	/* Find our entry at the current level */
>   	map_idx_start = ARM_LPAE_LVL_IDX(iova, lvl, data);
> @@ -660,12 +714,23 @@ static size_t __arm_lpae_unmap(struct arm_lpae_io_pgtable *data,
>   {
>   	arm_lpae_iopte pte;
>   	struct io_pgtable *iop = &data->iop;
> +	size_t block_size = ARM_LPAE_BLOCK_SIZE(lvl, data);
> +	int num_cont;
>   	int i = 0, num_entries, max_entries, unmap_idx_start;
> +	bool cont;
>   
>   	/* Something went horribly wrong and we ran out of page table */
>   	if (WARN_ON(lvl == ARM_LPAE_MAX_LEVELS))
>   		return 0;
>   
> +	num_cont = arm_lpae_num_cont(block_size);
> +	cont = arm_lpae_cont_enabled(&data->iop.cfg) && num_cont > 1 &&
> +	       size == block_size * num_cont;
> +	if (cont) {
> +		pgcount *= num_cont;
> +		size = block_size;
> +	}
> +
>   	unmap_idx_start = ARM_LPAE_LVL_IDX(iova, lvl, data);
>   	ptep += unmap_idx_start;
>   	pte = READ_ONCE(*ptep);
> @@ -681,12 +746,25 @@ static size_t __arm_lpae_unmap(struct arm_lpae_io_pgtable *data,
>   
>   		/* Find and handle non-leaf entries */
>   		for (i = 0; i < num_entries; i++) {
> +			int cont_start;
> +
>   			pte = READ_ONCE(ptep[i]);
>   			if (!pte) {
>   				WARN_ON(!(data->iop.cfg.quirks & IO_PGTABLE_QUIRK_NO_WARN));
>   				break;
>   			}
>   
> +			cont_start = (unmap_idx_start + i) % num_cont;
> +			if (!cont && (pte & ARM_LPAE_PTE_CONT) &&
> +			    (cont_start || i + num_cont > num_entries)) {
> +				WARN_ONCE(true,
> +					  "Unmap of a partial CONT IOPTE group is not allowed");
> +				break;
> +			}
This loop runs per PTE on every DMA unmap, so it would be nice to keep
the non-CONT case as cheap as before. Could this be nested under a
single check, so the alignment math is only done for CONT entries?
Something like:

         if (unlikely(!cont && (pte & ARM_LPAE_PTE_CONT))) {
                 if (!IS_ALIGNED(unmap_idx_start + i, num_cont) ||
                     i + num_cont > num_entries) {
                         WARN_ONCE(true,
                                   "Unmap of a partial CONT IOPTE group 
is not allowed");
                         break;
                 }
                 i += num_cont - 1;
         }

IS_ALIGNED() also avoids the '%' since num_cont is a power of two.
> +
> +			if (!cont && (pte & ARM_LPAE_PTE_CONT))
> +				i += num_cont - 1;
> +
>   			if (!iopte_leaf(pte, lvl, iop->fmt)) {
>   				__arm_lpae_clear_pte(&ptep[i], &iop->cfg, 1);
>   
> @@ -724,7 +802,8 @@ static size_t arm_lpae_unmap_pages(struct io_pgtable_ops *ops, unsigned long iov
>   	arm_lpae_iopte *ptep = data->pgd;
>   	long iaext = (s64)iova >> cfg->ias;
>   
> -	if (WARN_ON(!pgsize || (pgsize & cfg->pgsize_bitmap) != pgsize || !pgcount))
> +	if (WARN_ON(!pgsize || (pgsize & cfg->pgsize_bitmap) != pgsize ||
> +		    !pgcount || (iova & (pgsize - 1))))
>   		return 0;
>   
>   	if (cfg->quirks & IO_PGTABLE_QUIRK_ARM_TTBR1)
> @@ -904,7 +983,7 @@ static int arm_lpae_read_and_clear_dirty(struct io_pgtable_ops *ops,
>   	return __arm_lpae_iopte_walk(data, &walk_data, ptep, lvl);
>   }
>   
> -static void arm_lpae_restrict_pgsizes(struct io_pgtable_cfg *cfg)
> +static void arm_lpae_adjust_pgsizes(struct io_pgtable_cfg *cfg)
>   {
>   	unsigned long granule, page_sizes;
>   	unsigned int max_addr_bits = 48;
> @@ -914,7 +993,8 @@ static void arm_lpae_restrict_pgsizes(struct io_pgtable_cfg *cfg)
>   	 * translation regime for a particular granule. Aim to match
>   	 * the CPU page size if possible, otherwise prefer smaller sizes.
>   	 * While we're at it, restrict the block sizes to match the
> -	 * chosen granule.
> +	 * chosen granule. CONT sizes are added below as effective
> +	 * mapping sizes, not as additional translation granules.
>   	 */
>   	if (cfg->pgsize_bitmap & PAGE_SIZE)
>   		granule = PAGE_SIZE;
> @@ -943,8 +1023,25 @@ static void arm_lpae_restrict_pgsizes(struct io_pgtable_cfg *cfg)
>   	}
>   
>   	cfg->pgsize_bitmap &= page_sizes;
> +
>   	cfg->ias = min(cfg->ias, max_addr_bits);
>   	cfg->oas = min(cfg->oas, max_addr_bits);
> +
> +	if (arm_lpae_cont_enabled(cfg)) {
> +		unsigned long sizes = cfg->pgsize_bitmap;
> +		unsigned int bit;
> +
> +		for_each_set_bit(bit, &sizes, BITS_PER_LONG) {
> +			size_t size = BIT(bit);
> +			int num_cont = arm_lpae_num_cont(size);
> +			size_t cont_size;
> +
> +			if (!arm_lpae_cont_size(size, num_cont, &cont_size))
> +				continue;
> +			if (arm_lpae_cont_size_supported(cont_size, cfg))
> +				cfg->pgsize_bitmap |= cont_size;
> +		}
> +	}
>   }
>   
>   static struct arm_lpae_io_pgtable *
> @@ -953,7 +1050,7 @@ arm_lpae_alloc_pgtable(struct io_pgtable_cfg *cfg)
>   	struct arm_lpae_io_pgtable *data;
>   	int levels, va_bits, pg_shift;
>   
> -	arm_lpae_restrict_pgsizes(cfg);
> +	arm_lpae_adjust_pgsizes(cfg);
>   
>   	if (!(cfg->pgsize_bitmap & (SZ_4K | SZ_16K | SZ_64K)))
>   		return NULL;
> @@ -1001,9 +1098,17 @@ arm_64_lpae_alloc_pgtable_s1(struct io_pgtable_cfg *cfg, void *cookie)
>   			    IO_PGTABLE_QUIRK_ARM_TTBR1 |
>   			    IO_PGTABLE_QUIRK_ARM_OUTER_WBWA |
>   			    IO_PGTABLE_QUIRK_ARM_HD |
> -			    IO_PGTABLE_QUIRK_NO_WARN))
> +			    IO_PGTABLE_QUIRK_NO_WARN |
> +			    IO_PGTABLE_QUIRK_ARM_CONT_HINT))
>   		return NULL;
>   
> +	/*
> +	 * Dirty tracking updates AP[2] one PTE at a time, which is incompatible
> +	 * with the uniform attributes required by CONT groups.
> +	 */
> +	if (cfg->quirks & IO_PGTABLE_QUIRK_ARM_HD)
> +		cfg->quirks &= ~IO_PGTABLE_QUIRK_ARM_CONT_HINT;
> +
>   	data = arm_lpae_alloc_pgtable(cfg);
>   	if (!data)
>   		return NULL;
> @@ -1103,7 +1208,8 @@ arm_64_lpae_alloc_pgtable_s2(struct io_pgtable_cfg *cfg, void *cookie)
>   	typeof(&cfg->arm_lpae_s2_cfg.vtcr) vtcr = &cfg->arm_lpae_s2_cfg.vtcr;
>   
>   	if (cfg->quirks & ~(IO_PGTABLE_QUIRK_ARM_S2FWB |
> -			    IO_PGTABLE_QUIRK_NO_WARN))
> +			    IO_PGTABLE_QUIRK_NO_WARN |
> +			    IO_PGTABLE_QUIRK_ARM_CONT_HINT))
>   		return NULL;
>   
>   	data = arm_lpae_alloc_pgtable(cfg);
> diff --git a/include/linux/io-pgtable.h b/include/linux/io-pgtable.h
> index e19872e37e067..016fc1cf1de9f 100644
> --- a/include/linux/io-pgtable.h
> +++ b/include/linux/io-pgtable.h
> @@ -85,7 +85,12 @@ struct io_pgtable_cfg {
>   	 *	attributes set in the TCR for a non-coherent page-table walker.
>   	 *
>   	 * IO_PGTABLE_QUIRK_ARM_HD: Enables dirty tracking in stage 1 pagetable.
> +	 *	Contiguous hints are disabled when this quirk is enabled, since dirty
> +	 *	tracking updates individual descriptors while CONT groups require
> +	 *	identical attributes.
>   	 * IO_PGTABLE_QUIRK_ARM_S2FWB: Use the FWB format for the MemAttrs bits
> +	 * IO_PGTABLE_QUIRK_ARM_CONT_HINT: Enable use of the contiguous hint for
> +	 *	page-table consumers that have audited support for it.
>   	 *
>   	 * IO_PGTABLE_QUIRK_NO_WARN: Do not WARN_ON() on conflicting
>   	 *	mappings, but silently return -EEXISTS.  Normally an attempt
> @@ -103,6 +108,7 @@ struct io_pgtable_cfg {
>   	#define IO_PGTABLE_QUIRK_ARM_HD			BIT(7)
>   	#define IO_PGTABLE_QUIRK_ARM_S2FWB		BIT(8)
>   	#define IO_PGTABLE_QUIRK_NO_WARN		BIT(9)
> +	#define IO_PGTABLE_QUIRK_ARM_CONT_HINT		BIT(10)
>   	unsigned long			quirks;
>   	unsigned long			pgsize_bitmap;
>   	unsigned int			ias;
> 

-- 
Best Regards,
Yijie

