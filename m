Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797425193;
	b=zGZu67G9zb2MDEsjkQwkndu4lX9pCmSeBzZWOQJgJxz/EXr3kkcyllV7xGtgasBuvLof
	 SvJQGABguRS9ut5W92/SiccPhZd009mDXPwKyqsCXdWKB7oUgWBTMdyUyk0l+fmd70V7G
	 h09wj8hdsAAGRESdk+dRqWwmA4IxMI1qBTlzz0hAEZBScwm8kk/mGRbeNFSTZ1LjlTSG7
	 /BenJ7tdUGvs0kq3X+V4XSBz+iefJ/BW0Q5A1KTMvPUdu1Rxry+pvD2Z3mnPgqm7peFQU
	 LhEalzjzB4L7aReYBWJlpx2vb2VT/ObMAnCI6XSH0eGHTZ8OUiFrcdxwAVYUtYkKAgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797425193;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=S2F/rXbdS2cdxz+vbMmTC85P+0MnlVYg58TSRdZziFE=;
	b=pY7wGhcuv8Ou4FsXNJaQ/MoxJbWlN0lEieiuUlsTC3wFq9iQxN9NoVG6n5S77MZIeXho
	 +e9dvju8EbJmulp2pZW3TJJ7/PPJ6OzmW0w9Hir3VyAc8enCFoa7OlO/zDGdj0eYIPv9f
	 TR3g1+NXd4MUPVQS9TKCLDGpoN4R6jc0PaX2ZraPO6xZKZS3q1HyDBDnl8dOVW7y0eJ15
	 WWrX48DlqiI5YGZNqjjKJkZM1sxu74q3PHpI1dR8zyeMprLrrRd7pQHRhEFrd0Hd9gdB9
	 hjBmgT2xUAw6TJkfDsjsKKjvg3PnipoN4Ym+ZLjMSrXg9MS4IEwmH2h31oy5Mi7qUzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=M2BJgORB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eGlJzzI6;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11AED606A322
	for <iommu@lists.linux.dev>; Wed, 16 Dec 2026 12:46:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11AED606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=M2BJgORB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eGlJzzI6
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbEJk2331011
	for <iommu@lists.linux.dev>; Wed, 16 Dec 2026 12:46:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	S2F/rXbdS2cdxz+vbMmTC85P+0MnlVYg58TSRdZziFE=; b=M2BJgORBHEod1VfD
	JCvKpS642InM74oMdDq5QLRelyRmPJY5J04A+cKvz/hnui94/dIzFhzlcxdrLvpO
	Qn7Z6H0SPCbJDkK4W2fHftWbDrbEe0WOGDiO8hGYrDwmjC6K4fR+WFY+ftiN5cvF
	7GgwoZt3nYHNEoMKw3CTnAyjmHSchywdgp5lSuyqJloxsevkQyWa4dVNFWQA1h8S
	YyjJ0RyBvIdU8q+lnjxMQfv/Tr9JLI9ZA3nlJBM2P8Rrh6MSgQljW+cngqF3aoG+
	iAIaED2tOwNCqjzOGgZyVvA0rjt+zQ2Qz1HBRCRZTAAq031NsbBgj4Oy5ncvmHVa
	OTs7Lw==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbn53tm7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Wed, 16 Dec 2026 12:46:32 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5f1a4053a0eso87533e0c.1
        for <iommu@lists.linux.dev>; Wed, 16 Dec 2026 04:46:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797425191; x=1798029991; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=S2F/rXbdS2cdxz+vbMmTC85P+0MnlVYg58TSRdZziFE=;
        b=eGlJzzI64GxlvD9NuBd7XNBn7Geg4mGgY6azIzugFkRWaqd+XQMxIOsBOzsJm9TnOF
         Q6jFfAo8D/bTX2mvkk2ZRY6m3Oc8aGYXnEjefV7KAqYKiqBH5MbQVhWAbQFkYw3wRBeN
         a/IEY/Y5rfg79Wy3N5xuvkS2c4EmjBQM5lj8wv/i8l7u7uihMqlm/D1ssAFJ6QmNE8gi
         j8k+74lyaVCxTd+jMO/e3NwysdI+tPR/2yj+dI83jO7Nb30dFd6gJZ8nPcmMc7RSeSMD
         Mo0arn7euuNd6i0QTmO0Yuiu1TdkjV3cdxzccGyvJwGmR4gu6M9H9EgdwY8QnNgnIAke
         LPzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797425191; x=1798029991;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S2F/rXbdS2cdxz+vbMmTC85P+0MnlVYg58TSRdZziFE=;
        b=ajjUETI78vij1fKZpzb51bTwvuY0Sc2WRWWoNzCAsXlC+82ZXToVTGhYRsye4RmiCU
         vRHfwHxJr1RwoYg/fyIrOx/Y2iT6Mh9PlbDw/o2RmlEidGA4d16E8uuxfHImr0k0Ku31
         /P/Ug7q9w3jpkYp/MK+tP/DlSLGnlEeq1xadg1+6QU562qpbd2huiD1vOReVm6vN3eWZ
         0htJN30Aicj/JafWIdYzrYC5W5eSqZPNpDpO0AnFYgqbFa7Geg+yxeYinwnCxa02Jwcm
         d9SdO829Ix31NEo/9ruWvlgvfBBdWrEZcmkuiAjyIQ1cWtTA/mfOUoqDYefGhmVcWY4J
         qumw==
