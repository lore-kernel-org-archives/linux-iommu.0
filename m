Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414572;
	b=snpKWVueJAXFR2qaGsczDTFyyZOu7F9BKAOvjYPhuCAPAwxHE7kUFVv5HdEY061Gw7Sp
	 szrf1xDTg8CO78qNzR1htG+SrsE0OdKL6XsFJX4NU3tex4Q2Ne94cGICznvcT9WyLs4GP
	 emb7JVePdB1XLgcAUeHa58L6DKdfFTiEL1nd3byS+POluUm9OdeaXY9wMZ1YKAPXAmQ+3
	 chu8JOoihtpkLvW+LmCDoL9VsAUwYHo2w5A/3PUcuKhKYTIGkAlSKDZJQa30hn06iqcVe
	 Jsu3KieRcjNrNzJrwoNZ7vsvxA8C/al4z+zfDNE/r7W5Dg8ZwKF7WJMgs+gCd5Fk57Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414572;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=RxnWIjyx65599chmxDNC4IjX0fK2KKxZVNX4DVdHqN0=;
	b=dyfDo1sX/ufVNQ64kbYYoqwVn9RZJu5/z41Z9p8uutTsHQx3Qvr/EmILvC1dwezyQzMv
	 apU027E9L2cE+MIX7tUHu1qgovoBY4WWlECUTaGNfyTIWwzA5Va6c7aRf+6KG2c11okd0
	 4b2zXUh4SawvChG/ytCENjqAdbFm4BCF0R7sq1mRcCMe8HzpcLTg+8qOBzdbE4Do4zUcN
	 xaa7O4wIhd00H9IGWW/k33AYX/kk/2A29GAF9OYx8W7Kl2OSDyFw78Bmz0InIRiokA1aW
	 EC4dCHjzvVTFKG3aKFr4YmeoKGRcCiWkhbq2IbumDCQOhh4LYNDk9p9a+DGGNmktHbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TReiu6zx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KtgKFgcY;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64480606A329
	for <iommu@lists.linux.dev>; Wed, 16 Dec 2026 09:49:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64480606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TReiu6zx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KtgKFgcY
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8CtLm941567
	for <iommu@lists.linux.dev>; Wed, 16 Dec 2026 09:49:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RxnWIjyx65599chmxDNC4IjX0fK2KKxZVNX4DVdHqN0=; b=TReiu6zxbwu3HANm
	uJe3gnyIowJiotRUsGpzzCHAq86S0paAe8V1lEvVAEfUTCQ5m3IdYHktfH4TSBps
	KYB/kgmO5ofcMFybLgdHdXIpApNoNd3TtzXGH45wiAbcBm1rrkrfD5ZLPA95fOvN
	kxLWPAChPPuJFBesWlxE7W6yugwT+Cc6s4cx1qdTBsOefQRPtmxY6thg3GGjBNLT
	3BQ/Bw3xW5p2b77dk3cksccLB3IERFoICO1me0y7sH0DieSIlV5tYc9EoCekpdWc
	v2410YtAJ3PR47JxHgecfK/DPXXLreSnKEB7Y3+KBB4WMCON150HV3qfu0vqavHr
	JIcyuA==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbp5b02m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Wed, 16 Dec 2026 09:49:31 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55eafd730b4so3237981cf.3
        for <iommu@lists.linux.dev>; Wed, 16 Dec 2026 01:49:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797414570; x=1798019370; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RxnWIjyx65599chmxDNC4IjX0fK2KKxZVNX4DVdHqN0=;
        b=KtgKFgcYdvZRzmt32oI/BW7nrfl1aaFIaE/rDxBhSz3YIfivJHmEoDhcgSqbQl41y1
         I7Jie0roOeRxV+mvmvnYa3kxSMNNXIT4Widqx9oZ5jyuTQc9I8foWzfkz63JYocj8AZX
         +EhUOnEaE14LilgzbfXMHpJdXI2QvQ02Vj46IH+7/d2QzWVNi5SCn0aCJ6x4voZ6ptB1
         YshjstnF3q94/2IYYVQdmxf9k/dUieouSUzsrf7A5RgZ3sHGAkDN3Y040qDwE7qbBX49
         iPoshdCK2XaQlErsS/oJIVABWJqSNJ2jQE740YALa7BoQNghg6lu/bAiLgXMRBwk0xfw
         qmiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414570; x=1798019370;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RxnWIjyx65599chmxDNC4IjX0fK2KKxZVNX4DVdHqN0=;
        b=Mmbld7xM10tntdJM/T1N2pZxhZGMpZ6hxtEdNUiZ3QGb/kaNzTtCt7EhPdfBtzCwlD
         lkoVZ2sjBIIXsPi5mqiPNP0xRdAvcNHOlD35IbEH6eRnRvKmpgYXXKytjHyEAqnEzDhV
         a56raotI17Ld4HKwydpaTUCujepq5P7qodVCKP3kJwX/1gke/a7MBRAuqJGq09AWjZSn
         hJlYwfdN8KERGWlrdo4tk+ru0s0HTXjpqLlNOHDnqSAGETm3IoFGy71I0OnkxVuwyqZE
         14Mz7P2mShP9m+gU3KLKgc+UbAgREC0qz/w38v1FK9uKHXrE3IMtVRCrnzEZ+jZWsAgK
         OW5g==
