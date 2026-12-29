Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798540938;
	b=4vOG2erosVy6jBaC4NsRkT/77PHRmItP+de8fT+BeBeRHtbUd40vSSFvqPnfUkdyJcLi
	 JRUMafOH6MtgPZXEHmI2Ue6dIJ2WdxWm/I5OBYPLwlBOO3px3w4ExJfxC9C9UnGn5HPDQ
	 jgRa3aaLf34UgpDlmobklf0Q8otuTgMap76P8I2iOZ+ugiEK+Ec6pEyWLgTeNSJtufuFx
	 jC+jvNFEzh+M3SQPRBG6h5WLzfUIW9LNwPIVxtmVqEnxqTl9fZlLtHC/JJVR2uRoPxOF1
	 WPqbZwqPlhbzLisFrejZ9fPirFfbubg8ipfiVF2wGVEVSOJS1dyZ/aFKyigNmHh+2OA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798540938;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=wa6v0+ReJqz2+1/UOL5ZjYaL5mW216fmIYzSYnSbfyI=;
	b=a1C2MSRdNVV9kwSwI03LqSC8l96okP7EGq3tBReCk70iT2AMlH8NwNP0p45KSd5hbo2Q
	 YIhG7a11iis9Wor8pYQDt8t5GGxDvCjfWr4zXIL4CxrSApbSOUZwSNvdmkEpDeRCGoCzD
	 cWMYyP5aEGG4w79/nWV4uny4IOjqrqI4HwCqv30YXF5WVAsCJOw1JA5qzrx+0NT68t2xu
	 6IZknT+pyLq2+h+DOvrB05k6KAwVYZJKGWZmRHfwCaaDiRqec9KUiC4Ni0X4qwtwTkqyR
	 iYtVh0XWdkkab749orXIr1Wh/IJ+tBWHPlC3dchS+l9dUfcaA9hKma+DAA/Lo04dSjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TGsobSPh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VD+Y2Cs1;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D7AF606A335
	for <iommu@lists.linux.dev>; Tue, 29 Dec 2026 10:42:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D7AF606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TGsobSPh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VD+Y2Cs1
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BT7kf2Z2523028
	for <iommu@lists.linux.dev>; Tue, 29 Dec 2026 10:42:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	wa6v0+ReJqz2+1/UOL5ZjYaL5mW216fmIYzSYnSbfyI=; b=TGsobSPhezKg2nOx
	YHpaG8YgWTGn709waIYyfm8k04lWvOAqFdnABSow/Ypzhl6mz9n+9OptzPmCtIou
	mjyXpNN/JKoxnCOtDfMV1hzAhHtoHjU6jZfEkcshlHBcR06Oxq9qVoVbQIlQmwZ4
	tZ5yGmOOqgJAWpnRKNZ/r4sUlUKmAugAZ+v/jgDl5taA1ycXPDVeKhqDEpjx1Q6c
	Gdtn5/K57xYGv7oiK0l652CtFxr9N7CEvWwxO507oPF17AkJTxlkzk4vL7jbVRb0
	La3h8JsTYPGzlYBN0hv/DMsOCsoIPfZ/gAsxi5BF9W2dMJ4pqzsE+YaQ29+H22Co
	+mEF4Q==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juphn3p3p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Tue, 29 Dec 2026 10:42:16 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e18bcbd9d7so4885971b3a.0
        for <iommu@lists.linux.dev>; Tue, 29 Dec 2026 02:42:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798540936; x=1799145736; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wa6v0+ReJqz2+1/UOL5ZjYaL5mW216fmIYzSYnSbfyI=;
        b=VD+Y2Cs1+4lAizlPpyy5CSJA6fgCPkXJVmNWZ7KqAufE7wjbn+ZmiGr551nN0IJOB5
         x0g8L1lyEs2dAUmuuW6XnKrwEgVdPyizfXBttetTIxCPATzVJPgteSFyOiffZVcAG0sN
         BNARLxu8WrHCv9mWGbPXW4d4ujxIk06HBCEy16iy1gIWhyDh+SP8iNUVvOBXgjzaIzdU
         szxNtWJ4MQfF/RSm0U3MQDqg40Kdb7WAPceGI1L0cUrEF7pOkQvgF3ZYSFG0MHd/KWyC
         bibE4WHuTbNmQzN7vmWDdEtVh7q25ynZMiRqfWojCXdmP4MMsHeZy5oNaMxmMxWUZIbY
         JXfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798540936; x=1799145736;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wa6v0+ReJqz2+1/UOL5ZjYaL5mW216fmIYzSYnSbfyI=;
        b=aIwi9Jbs3/85AHjx4xgAGHlZVOtSsxVvUn+Xf0chII2qSz9FMlEcFwOCIs+Pt3K1IM
         Kk9h8KzhYHOluNggmwBMUcxEKm/YlZnIvKdirkfKu8dxdxpzTKXgJxmLbAxPw6JMUsED
         YHLKUwPuO0K4YinGp1VUQSKQPoCZz532LjbyeljLQkn057DtCixWeTkc/zA++WWZCuwU
         NBGcjcsfkmVPqMzLt01Ze+rJDG3o5erJ3E9cLjUquynffeZoVkuHXzEV1NpfPLtZdQ2Z
         UnDRObqcFr0reNHYIfV0zPxH5C2dNxOpjsNtbFOdkZCyN+4tSNyf5x4z317njElcc73f
         bifg==