X-Forwarded-Encrypted: i=1; AL+hErGtFjbfmqmKXlUKv0TYFRraBrNNzB1kWqa+vKei/zSxA6jK731sbuW1jT+HUiyOy0m2FcC4tg==@lists.linux.dev
X-Gm-Message-State: AB4q+uFbfE6VoBxABAIQQeJrPc/Eba5rBo8SPSkbgkQneFJ3PgflQVz6
	5RPDw3KmWfiUqFPL21uF/sPRQVhnUDqKLY+G15Ki+Q2EOnWHUnmwNoMORkCBbbZtOmefiORCytj
	t4/11CVc+iIB4guCYw6lBthW6cuyykVXMzcnm+k5WsAGz7ieKmWTLGrfeLg==
X-Gm-Gg: AZFdTZe3g6Y/ANgpbYJz8E4TFrfRU5ObShaeiw2YhOFXcFd11JbVXnmL+p5a2l9EXYE
	B0B0pshLKrka/ow2W7sy0qAJVqFY+GH1y8Z0v8gTK8hdGbiGl6zB3/CKMEGFNft+EnHtvCoayY6
	XUKJgkvivgBnsN1KPRaJ0V3n/eXROgfhDrlAcyiR0LfDyjLUvBftyGbzGuiNLjDCggnsDaHzzrn
	H66W5JG9eB4e2QNWdugQKkjP3FObdwY0+97AdM9qDIuTRiJK44e3fXiqYIKoNPGnSpcqTuhiXLf
	l7sj/m0UQDHzhVDk1itVPGHGjWss4/QyFGZpdTw1nPzEInef4aPD7Tx4c+R+j5o6ZWiLsdRWW6l
	lcRl+r1PzotLQfh6TXNbEd8Uutkp+bxd9TAxPHBl3pBs4q1nSA/upiMOs+g/D/72+37TXy5klNN
	bUnJjxLw==
X-Received: by 2002:a05:6122:860d:b0:5cf:ad27:3a67 with SMTP id 71dfb90a1353d-5f1ab6ce068mr1491206e0c.5.1797425191173;
        Wed, 16 Dec 2026 04:46:31 -0800 (PST)
X-Received: by 2002:a05:6122:860d:b0:5cf:ad27:3a67 with SMTP id 71dfb90a1353d-5f1ab6ce068mr1491182e0c.5.1797425190700;
        Wed, 16 Dec 2026 04:46:30 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e90741sm76285866b.29.2026.12.16.04.46.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 04:46:29 -0800 (PST)
Message-ID: <71ba4285-5b03-4cb1-af69-842e500fdac9@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 13:46:27 +0100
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
Subject: Re: [PATCH 06/12] iommu: qcom_iommu: support non-TZ-managed instances
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Luca Weiss
 <luca.weiss@fairphone.com>, linux-arm-msm@vger.kernel.org,
        iommu@lists.linux.dev, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
References: <20260809-msm8974-iommu-upstream-v1-0-87f5cd492560@oss.qualcomm.com>
 <20260809-msm8974-iommu-upstream-v1-6-87f5cd492560@oss.qualcomm.com>
 <08bc7c0c-4e15-4e76-8ed0-34dbee36a6ce@oss.qualcomm.com>
 <a2fy6smhao73nr4od6wo443622ym5exlj6qp4nb6wdfzgx7nkb@35a3nyftkhur>
 <zxkhd3uytuswubndlqs6racplzss42ri22schi43moeyhi5y74@mlgaoepn54sl>
 <38d22867-839e-4f51-969b-9a208d0dcc63@oss.qualcomm.com>
 <CAO9ioeV9V1h=Lb0=C+5aHa2w8ZzuLvX8z66Qjg=-aJxS2N6qRQ@mail.gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <CAO9ioeV9V1h=Lb0=C+5aHa2w8ZzuLvX8z66Qjg=-aJxS2N6qRQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: mK3-QotUz_BuRzLCv4xgNqtw9V1RaBCw
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1MCBTYWx0ZWRfX7MNucCVMU6Pw
 xu9jkzmsfEvwHrQUCDq51LiCJNQjANkXIsyNq2PuOzjF5oX+Vkqn9VyQ1aehLxqB5Bf4t61pIQH
 gOGKFKIkLW8QnCTtQVCGxEolS/XhPN4=
