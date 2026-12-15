Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797328022;
	b=zELcAaVj1CEwwehQdX16Zv1qxNBwASL2L3SJ6LZ7qq4Z+eMdp6tQjN6Jy6tHWQ1ZGSra
	 e4NIlZ+IOlj2tQ5BfynYDfFpjPveruKZ2UN5X8oY16guc9lKrJxmYSGeMhyFoOOIkL9uu
	 pPTEvq/G/pMxWZGmPEsXTnKA4dDqpKxWWJdggO8+jzT/D6r45k/vSprzhEZYBehDnThQF
	 QU5VlCF7uqGeuF5lkBrhYscv2sdim79aeGiBPjVsK4Xjvt0rjW6XT1b7hXYchk0wZzPme
	 ixsqNLJTaJyKrOBvl9Xe0VVJoLRKKjvm/7Kemk+qyvkm088naiEOZfmiacihiv6RI5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797328022;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Yj9gxiEfzx9KsL4L3cAAnzP5RHYIqh4ldYfBsDbq9kA=;
	b=Loae38WYh4RaXyGcRZJKmDYMZrhO88XgnpUpHYOrqTi5FYfxF4jH6s+mshf9l+BBgN2M
	 O4nGg6ljFaBGOwBQtKn6Tob02raMlWj7r+xTIu+PRegF4cxaCHaPng/51RQhUWfzzwCcm
	 p17GXyBOakSxLTJ4HtlnuAKb9n+24kc9AUEy6R3lWiMZ7avzqhexI/3AMgENiz0kRnn+/
	 IG/lS1UHremVQl7IGvY2USpDV4QYdi9E9a/0M91f30ZyZVyKh4SO2KzIuw8d+KL8qOvR5
	 6ajPems+5NkfXszVFl81IMmVFaY8XaktyK/hyq7m9rKj8GrqZjg0VDfrKRR8d0q5o7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MSRCJ0qy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NAxyxxrI;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7F82606A690
	for <iommu@lists.linux.dev>; Tue, 15 Dec 2026 09:47:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7F82606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MSRCJ0qy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NAxyxxrI
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF8tUq23215759
	for <iommu@lists.linux.dev>; Tue, 15 Dec 2026 09:47:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Yj9gxiEfzx9KsL4L3cAAnzP5RHYIqh4ldYfBsDbq9kA=; b=MSRCJ0qyZmPy+DSu
	oj5kpeENZGagHjPhDJAPPavRkU9TuMMz0KhaGRHHKgMjS01im7ZkzAxR2sE5K3rI
	n3HcPhpHMLqc2rTePGWmbT8IBSN88o2mvyolUp09mryfsa1jRw0GTEgWF0qnI+y6
	OloLpQVav6FMhFGwbGkNMbtZAIHV6EwbG8VBf4B5SV42xA8PZWj9vMeV8xVaeTcH
	ac+pg3Bywyup7soR4414IvWs47vbP13GXkFVF7C2v+qpc4XbPUvnqyUWB0DkaDto
	ywWaaMVSwSfldhG81dE1R9l9wTyrrRHB960yizDpWcIMpc/uvAVgvD6YBUwxXaTd
	MCyOPw==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr6gtjcr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Tue, 15 Dec 2026 09:47:01 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-54e4ecd1b4cso1374411cf.0
        for <iommu@lists.linux.dev>; Tue, 15 Dec 2026 01:47:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797328020; x=1797932820; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Yj9gxiEfzx9KsL4L3cAAnzP5RHYIqh4ldYfBsDbq9kA=;
        b=NAxyxxrIQGTtwY8DJPkjlt9ePs4ofqOEXNTzwadlp3VahiUMMbM6u+yQh9QWWahay0
         XLcjwttAEXmj/y4yb+GFLE3NZRZD0V7ZRi7BAaaziiHcuSvgOR1QnAgq3FWdKc44vtcE
         v1zl4dRhyk3rrowY0A+2Rn5i4AjnPaIXFUhck680x+tsQLEaMxtmwdEjhYW4gMf47dVr
         VqdFpb1fMofZSXtWggIG2yT5emOqfXQr4Fjl+yxCqPyCJiFbsGSnyBokkvKbdM48ItaU
         bEs2Qq7ceBurTM7n2WSHN4FlfCVrC0h81/i2YLMSQSPy/r3BBB92EurIc2ql3wrAb+DW
         iopQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797328020; x=1797932820;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Yj9gxiEfzx9KsL4L3cAAnzP5RHYIqh4ldYfBsDbq9kA=;
        b=UBbciQAgbQMZdna3XlLfeUCN9xy4TJ+OybHXgsFKFA0wk/igj2+faLyerhzk5uJwJc
         bxxfhx6qmgUCQB2lwfirElq3sJhx63E64sQhowA7oEoKiLuAwO6Un+bT0mfQAByewNRg
         74MdocE8MgypQpQqgDaMwmHBMl1bPrCst9+yXBWwqwxL20SKgGHjO6pEP4+xEQtGr78n
         CwteUO29svGLJmMXBk7f7GoA/PuNTF/W58SJZEm8Y2a55dytK4EE8LJhqT2OSDMhC02b
         Ain9dc0tbS4Xo/YgsgiAUwD8YDLaUywZcmw27+Jen9x5MYegeRn7uGZQJFiOMuyvh40q
         BVTw==