X-Forwarded-Encrypted: i=1; AL+hErFB2PACaHAOTl09q746xVqo1ZMKxw7uTUTigBdMPBwNk2ztGb+XOule32XcWvpaW8mcyzkI1Q==@lists.linux.dev
X-Gm-Message-State: AB4q+uFwnIKwcByv/3SbYp263qfTnKfy+hDsoDfo7YkkqvIDbLhBKDNo
	o2GduG8XQ304iCDvU3nWScEC9tI9W43/VJ1yP2GByKOqivWg82j5gl3iFFSgrxSdZKz1nYcVSUu
	ZRPj2QLDGu4BjuwKyDP8fU5V/YPQvJTLuAqN0J5iJ67bzUrws4eCCEBv3jQ==
X-Gm-Gg: AZFdTZdzGFI4bMAiFuh8f6N3ueRKBXarOtp7rFfyzTG7eMvpwJtvA2a74VIhxxqYtsy
	0uPPESW7Yp8dZFoU/nL4qS9oHIbl//2kbFnyMN0nUQEszkWA5G1ZdUa7hIHRmLn8gYZ2FH+A+jG
	3lix186TvRRyQZEZCVbet3WpG83O4u/mCYl+tC0ApmM5I6T0lqRSTyCuenS4RruOQk4JlVnkL0A
	uoviqqMsdbHoN8kg6zxhm8dJAD6JZp4knIRq1FHrnjo0HbT2igyEX1rdbinSsKyTZjT/MfLAvsn
	hk2zN4CjIju3MQllRmrWJ0u7dxiEsu2guI0/AZas8Kelg33Z2r+oQnGTQ5WlwrJ/44TLSpzNJjt
	qISNEB4JNmT734XEZIp6soyYQXz0xQPIiPZwAc9ygSz5vHWOxEfMCvFGzaTigXNzVGHTOVqeslM
	g3b8UA/A==
X-Received: by 2002:a05:622a:5c1a:b0:560:370d:1426 with SMTP id d75a77b69052e-5603dd99193mr53548851cf.3.1797414570013;
        Wed, 16 Dec 2026 01:49:30 -0800 (PST)
X-Received: by 2002:a05:622a:5c1a:b0:560:370d:1426 with SMTP id d75a77b69052e-5603dd99193mr53548401cf.3.1797414569506;
        Wed, 16 Dec 2026 01:49:29 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670eb4ca1sm62425066b.47.2026.12.16.01.49.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 01:49:28 -0800 (PST)
Message-ID: <ef475eaf-7ee9-417f-85e9-902aa7f60c3a@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 10:49:26 +0100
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
 <8ca2cf12-82d6-4dd1-a426-f9ec29ae68f6@oss.qualcomm.com>
 <DNM1Y8O2Z2UN.2WPZMZ2YEWZP3@fairphone.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <DNM1Y8O2Z2UN.2WPZMZ2YEWZP3@fairphone.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzOCBTYWx0ZWRfX6nLiF9UR0Z7j
 0ik4lG3qWICFrFC+XuxeB0un9h4fLtq2j6yGz8jcJRJuHlZlr5omGQT+30ltc6x4YbZAuz0Dt1d
 LRgeEL+Fhhp/6nhNsmezM+DbOsUAvPI=