X-Authority-Analysis: v=2.4 cv=YJsKWhGx c=1 sm=1 tr=0 ts=6b228828 cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=tmxNvHPr3OEICiotEFMA:9 a=QEXdDO2ut3YA:10
 a=tNoRWFLymzeba-QzToBc:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1MCBTYWx0ZWRfX4pi9cTtVDYVT
 sX2jNJl99aoHPctGPwxNJhouZo7mrIA2tS4qt/rOUpDlF7e+TTE8DV64iWdF9CqlZBRTqv2mh0Z
 O+HYjoQcxDrE8q1xejV3XLFnbVSOxejY+FwZQSV/poliNmFlSrVbESlR9zuyWCyxhL1cAa3XcDM
 uMoOaJXbXM/6rF3e56/90BHLiQA5PkFbl7KlEQS1+BKF4P+KdUS5Hc0KEF3VEUC0dltipqiH+Ws
 8II197sEpwTHJWrTf6WemWAFnLRG8lTX2v/cABV6wjJlYsBAgoSu0LubZhOQtwwPqXmuyCmkU61
 d/871omMoq2FuBamRjFFFCuZTMWd3DS8K8mcZylQ2XxFWZ7ZHnUvQ4fVFQx1uxDVsSG/39y+ywL
 pnEQ0AzI40vU8/rEhI0bfwQe6dT4UVdzc2rLg6sbx4JWUyIrl1KUfznRgS1ZJDBlbIjA0IkCO2y
 4DVeGO4IDptZPdHggYg==
X-Proofpoint-ORIG-GUID: mK3-QotUz_BuRzLCv4xgNqtw9V1RaBCw
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 suspectscore=0 malwarescore=0
 phishscore=0 bulkscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160050

On 12/16/26 12:28 PM, Dmitry Baryshkov wrote:
> On Wed, 16 Dec 2026 at 13:26, Konrad Dybcio
> <konrad.dybcio@oss.qualcomm.com> wrote:
>>
>> On 12/16/26 12:24 PM, Dmitry Baryshkov wrote:
>>> On Tue, Sep 08, 2026 at 04:27:52PM +0300, Dmitry Baryshkov wrote:
>>>> On Mon, Aug 17, 2026 at 01:40:43PM +0200, Konrad Dybcio wrote:
>>>>> On 8/9/26 10:15 PM, Dmitry Baryshkov wrote:
>>>>>> The GPU on MSM8974 has never been usable upstream because its IOMMU
>>>>>> cannot be driven: unlike the MSM8916-style instances this driver
>>>>>> supports, where the secure world owns the SMMU global register space
>>>>>> and the OS programs just the context banks after a restore_sec_cfg SCM
>>>>>> call, the MSM8974 GPU IOMMU is not managed by TZ at all. Nobody sets
>>>>>> up its stream mapping, so attaching a domain leaves every transaction
>>>>>> unmatched and the GPU faults on its first memory access. Verified on
>>>>>> the APQ8074 dragonboard: restore_sec_cfg is only accepted for the
>>>>>> secured instances, while the GPU instance exposes its ID registers to
>>>>>> the OS (IDR0 0x78034404 / IDR1 0x10000003).
>>>>>>
>>>>>> Add a non-secure programming mode, derived from the downstream
>>>>>> msm_iommu-v1.c driver. When qcom,iommu-secure-id is absent, reset and
>>>>>> program the global space at runtime resume instead of calling into TZ:
>>>>>> clear sACR/sCR2 and the global fault state, invalidate the TLB and all
>>>>>> SMRs, install the per-instance stream mapping (SMR/S2CR/CBAR, with the
>>>>>> downstream MEMATTR/NSCFG/VMID/IRPTNDX values) and enable the SMMU with
>>>>>> fault reporting enabled and stalling disabled (sCR0.STALLD, matching
>>>>>> the downstream terminate model). The stream ID map is per-instance
>>>>>> configuration data since it is not discoverable from the hardware; the
>>>>>> SMR index allocation keeps ASID == context bank index, which this
>>>>>> hardware requires (downstream msm-3.10 commit 4d92ea10aac3 ("iommu:
>>>>>> msm: Use CB index as ASID")). Also set CB_ACTLR to redirect cacheable
>>>>>> requests to the L2 slave port, as the downstream driver does for every
>>>>>> context on this IP generation - on MSM8916 TZ owns CB_ACTLR, so the
>>>>>> driver never needed to touch it before.
>>>>>
>>>>> At this point, would it make more sense to retrofit this atop
>>>>> arm-smmu-qcom.c given all of the differences vs 8916?
>>>>
>>>> I'll take a look.
>>>
>>> I gave it a try. The GPU SMMU works with the arm-smmu driver. The only
>>> concern is the VFE IOMMU, which can be either OS-managed or TZ-managed
>>> depending on the firmware. But, I guess, if we ever get to that point,
>>> we can let the board select the "hardware" compat string.
>>
>> Can you share some more details on the "either" point? Does that
>> depends on the SoC? Or maybe on revision?
> 
> 
> +               if (qcom_scm_get_feat_version(QCOM_SCM_FEAT_SEC_CAMERA,
> +                                             &version))
> +                       version = 0;
> +
> +               /* Old TZ does not manage this instance despite the sec-id */
> +               if (version < QCOM_IOMMU_SEC_CAMERA_MIN_VER)
> +                       qcom_iommu->non_secure = true;

I tracked it down in internal Gerrit. Dated around the end of 2014Q1,
well past the release of msm8974. I doubt it shipped on this platform
in practice.

Konrad
