Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413004;
	b=im9cTlGW6JH5TpXnD19lhfudxgBJPRc1Yi105pjFJj750VfIi5gd/rEEoyIAdjL6EM0g
	 vNukZ6g19vaL9GAH9QZgvOpXS+yvbHc9Q0NlUkCJRJItF5Iz+Mr5rAgmZQdT8PqyPWHDe
	 ILBpL+nNIPufxKPb9+BXo8morLKfflzxxcMdNOtqJUVm2nEUqZqCCaIntMKssE1l0PwEg
	 eT49YPr777ZRBAlcnZoYcWx3WDhN2qldTvdJubxBXgV9sH7ZWIo6Ax4/7ynha/pG7mat6
	 EkjK+yUlTyv56GKWItVNBGgFpGJF3taJ3QmlvlT1R5UdC1HtaX5O9d2wUEnU/wzIdqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413004;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bn482wI5NBwHitdaM37itVERqRS+qGRSonilUuDLGxI=;
	b=yBequMAAZVub5cVQCuWkPhqVbXNO+Qjw+t44jCBeuOHOV79WTYjYKzRifsCSUNonlp1w
	 W9El0DGHSnrhd827DTr2dymzd3vpQyfeWXSy6RBByo5JZ0i4gEx0RpOqthUoilDtDen6Z
	 U/RF+y4GrFvS3edLtp/IVkJJqfhTcNYhGGPaGeXucI0jN3+aDl0iASUisWJ2x1CScbuTf
	 YOg8gDe8YmEhfy/RjSZtvsFPkZN7dWnVk852UL2tQR+62me13xzyWCZxSJnnqg1t7xSQx
	 a7gyh7+owQ8CjeOYVHiW8CujZusHTIvKuSO/nxxSp/HkwgETUMkWsDA11YU84qWSnVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JIz6N6uW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CvgeSzkT;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A62A2606A322
	for <iommu@lists.linux.dev>; Wed, 16 Dec 2026 09:23:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A62A2606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JIz6N6uW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CvgeSzkT
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8BJvh3828071
	for <iommu@lists.linux.dev>; Wed, 16 Dec 2026 09:23:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bn482wI5NBwHitdaM37itVERqRS+qGRSonilUuDLGxI=; b=JIz6N6uW4cA7eqVD
	X7fgP9O4iTCzvvbSsKrhoktBXrLqh0sGk8BuDAeWegSg8hYRE96WW09lM1y593nr
	CC/o7cGsimKZffkDiYbA135Di5qVtSYb5X0rp5MscFhhngNAQciBLqJlK4NHGSZl
	67M5jg4Ni/pX7Tp7GiZ+aATkKwc3pbc6VragNp5c0ZXc10V8CRI1atffH9V1QJI6
	qLw8aceTYPkdxzdfdAIFVJhFJ8p3dgr11YZYHWPU1IphrYJICjAqQtjFt4FeWDF+
	yjCnUTP3JP31U756tJ9g85Qu0wP33QNH38a1kWkao3bVDZBNBLq+7BjibubjDFSn
	9zNrqg==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkb1f342h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Wed, 16 Dec 2026 09:23:22 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94b3ed724ecso33037085a.1
        for <iommu@lists.linux.dev>; Wed, 16 Dec 2026 01:23:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797413002; x=1798017802; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bn482wI5NBwHitdaM37itVERqRS+qGRSonilUuDLGxI=;
        b=CvgeSzkT1oLRWdOxQyeYVw0BDeHasXH2WNLxNGbhQQQc1OWiJs+gaPGKBcs75iV42J
         LusVfow3fpXWEaNZVd21KU+ePmTSq0szKcmc7Mafd7iKsacIGZWfeJ5bDRCDKnE7JARA
         wjjRAZU7G3x1zz9iZihXpgIp2zNNYLsNhEJX8N18xiCvQBBRNhi3w5oIOcqXrYAhFSGi
         rTbK74fI3W3KdUPlN7URxsVgFP1RvvQJku/tRxFWwfSXLE3uvhNx+NZpVJ+t/3ZGxdTH
         F2LDf5A1hdzEukBCAzcPkkltW3M2rVtFonl1Eh1QzX8PF/C89uHLi2FVo3UFBfcyHci6
         sqAQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797413002; x=1798017802;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bn482wI5NBwHitdaM37itVERqRS+qGRSonilUuDLGxI=;
        b=GeEX0zX/X2zduSsk/IprKsU9wyxY9RkGN4gHqzWgdC8RPxQrHBpFZCy4QOKA1bnV1h
         wRawLsURo96ZCID/7lkUUCz7S681dTT09pvLA9S1BZdUIhKWwtdUmeRAH+yeVRVFHe4u
         8l7unm2F38HNHIjHVaQRwdE3+y27uLnLpOLQXZ3MZzYM0tWmk1Cop5nhSTcGO/LSD/PO
         7UX1KrYDxHxkQ06WYF0IAshSeZ3ubDWRGBHzx6bvwPXRYTL4MeKCrt/lNzYJLJFWU+dB
         JdpGGFKi8uP4hEBtHo9dGgAhbNumJrOaS6R51VhlyUoDT9CbPS3aPAVTU9pVgsPrzIXh
         xXsw==