X-Forwarded-Encrypted: i=1; AL+hErEzt/me+tMc0WCY/G43hhE1UIABFUprnRtHaRRYUXXYBXSXBGv48dAL5/OZ32jH41rspCDJQA==@lists.linux.dev
X-Gm-Message-State: APuU4Z+7wIC8o7FSBYRKhYXKi9jDdN9MnfyFqRPVhmD3IuNCdY7Sr5sL
	yd0PsHzHgMa/MEDaqcGYwy2X7OtWXtdn5jZcf4fF13vboQ39BdD68XAnfhQWMCq/3w2ByUxX3sc
	jnRZACTxnMkfoQIXbnjt1Cp/8q3trQnGqUnLeCcQwVdq1cEmDVtpykoJE+Q==
X-Gm-Gg: AZFdTZfBIvCTMwonQzToby/4cNyhsUNldAMxo9VZOlIRD0eEjHX20emxe0z84iIktHD
	s5QjT4HObqnn2n3taOnmWdfSf+4pewStceKoZNgrjvBB001vB7fAB1WKRV5/VNDCtqMZ1peX4Ro
	RUsebB1wJOgtppk2+0shzw5pPfticX9rzjjU1L3WeoM8qBdpDOhiskw/84BN19V0YfkE+irlyLC
	2MCiqkFFVOnK3QiRNHVOZcag66l9RAr/hacQzGRnOdfV1CyusZgXbrfZzD6MZjN59W22Vta3zqz
	ZJbuxULknKARvjtC1urGK3Y999WBciflTus/AJBK2gOKxQZo3o9BWbegpp0rVMoutp5WWRJbkL3
	dcGZ6ODPb9qC9GjwKTejqR21O5wpDv8VpoVm+2Sz5PEWNgHUvbdwAyiqMwVfsqkxuKLeQuyo=
X-Received: by 2002:a05:622a:4d87:b0:54f:7ca7:1292 with SMTP id d75a77b69052e-5602ff82c0amr35945571cf.5.1797328020004;
        Tue, 15 Dec 2026 01:47:00 -0800 (PST)
X-Received: by 2002:a05:622a:4d87:b0:54f:7ca7:1292 with SMTP id d75a77b69052e-5602ff82c0amr35945071cf.5.1797328019478;
        Tue, 15 Dec 2026 01:46:59 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5657363e80sm39882566b.7.2026.12.15.01.46.54
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 01:46:58 -0800 (PST)
Message-ID: <b4d5a964-2f0a-4091-89bf-28b1b2287257@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:46:53 +0100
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
Subject: Re: [PATCH v9 7/8] arm64: dts: qcom: Add initial support for MSM8952
To: muzafferkadir@mainlining.org, "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Jassi Brar
 <jassisinghbrar@gmail.com>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov
 <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        Krishna Manikandan <quic_mkrishn@quicinc.com>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Kees Cook <kees@kernel.org>,
        Tony Luck <tony.luck@intel.com>,
        "Guilherme G. Piccoli" <gpiccoli@igalia.com>
Cc: David Heidelberg <david@ixit.cz>, phone-devel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-clk@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-remoteproc@vger.kernel.org
References: <20261201-msm8952-initial-support-v9-0-06eea7c97f69@mainlining.org>
 <20261201-msm8952-initial-support-v9-7-06eea7c97f69@mainlining.org>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-msm8952-initial-support-v9-7-06eea7c97f69@mainlining.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzOCBTYWx0ZWRfX8N7r128LIR1v
 Oq8q/+cPdJQreMMX4Db41OYlXvwabpuVjMk8GEhRNE8X3jMnc1yaUzlGgrdfSAZjvOlqGBEJ7C8
 VUqW2NvJYItR1TfnvOvW5t7dKWiaVH0=
X-Proofpoint-ORIG-GUID: iO7O2ctvH0siByYnA4100mUrRo1RzYVt
X-Authority-Analysis: v=2.4 cv=QsbLTlyd c=1 sm=1 tr=0 ts=6b210c95 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=OuZLqq7tAAAA:8 a=EUspDBNiAAAA:8 a=WdQf8cBVrmNyLlXc6-YA:9 a=QEXdDO2ut3YA:10
 a=TpgoBOgV9RAA:10 a=uxP6HrT_eTzRwkO_Te1X:22 a=AKGiAy9iJ-JzxKVHQNES:22
X-Proofpoint-GUID: iO7O2ctvH0siByYnA4100mUrRo1RzYVt
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzOCBTYWx0ZWRfX/VUYWfvEx98K
 YNzKqa/zyLPrDs2QbiOsfDdKlQtcXfln9nyBv5oJR5txZT/Pq6OW2hUrIpTTzUCXHihKr84yfO+
 yXdMX9J93OvfyogWAuBOMBmTS53XqgcTaTNX08aIg+w7okRspUny5sZwL4aiXt4GsinhcbV69kR
 ccVVSB5FStEyoapQjWialTKCi84A6eafnVUoThVTQFU7i+f40wmKKbKV4Vt50kRYhgxtyp0hQn2
 eL3z1iYp9dh1qZavbGMf1seopfqCuAw+UAnuxX65dFhc1mZ82jefxbIkyCNzH3UQqR9CnSr2L/m
 UHaL+f8mQD9AkUUgvK2uIZgBI6cxPmagnZC3fo3iMhWMojk6QIEhUPB1TXpC80tCftJr67+A+Qk
 fz+Lqv6wm83+GW4j+a93vvsbLSRabA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 phishscore=0 spamscore=0
 adultscore=0 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc=
 authcc= route=outbound adjust=0 reason=mlx scancount=1
 engine=8.22.0-2612040000 definitions=main-2612150038

On 12/1/26 8:43 PM, Muzaffer Kadir via B4 Relay wrote:
> From: Muzaffer Kadir <muzafferkadir@mainlining.org>
> 
> Add initial support for MSM8952 SoC.

With the other comments taken care of:

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
