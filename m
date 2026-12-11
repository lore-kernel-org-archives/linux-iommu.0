Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796981269;
	b=vBxE0RA0wzjSCNQXqtEas1zcPYpYXRCp9Pz5z4ng3lHaEKNSrwxG7bdPmCMjeG2/KCjq
	 Rzm18kkTaozJWPRbGvaSZU+WwQLUradFcditR3giHIOglNvK3x8SFx6SbzFTOXHk+TVBs
	 L0wgCzUk6vTl1ua2p37tI/gGQgNpvBp2u3zEtk7QaQjACa/vnoiVXI1StACsFus7GTpl5
	 gcbufX4F/yct/uh6SVySTRvi1HPlBahG1P3t3+R5aLwv96L2GVzVgatX+xKjV8Zg9apWl
	 6zkaRjRxnTfr1NVnbxXaL+O2dMNBq7c2WbAbSdQz8mvzC4Rw4kS2IwaMGK8t6qakgQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796981269;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:From:To:Cc:References:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=KndW1PI3t+PZwLEmxDUZovGnQP6gX084phiR/0zV8I0=;
	b=qdnVd1e8kqXJjHK0GT3CNjMZWjxCF5CGw3uXLeHOro3r+btH1aBz3CMm5esERNd+0eeb
	 WFqh/9yiOWUlHW0X5XN07SMGZ538jyzlNRtToJCe8YZJiBe/nURU3an8PiRrnJszKN0DJ
	 Fries+otJjfhb9MUhkzkurp07Ds84mjfDeKlViwFIJyfuoelFzbld3eJPqfGvuouH0J7v
	 N6c/x9xliuN9c5dXednCUWOpay4OVrCgu/xFy4sn0gcc6NX8NW/nQsenz3QmYOvOnFXpJ
	 1jX21gHs9Wl8PE/FT1EKUO1HuDLEdIMmTYjBwfCZtq6U1xCGTzwHjlLIQrHCV1OyA9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BMYAMnRJ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xwo9zpwA;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF078606A31A
	for <iommu@lists.linux.dev>; Fri, 11 Dec 2026 09:27:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF078606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BMYAMnRJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xwo9zpwA
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8p56m1483841
	for <iommu@lists.linux.dev>; Fri, 11 Dec 2026 09:27:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KndW1PI3t+PZwLEmxDUZovGnQP6gX084phiR/0zV8I0=; b=BMYAMnRJOz+P9gbW
	T4P//WAW5nWZWdM3SLqty5iPlsPKw8/F3CoUxgNvugKkEgKUtsWtwbrMMflzLAL0
	1hQLMFuAkpGce9R9zFkRk0k/7ED6BZcAy4zyd2o4hvMopZ/x+nAnWuZzG5WB+v/F
	q7YOlnDm3I7bmJ3v4v4rxsKQKNUlZn9piqzPDbnfwkyu84JpBX/A5kO4sfuSmoCA
	GWALrxEC/PqJxH0VbgrPX4jjatx98dfHslAnhRyiPOmAyykAQ/kgGSzrenU50pOv
	SeAY7zRSYDlvh4rVShnGvJwa4/gX4BXccPLuDZdXUsQ7vct87DTBMK3oqfCe9kRs
	mogWSQ==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbukgn26-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Fri, 11 Dec 2026 09:27:47 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b41333cb47so738030a91.0
        for <iommu@lists.linux.dev>; Fri, 11 Dec 2026 01:27:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796981267; x=1797586067; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KndW1PI3t+PZwLEmxDUZovGnQP6gX084phiR/0zV8I0=;
        b=Xwo9zpwA7jYGA7vXfDbwlINPqmbB4UwJAwhGTCA57AYJUxxT9aKxBtaCKmaBT4PF/y
         8aaVDdKB2Yfg/iBkQ7mJe0tP/awuqVxnwQPPqBKr40C0qUoGnm+L+7TFM6aatCg2zYI5
         GURPhjjJ3ncDVyaMojWslXyzJwFr+K0LQbWiyxvrR7mLQBoeWzo+Ps0svlXEJMwpmljR
         LPB+w/Z8sYSXR9LE1Wy9O5AF2EWQuN5neaB0XmS0zvxKEFCTFp4Gb2bXB7EkwkqVJDDh
         WriRerumdAM1UlGxjGM9QsT360YiPRTaVQIitdzMzmycZ3sn8sNRluIrRAtW/Jvv9PfF
         3euQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796981267; x=1797586067;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:from:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KndW1PI3t+PZwLEmxDUZovGnQP6gX084phiR/0zV8I0=;
        b=vhdHjxPyCQc7OJ/wKKQquLanrupUThRyc+5gLo+/nGurODZA/LAvO6vXhblsRRlLoN
         WAGjR4EfphvDoUK/osthGFbsgT2Y0I73yc8g18sr3XyKQVWQTkH/SaeMcHcCmJiU+ET2
         Eg408UEf2iabO14G+38zLYttSoCjqa9fd9llnrJZR9ldvPtvdKq5y8l0Dez6U21Jzt8H
         6OUUr7eIvvhuRrlyG4+EKY2UlaoNHaqRsTU/KRzZnKjJqFBd+wDH5pu5IXU5mtClcUDQ
         PwRDPDaQYcZ8rOQtENyWte70KA9zTjHpsJpdXQy+0rKAkWYxeif+HL0XfPgpPg3N6ST5
         SfXA==