X-Forwarded-Encrypted: i=1; AL+hErH+TBQ7DYbmouHjYXYkwcGeSObGbzhyu4+OTJL49gHPzVivn2wqjIqS80FltjxP9wobYKs7vQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uGMuAF0/yFeYPFfi3IOJ/bUG6b+Dt+Ot3qVim3oWqpEUNeTt4Bi
	Z8cCznBzDhTXPSuAqeXL45oHcfDJ69qTEkaekuwb/gdnNkbkF+dP/SBtM9qmT0Sqe7fsmk5f91D
	bVYy8qQsdU5upehb5msJ/kD0e7la4bb5l8Tn1IsZHA3aK1NxkLQuxK2OFWg==
X-Gm-Gg: AZFdTZfgZyvlr6LpBbjCd6Ew5sp8MSNlgP0lLZJNRtiUsbEor/N2F83VcQPVAmTiI4i
	8AgaGOIuiwvtbiQEN0pN+byXIg3xwcXU0Ygrgdf7Ra4Jplf78VtQwpcPQwACJZmXfEARv2ZrUI9
	s5hLzHQLCZCqgeTTeMuL6Jkq1AGwN8l9DAPxMArF5AGUuv/2mdQ3z3TanmIQlgyLk03utj04tMv
	Ib4RjUh024n5gmBOA/DtgO3jTweQRdm6cPJBsfokr2BB1mUE69mNtEw8Ya/b67z8Zpcq3P2QPI/
	i2u3MrGKd2LNn0/JmMzFPkb4cX6ki6htbLEJ+3a//M+m8xgzMza/NKTImYGUGlMsbWy2h9XYene
	BaxWbTKoG7qqSqXfJQapO+3ig7q0TwkjDHh0c2Ou6DzmI8J1xX+dSbCqJw6eLQvCg4r6PsDj5kl
	0iDywBpA==
X-Received: by 2002:a05:620a:a7de:10b0:94a:e44a:b3f9 with SMTP id af79cd13be357-94d4898e352mr331073585a.3.1797413001611;
        Wed, 16 Dec 2026 01:23:21 -0800 (PST)
X-Received: by 2002:a05:620a:a7de:10b0:94a:e44a:b3f9 with SMTP id af79cd13be357-94d4898e352mr331070585a.3.1797413001053;
        Wed, 16 Dec 2026 01:23:21 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c803625fc5sm1699501a12.3.2026.12.16.01.23.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 01:23:20 -0800 (PST)
Message-ID: <8ca2cf12-82d6-4dd1-a426-f9ec29ae68f6@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 10:23:16 +0100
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
Subject: Re: [PATCH 00/12] iommu: qcom_iommu: implement support for instances
 on MSM8974
To: Luca Weiss <luca.weiss@fairphone.com>,
        =?UTF-8?Q?Micha=C5=82_Szczepaniak?= <m.szczepaniak.000@gmail.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org