X-Proofpoint-GUID: -JV_XNB2uH5vLSMR38I0QE74IIbPC28D
X-Proofpoint-ORIG-GUID: -JV_XNB2uH5vLSMR38I0QE74IIbPC28D
X-Authority-Analysis: v=2.4 cv=PddqFShd c=1 sm=1 tr=0 ts=6b225eab cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=gD8edJ-M6nVBg6rRyhQA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzOCBTYWx0ZWRfX6gerZZxJE9Wi
 5n2KJye8LEDa3rIkpQGPpBKDWl13aFVfb2GdXNHmdOOS/WLgRv1pXiVZm4dXGy8AjwLCmZ4WPnb
 mD4B6EFzAdVeTrlmyFnVkHmWVdZIi3qZy6Gew088T1tOjjGOFzGEti+hH9lipGo372ed2qHUaK9
 Ax9FXhi8/OlOlAHQQM9BZdKRydNZ4yRjEeyhuiKqPmgKe+zoP7IZngQNWWFxKKUA3ZkVa/U/jYR
 GPhvB6GqazgRaEL9LPVOZv0IwQduHhlbABM1RRhdfnwYjO7MA27+OBg6kBhVCcLqBjullZUFhS1
 pBAAsYeZqQlRHtGbMwyGBKQa43gPciw52nhO7c8Y9pJluUeQKuxtdfVrb0ZNIZ5qMddnmzlndZH
 qsApK2ooF0smNSOmayGuu0ZzyNHeiYostZI5C7N9Z3LOqS+CLcqoU5Fph5eM3hlH1/ycbhO2yTS
 56FIZ7WqyOs9gce6PkA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 bulkscore=0 suspectscore=0
 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160038

On 12/16/26 10:33 AM, Luca Weiss wrote:
> Hi Konrad,
> 
> On Wed Dec 16, 2026 at 10:23 AM CET, Konrad Dybcio wrote:
>> On 12/16/26 10:03 AM, Luca Weiss wrote:
>>> On Mon Dec 14, 2026 at 5:24 PM CET, Luca Weiss wrote:
>>>> On Mon Dec 14, 2026 at 5:16 PM CET, Luca Weiss wrote:
>>>>> On Thu Oct 15, 2026 at 9:59 PM CEST, Michał Szczepaniak wrote:
>>>>>> On 09/08/2026 22:15, Dmitry Baryshkov wrote:
>>>>>>
>>>>>>> Qualcomm MSM8974 platform has five SMMU instances, used by display, GPU,
>>>>>>> Venus, VFE (camera) and JPEG encoder. Each of them follows ARM SMMU v1
>>
>> [...]
>>
>>
>>>>> @Dmitry: I still need to try your suggestion... didn't have much time
>>>>> for this platform lately :(
>>>>
>>>> Quick self-update: tried with this diff that I made a while ago and it
>>>> works much much better! When starting up kmscube there's still a hang
>>>> but after it works.
>>>
>>> So I tried a bit more now, just oxili_gdsc is not enough but ".flags =
>>> ALWAYS_ON," for oxilicx_gdsc (which also keeps oxili_gdsc on since
>>> that's the parent) is what's making it work (with that initial hang, but
>>> still)!
>>>
>>> Dmitry, any clue what a proper fix would be?
>>
>> oxilicx_gdsc powers the MMU. Downstream also takes the gx(/non-cx)
>> gdsc vote on that (also on a4xx, but not on a5xx onwards)
> 
> gpu_iommu already has "power-domains = <&mmcc OXILICX_GDSC>;" in
> Dmitry's patches, so it should already be on when required.
> 
> And oxilicx has set the parent to oxili(gx), so that one should also be
> on then.
> 
> Then I'm thinking about gdsc flags but I don't see any reference in
> downstream to any flag that should be different. I think I've seen
> patches for various SoCs to change PWRSTS_OFF_ON to some other one. Not
> sure...

Can you enable pm tracing? Maybe something silently drops the vote
when it shouldn't be..

Konrad