X-Gm-Message-State: AB4q+uGs/EbzQ/qbVO1P5DW7rbFnOImGQJ0QEqw+1A6EXojLPe91MQfz
	Aq0aVdR0GKBYIfx7O0DDqqhJBKka7sKNdGTnj2Ddcs5SWUy21BicJZY1P4TkM0a8t6iYD1VAFD8
	htDnihT59sByfRnQ7ePcAd6LuI4xldIBJORazZweXGiPtcXsdH7zCqSGxkQ==
X-Gm-Gg: AZFdTZddllN0P5dcfPIMoM1Q1/wJGwlmh1bJ6Gsg71zCXM/1umYP+CdQdNxYN+e3vpo
	h44VX1wQNg4xohvYFq4sIj7WJ+747liULvfZQX4BHBycMkGODhhMIaMASTx/Rb73W5wUzNcZ720
	pEGgQZ/dqIw4tMaoCpZYTdzblYmySy9kzvalpNSPsSgWSMRgRlWhUoBENYI7amNE+KBq1RDzIHm
	u9XUae9DYffMlwcB1fcyU6BRxk5EcLMSGIl/4i8nrJp608osYWW5hA6cBLfa7zqwsTfu3VXumuy
	SYUxy8puCNq7XNNQPXeodu2MkpoWANMIkM3pufxWG3E93Vi7lUK/7tpjSrnRRybshYPxtdnSm8n
	wJm8iwcpXNMNffq4Qa219u0Kzq/DzogsSQaBl75tHJtTBOGIJ8CCoY1+wzMZUNJNZ9pt25knNxM
	D3jA==
X-Received: by 2002:a17:90b:4d83:b0:3b5:d3fc:20ef with SMTP id 98e67ed59e1d1-3b8ba41fcf4mr1666318a91.6.1796981266834;
        Fri, 11 Dec 2026 01:27:46 -0800 (PST)
X-Received: by 2002:a17:90b:4d83:b0:3b5:d3fc:20ef with SMTP id 98e67ed59e1d1-3b8ba41fcf4mr1666293a91.6.1796981266291;
        Fri, 11 Dec 2026 01:27:46 -0800 (PST)
Received: from [10.218.18.30] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f24575b4sm1307346b3a.36.2026.12.11.01.27.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 01:27:45 -0800 (PST)
Message-ID: <a2eb7bb0-7e45-4492-8621-2ed7aba4177d@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 14:57:07 +0530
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
Subject: Re: [PATCH] amba: Fix driver_managed_dma check
From: Ketan Kishore <ketan.kishore@oss.qualcomm.com>
To: Robin Murphy <robin.murphy@arm.com>, joro@8bytes.org, will@kernel.org,
        Russell King <linux@armlinux.org.uk>, gregkh@linuxfoundation.org,
        rafael@kernel.org