References: <20260809-msm8974-iommu-upstream-v1-0-87f5cd492560@oss.qualcomm.com>
 <1a469aa9-e4c2-4d13-b544-104f4065a14a@gmail.com>
 <DNKL9N72PJ8H.1NHBYD5SQGLCA@fairphone.com>
 <DNKLFLCVV31F.12Q4E2JOYZZ07@fairphone.com>
 <DNM1AVCFG9V0.1LQ7HV18BSDOL@fairphone.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <DNM1AVCFG9V0.1LQ7HV18BSDOL@fairphone.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: 8H5Kc1rN3HZwy0cbzDSnAIeaUll1co0t
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzNyBTYWx0ZWRfX1Z11CDpEWcxF
 c/NqqLKsdJbuckWQPbqphTB9KLeYm42iXO+TfPjzZ4rSKv0vlxS7RUWGnqnJb81iWHJBq4XxWMM
 rn1gZnYGFEEXJDt+nIcrxYNZ5eTejdFEUCpjD2b7eh9j6a+xubPbsgCIFgUH8CSFfhhRYXeUDOL
 elNVHGyKeNPxcK2NWlbxXaUh1UibvSb1BZn4K7K/dfe/io2xWMxddhu83eRuJ7tpN5wfxaes6Vn
 nQdAt0OOCyZpJ8mhiIAN7SgW4bfCiLTTXDBEJ+pSn3XDBpcUOt0X0m0sEnaUiU5sO6YFk6cwhd6
 f6W3RQ6jvZw3pEc7jnpLu1x0eHsvCWNlOUpqEkLDKHt7EgNO5rxIs7xODetPpPhbFkxEdWqnPbI
 m4/lVtDrkFzPqC2F4gTAzVgIj7ZdkBLz3Ha/Zvc34Wt+KSTBQJh2fZsFcVqWfvEeww3fCf31CGi
 IDmyqbCpQrEyU0C7v1w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzNyBTYWx0ZWRfX6uvk7r4q025J
 sfN2gOmV8EtespxmkCnDmHwiU7Gcs3Z6XyEDdRhP1aJZteuTiwkyHkGpwA+zZACrSRn2BUU3kLa
 bfz3DTYpymnbE2oC5D5xHtBsMQLR1xs=
X-Authority-Analysis: v=2.4 cv=HvbjiETS c=1 sm=1 tr=0 ts=6b22588a cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EjmIwaLd5PXH7R5RTJIA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: 8H5Kc1rN3HZwy0cbzDSnAIeaUll1co0t
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 impostorscore=0 suspectscore=0 lowpriorityscore=0
 clxscore=1015 malwarescore=0 phishscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160037

On 12/16/26 10:03 AM, Luca Weiss wrote:
> On Mon Dec 14, 2026 at 5:24 PM CET, Luca Weiss wrote:
>> On Mon Dec 14, 2026 at 5:16 PM CET, Luca Weiss wrote:
>>> On Thu Oct 15, 2026 at 9:59 PM CEST, Michał Szczepaniak wrote:
>>>> On 09/08/2026 22:15, Dmitry Baryshkov wrote:
>>>>
>>>>> Qualcomm MSM8974 platform has five SMMU instances, used by display, GPU,
>>>>> Venus, VFE (camera) and JPEG encoder. Each of them follows ARM SMMU v1

[...]


>>> @Dmitry: I still need to try your suggestion... didn't have much time
>>> for this platform lately :(
>>
>> Quick self-update: tried with this diff that I made a while ago and it
>> works much much better! When starting up kmscube there's still a hang
>> but after it works.
> 
> So I tried a bit more now, just oxili_gdsc is not enough but ".flags =
> ALWAYS_ON," for oxilicx_gdsc (which also keeps oxili_gdsc on since
> that's the parent) is what's making it work (with that initial hang, but
> still)!
> 
> Dmitry, any clue what a proper fix would be?

oxilicx_gdsc powers the MMU. Downstream also takes the gx(/non-cx)
gdsc vote on that (also on a4xx, but not on a5xx onwards)

Konrad