X-Forwarded-Encrypted: i=1; AL+hErEz3cOJTvDmXfQ8OdGgCWcPzFOZtGH1IjaZm0XX/k0GP1ai+tdDEWCp7V0e+/LUWMTvFlPNYw==@lists.linux.dev
X-Gm-Message-State: AB4q+uHOmVx/f47A9ZP7Pfle/fcLo45IgdhTXtfxaSUgvdzGkGiT7l81
	ggrmfulwYG2HaGTQHLyMTBfSx7xeug1GKyIJxk2N5qShOswY2o26f2GKxUuEtbUN0yHL+WtxaVU
	Lbn9qX7eCcGNBsxolQiD0F2G367YiBBuK4oLX+jGCrvDRx7wTA9648U0Ewg==
X-Gm-Gg: AZFdTZfhHf0O6ci2pdp6U7eYCKHOOX/efxenHLR5ALhwsMPWIdUe6Bq+phawAbYcck/
	Wq7ZvAacT/IxL15JmADGfMN0FpsK9jnmcZmErUmOhSzK1oPRHoTaexGoMMvnHUl9bM6+non8Jby
	LYdDFVORS6xU5CTFagn3zpkszDFBoT+iWSW6/4B4mAskcPxQgbjCTKRLd+GgiGzH++A6GqjHKx6
	NhSQD30EC3ZwxcH9vDaidYFb1XU2Feufo1/ngQN4HWCrne/8uHo7Q8CbIcqryKmMpclXMPz8ays
	X+p1noQPvd5zxUeC6gK24gMoKHShw2TH5sJdTIDrT7TbSGaXPrYsiQ0M5J9ih8A/EiLVErADmJB
	VuzEi8BH6tUYhk1Djh2N522gRM0754lbTk4UpDVSZm7WqcnkU9Jl48ze9LdvQWty43j4Y31UQoc
	MpEC5edvREOeJoehmHzHr6ZPmiXBd9EABMSIotVISnbI62O/RuTk3XPKKxIyAfED+WjBUnGypg
X-Received: by 2002:a05:6a00:238b:b0:8df:dd76:648 with SMTP id d2e1a72fcca58-8f274dfc5c8mr18626499b3a.52.1798540935770;
        Tue, 29 Dec 2026 02:42:15 -0800 (PST)
X-Received: by 2002:a05:6a00:238b:b0:8df:dd76:648 with SMTP id d2e1a72fcca58-8f274dfc5c8mr18626486b3a.52.1798540935263;
        Tue, 29 Dec 2026 02:42:15 -0800 (PST)
Received: from [10.50.9.225] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626c7e8sm22438046b3a.36.2026.12.29.02.42.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 02:42:14 -0800 (PST)
Message-ID: <8bfa129a-1d8b-4dbb-a8a7-3d8ce2cb7e0d@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 16:12:09 +0530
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
Subject: Re: [PATCH v2] iommu/dma: restore flush queue use in
 dma_iova_destroy()
To: Marek Szyprowski <m.szyprowski@samsung.com>, iommu@lists.linux.dev,
        linux-kernel@vger.kernel.org
Cc: Robin Murphy <robin.murphy@arm.com>, Joerg Roedel <joro@8bytes.org>,
        Will Deacon <will@kernel.org>, Leon Romanovsky <leon@kernel.org>,
        Jason Gunthorpe <jgg@nvidia.com>, Honglei Huang <honghuan@amd.com>,
        prakash.gupta@oss.qualcomm.com, stable@vger.kernel.org