Cc: iommu@lists.linux.dev, linux-kernel@vger.kernel.org,
        Will McVicker <willmcvicker@google.com>, driver-core@lists.linux.dev
References: <20250425133929.646493-1-robin.murphy@arm.com>
 <5798db8e-4c26-4208-ab65-16ff3ad4d446@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <5798db8e-4c26-4208-ab65-16ff3ad4d446@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: j67fU9OYQmN-PYlofKSLZUYROXIlIm8b
X-Proofpoint-ORIG-GUID: j67fU9OYQmN-PYlofKSLZUYROXIlIm8b
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDAzNyBTYWx0ZWRfX3dD+BbOcpqEU
 UKI+BbfGCCNx1iXgm3gxo9zdWwWBpn3yCyoT9PJPye9+I6mTtlHYV26IQ8i/yi7d860sj9gweg6
 MhWt3omjUaKREcrhWnwc0hxsKacTseuAfGFWR3EO87uPllQOuk/1kgAfQZgYublYpXlUHq5m1gE
 z9jWSwcmsZBpf5XHLdoXkK9hBXurr29fvrWgj5ZW3cSMix23EHlBKiDBx6zmTpy0u3iZDtg7WL1
 HXMiVCWs3PASKE5vAV5ee1D2Fzp76nDWx7q4xpQtKIzDQ8AZPp5EEIWM54udiUY/9x87ELAPTNu
 Tp4yy6zhfjs7RuOTRS9LOUG0SAfEAE5nBjXey1wsaOXOxlYbhl27pdqdvJ6/DN+zQFl6T0F8TYr
 cejMi0MC4sAt26HWwjvMW9JQkNmVaULzsr64djbIHjsQL6o+yB3S65lqWIzE9BSrIl4xMpdQJvX
 GIJwm7rL12JHSFhAwDg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDAzNyBTYWx0ZWRfX3jVdkgSQoTg0
 ztJVpGk+oxhoFbGA0rIHnvwDD5CTcg6TCHNmVbFnpTE0YwfyXCSYwZiivwjLEcvquEdc009KRsy
 hIgZJqDhqZEo3mmZ+9NUiNB6Ynwhth8=
X-Authority-Analysis: v=2.4 cv=BNgmP1QG c=1 sm=1 tr=0 ts=6b1bc213 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=NDX_3o54rcHsfE9-pOYA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 priorityscore=1501 adultscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110037



On 8/27/2026 3:43 PM, Ketan Kishore wrote:

> Hello Robin
> 
> We faced this issue with amba_dma_configure race internally as well:
> Call trace:
>    amba_dma_configure
>    __iommu_probe_device
>    probe_iommu_group
>    bus_for_each_dev
>    iommu_device_register
>    arm_smmu_device_probe
>    platform_probe
>    really_probe
>    __driver_probe_device
>    driver_probe_device
>    __device_attach_driver
>    bus_for_each_drv
>    __device_attach
>    device_initial_probe
>    bus_probe_device
>    deferred_probe_work_func
>    process_scheduled_works
>    worker_thread
>    kthread
>    ret_from_fork
> 
> We raised change for this based on already merged changes that fixed the 
> same TOCTOU race for the platform bus in
> commit 95deee37a123 ("platform: Fix race condition during DMA
> configure at IOMMU probe time") and for fsl-mc in commit 152f33ee30ee
> ("bus: fsl_mc: Fix driver_managed_dma check").
> Link: https://lore.kernel.org/all/20260825-iommu_races- 
> v2-1-49de6de71357@oss.qualcomm.com/
> 
> We later found this change you raised which was never merged.
> Can you please help to revive and take this change forward for merge.
Hello Robin

Can you please help check this or provide some insight on this.
We are able to reproduce this quite often on internal devices.
Would appreciate any comments or feedback in case any improvements
are needed for this patch.

Regards
Ketan

> 
> Reviewed-by: Ketan Kishore <ketan.kishore@oss.qualcomm.com>
> 
> Regards
> Ketan