References: <CGME20261127171534eucas1p1adc65490fcfb09b573d27aaa834f2912@eucas1p1.samsung.com>
 <20261127171529.2917893-1-m.szyprowski@samsung.com>
Content-Language: en-US
From: Sibi Sankar <sibi.sankar@oss.qualcomm.com>
In-Reply-To: <20261127171529.2917893-1-m.szyprowski@samsung.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: Khv9c7TX2wgJGwzC4dQU_uNx6SLSN2gJ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA0MiBTYWx0ZWRfXx7/oQ3Oo5QrZ
 vbUoPdHY4mkoCn5isNgQxOlJxEo8vfPLCoErWPc5seezMRQVKXVHs7h/P62IUwc2YhWWr9XSm/9
 7QQtwyv6Mbz8ZS7WexoI18WlzCrhNfk=
X-Authority-Analysis: v=2.4 cv=OYMNnRTY c=1 sm=1 tr=0 ts=6b338e88 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=hD80L64hAAAA:8 a=uQM1mEoLSWCTNDJfc5wA:9
 a=QEXdDO2ut3YA:10 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-ORIG-GUID: Khv9c7TX2wgJGwzC4dQU_uNx6SLSN2gJ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA0MiBTYWx0ZWRfX4nPUb/EO35cb
 KwngOenzhDVSCj8B1HvyaVynNq9/zOCstnWvyqtbsgOCtecr952zmz5wCrXJWtavOP7ZcScwTTE
 lVU8/yFTLNqNyx2eOnxNzelSjEMK6TldqdnT4yEFBD3dwzsO5dvNV7O6fBfC0VDbOqGpTB5+yL/
 7pcXRxnKKsdZdXMF4t7ZskfxSE+aOS62HWVnthJD5n33whxe6P1BchH68tjhKX6dKCjDp27jdXj
 OAIzlr8Cq8LExOfdteP4enM5NZG7qvaq5yK5O+bQf5C4r5aYqSBEjG11dU7HN72ZZGFK6IQdsSi
 aL+cBXX61MYmQYDq1hiObN2VH2fgdObhHYMFYm5Xup2s6nowjHWu5gPg/7hZihiuX4INzJZIGug
 e+HfcNIzEbfnZ/Iq9LQvObNLqgrzPFYT5IyCL28bDaBOUQdJ7Tp16jfOp0ARgBiKf+1KhIias1g
 3CiH1vK9kXw3PuurB/Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 impostorscore=0 bulkscore=0 lowpriorityscore=0
 clxscore=1015 malwarescore=0 priorityscore=1501 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290042



On 27/11/2026 22:45, Marek Szyprowski wrote:
> Commit 1acce29926d9 ("iommu/dma: simplify dma_iova_destroy() and drop
> the free_iova helper") turned dma_iova_destroy() into dma_iova_unlink()
> followed by dma_iova_free(). Before it, the destroy path marked its
> IOTLB gather as queued for DMA-FQ domains, skipped iommu_iotlb_sync()
> and handed the IOVA over to the flush queue, exactly like
> __iommu_dma_unmap(). After it:
> 
...
> 
> Fixes: 1acce29926d9 ("iommu/dma: simplify dma_iova_destroy() and drop the free_iova helper")
> Reported-by: Sibi Sankar <sibi.sankar@oss.qualcomm.com>
> Closes: https://lore.kernel.org/all/20261125135120.1126571-1-sibi.sankar@oss.qualcomm.com/
> Cc: stable@vger.kernel.org # v7.3+
> Signed-off-by: Marek Szyprowski <m.szyprowski@samsung.com>
> ---
> The series has been developped with an aid of LLM, build tested on arm64
> and x86_64. Sibi, it would be great if you could rerun your fio test on
> top of it.

Hey Marek,

Thanks a lot for following up and landing this. The sequential 
reads/writes are back to similar numbers before the regression. Sorry 
for the
delay in getting back, was out of office most of December.


> 
> Best regards
> Marek Szyprowski, PhD
> Samsung R&D Institute Poland
> 
> 
> Changelog:
> v2:
> - dma_iova_free() and dma_iova_destroy() with nothing mapped return the
>    IOVA directly to the allocator instead of the flush queue, as there is
>    no deferred invalidation to wait for (pointed out by Sashiko review)
> - dropped DMA_IOVA_USE_FQ flag and flags related rework (pointed out by
>    Jason)
> 
> v1: https://lore.kernel.org/all/20261127115849.2780625-1-m.szyprowski@samsung.com/

>   

