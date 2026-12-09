Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796825867;
	b=mqpBQHoUv4Raw/KkUFcSmHOYnztsreELn7/hJ8owQ5vaMBRD0ogRo94czZZYBrA/pAG3
	 19dXRWiwyZC/uauKH2f0ISd6F+pn20O7fFC6lrX3NSF7kxBzC18KBp91biRr55MutLpeX
	 9djZw4sThrWdrxQLh0dHMdl9wKMjiIOdCHNpb8BGSvpB8sU6G/f5cBsP1Y/NX2lKcM/2/
	 tAF/WCeXUGf9brNu2tWlxpBPU7NZkmq/2ig4JLKrD/fgSBU2Wg+3hwU2fQCyV5XXQch+C
	 fbxRNFWge5venALQhkimBSuuw4dAETZu7ubs6x0QqeI3RE5xNI/yPhNvV6wYG13z7Jw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825867;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=I0eaJqcY3ubCo/qYO0vy7/ScK6V+VTKfNWd0KrCBbSE=;
	b=kZfDxaJM0cUBVxZN1s3aAGWRrEgo9hHx+1gyEbK/VIofEucFjFSisiM/G7LIp+Sdfwez
	 R0nngRw7XXKNdXdTGH3sIr7KhOr7bXj9oQ3kyvxris1tR2KzzPZ5Nqd40aPmRPTHlIg6r
	 GztuUfbBfdbS8TcHB99jW0FWpXz5UEeTppJzKA/NeHwwL/62RY2+wqwxoVVgHxm55MNX7
	 ASXpz2bk3lW6WQH9ITsWMYz8Lf+eEAQ/wdrot32mQNxRLJdbcySvQxsRei53YL4Sb21N/
	 OISAh3eyP2JqM7VrbKwru7cYmKK/Ya6vPoOAXp/RZIVW9UyW8FK2ZUUFIBvOeViYe0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XreYaFUo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eRY88P18;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14282606A684
	for <iommu@lists.linux.dev>; Wed,  9 Dec 2026 14:17:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14282606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XreYaFUo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eRY88P18
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASlcL1101053
	for <iommu@lists.linux.dev>; Wed, 9 Dec 2026 14:17:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	I0eaJqcY3ubCo/qYO0vy7/ScK6V+VTKfNWd0KrCBbSE=; b=XreYaFUoZo2nTUE2
	X6CQhW3Na7l42QQBltiyUlmLJP1lsnfoJyHeGTmkgo4Aw6KPAyNZ5hjJY/cxyL4S
	zSWPo/tvl2DddmRInwBb2ELOTO3N+525GRjTthxlAYKDwm7FE0zu84IPa/VDrh2a
	KDoewPdrwY69BtX+d/vyCvew0WD7L5665nLBHfn32WDV9IvoApIPgSWjJPMV6pFu
	NJVwf9lgi/WakASlyW+lhq0vxyqAl9mw4+mQKyA76mN7nWR5hNqDN0cu6nRsHvi4
	4ke6vv3GWco2v3qR7k5AQy5BLLd+C+y2mbFJE6eeYA80KJJVTDJd00D6VKJMzeUc
	IVkH9w==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerh93tgw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Wed, 09 Dec 2026 14:17:44 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-949664eec1fso24300985a.0
        for <iommu@lists.linux.dev>; Wed, 09 Dec 2026 06:17:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796825864; x=1797430664; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I0eaJqcY3ubCo/qYO0vy7/ScK6V+VTKfNWd0KrCBbSE=;
        b=eRY88P18J+k1f2ZydflAs5mWCZ8bRzOA8UdDZyHyT5jwpTjIc+JD96Slv+dqUG/2rN
         VoJaAaJqHtrvW73D1/Wk1SoXSs1YdE/sRJp/X4lHfs8ftE4O0xEKoe3H/QP25pRUtP+s
         NSw9/KT9geUfIgWYzlKozfLJVJb9rRyH1vV0Ss6oXeuXKATgd6qnUwe9jjtZZKKNdnwt
         0eGHGmF/XydwNhjA1T0g0VWsntEjSwBt+4vPF1y/blPeKE2hZQEgJia/A3mNtzMUwWxg
         yIKadyqNgbobmGwjDafjK2djcnYXgJNtczhPmnO0G4FthrRwhwoREGyiiHQbcR+TmtUr
         rmbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796825864; x=1797430664;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I0eaJqcY3ubCo/qYO0vy7/ScK6V+VTKfNWd0KrCBbSE=;
        b=nC2tMAiXhFlxurGu6bm72yDVokYmfexxQbwyuv1eHaZ8ivYuwys4W1pjZGFoJeJXTf
         X1rNc3cidd+qaiYlrHcOyCu8DG+D2qTG+FH9BcvFfJlXAiXmef8qFyAPbyOi0vt6lo4d
         nQ8wFHnyhb9+kqRaeCa7Gn/ZjL8Lswste/BilNnS7n/9I4TKWvO8zJ0KGd1od0/jx3Rk
         8jvqEDj91QN/SQNClMeHjLbEfvf/PwmUrZkU/z4xCCnJT9BJdxjhICqV9nI2x1Wqk1or
         B7cLZ2LTRlSetTqDGgXQqjIU/z0DNKdBLDE68+tdhNgG3d+e11wWAQ7ERgo46DGO2dTU
         9lmg==
X-Forwarded-Encrypted: i=1; AL+hErEj1+KKgIU69PdG606Vfzq2/S+kHHpw1enwhklOelfuAkA0+pL0mZvsF7xX1fOU0DD19+OIzA==@lists.linux.dev
X-Gm-Message-State: APuU4Z8fuegXhISrAGnqajWYUMMGKdj7bARfIPCavlDp2LruqhgCzSdh
	CK0JolWLREtOVK4CSZRftnJ2fMtiek3B97K/s+MmDSo9794FipNwAKwc8vy1x0brT7vg5PjgwJF
	dC65sGt1cP022IO5jmTf+HtGOF0bCECZjQbcVnXeOu/XKDJh8I/v0N17e6Q==
X-Gm-Gg: AZFdTZeQykr8jdJkRKBOQ1L2LvG0Yi4scwM6MmH/BEIWpuRKHFwB/Qe7Yl7GYWo8A5e
	xP06XAQFb1ZHKRspMxvkICDu9jiyvlMXfWpSX44w+ZeohdrtfARxv/n23q5JiScnU5dJkwbpf3i
	LY9Bis2LGdTLXgy/LgYziqwdouDD1npnY9lukB65Cb9eYxKHxXfwAbBaijHEfgINSmcuY74Y1Ur
	Ofe2Nhrr+3CHAOJbeTiGUFmFqrpOFTc+RqEhYPI81J6Q2IDgWBDz2ZTqv1J23F7S1BN+OBE5gy5
	Ri+Oz7lVft4jkWF1ismK0ROEN5kV6DFhlh4UtDbpacm8CY0rBimzGwnKF5I3GuNRqzdjvntJ+Qm
	Q7eJXO5U7xr5TiFUYd+W/Wp7iFNFcdVT0t55XUIbh2rBnMMjUw4wo2ZctruyUsGYup/lCmQ==
X-Received: by 2002:a05:620a:a7d5:20b0:949:afe9:5539 with SMTP id af79cd13be357-94ac9346b2bmr213749785a.2.1796825863733;
        Wed, 09 Dec 2026 06:17:43 -0800 (PST)
X-Received: by 2002:a05:620a:a7d5:20b0:949:afe9:5539 with SMTP id af79cd13be357-94ac9346b2bmr213741085a.2.1796825863013;
        Wed, 09 Dec 2026 06:17:43 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be66643cb3sm753076a12.19.2026.12.09.06.17.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 06:17:42 -0800 (PST)
Message-ID: <c582ba72-ba2d-42ff-b490-14307bf7ef9b@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 15:17:37 +0100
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
Subject: Re: [PATCH v4 12/12] arm64: dts: qcom: Add Samsung Galaxy XR
To: Stanislav Aleksandrov <lightofmysoul@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Robert Marko <robimarko@gmail.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Thomas Gleixner <tglx@kernel.org>, Radu Rendec <radu@rendec.net>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Alim Akhtar <alim.akhtar@samsung.com>,
        Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>,
        Stanley Jhu <stanleyjhu@google.com>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Georgi Djakov <djakov@kernel.org>,
        Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
        Ulf Hansson <ulfh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        iommu@lists.linux.dev, linux-usb@vger.kernel.org,
        linux-phy@lists.infradead.org, linux-scsi@vger.kernel.org,
        linux-crypto@vger.kernel.org, linux-pm@vger.kernel.org
References: <20261130-halliday-dts-v4-0-8bd36ef89b74@gmail.com>
 <20261130-halliday-dts-v4-12-8bd36ef89b74@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261130-halliday-dts-v4-12-8bd36ef89b74@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=U5sHnuru c=1 sm=1 tr=0 ts=6b196308 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=G_JuVXCT-qYIM7piWUEA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1MyBTYWx0ZWRfX4qeaI8k4UqVX
 8Ih8FqZdPbX8XmlUGOaPkBCYDZANcvLwiIR014QGqqPb09AoQIc0zdWFn34ieun5AMJ4mrGjmxE
 ddVWWRT2so1iv3q+BzQNEYE4gfha8LVyqIiFX0YTDGLWGFsheWj5k10gPoVkcshUSmBq9LPT4v0
 wlAO/Z60fM/9bQGbqfSfHeMW3rpsc1lR6X6njlOLWBi5hWnHfLfWj4O/ThNZVSREOZACsD94H8Y
 3Ieq8cIhQ3KiY1jxTUTxmnPP+Pc9OlVMsFFNLyUV5MwYquiIRiHsrkvczUQvOxmBL3GqawqLRn1
 ddolV88FxZkFg22/r8GI7jtxLN0XwHN5dtr9D6DcmInA7M8v9DCuhiphVUE+26HploYdo/B2MPz
 PeDcgPczw+IoYkO7NkdtiGUT7OvV/xaX6aUp4MlKE50l3IT30tTOxQvGjVe1H/5KVFZ9q5iTgpF
 Ye9/b/fmBeI2h+65qCQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1MyBTYWx0ZWRfXza5pCCKxQqG5
 nKS6fdTXPY1y59OG3tMHkdCfZTj8Xovf6qQxGPqi8tON9wik/hUi9jfcaZhnt/uYi80V8pulpIR
 qzISQWtlmRMcrUN4Icr+MFfxHioN1SQ=
X-Proofpoint-ORIG-GUID: X86YZSrkuLQFp--LI5nSMDV3cH8Dhyh5
X-Proofpoint-GUID: X86YZSrkuLQFp--LI5nSMDV3cH8Dhyh5
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 suspectscore=0 bulkscore=0 malwarescore=0
 priorityscore=1501 impostorscore=0 adultscore=0 spamscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090053

On 11/30/26 2:46 PM, Stanislav Aleksandrov wrote:
> Add the device tree for the Samsung Galaxy XR headset, which is based on
> the Qualcomm Halliday SoC (SXR2250P).
> 
> Supported so far: the PMICs and their regulators, the power and volume
> down keys, USB in high-speed peripheral mode and UFS storage.
> 
> The vendor firmware has separate device trees for rev22 and rev25.
> They differ in hardware that is not described here yet: the display
> panels, their supplies and the DMIC drive strength. So the two .dts
> files only set the compatible for now, and the rest is in
> halliday-samsung-xrvst2.dtsi.
> 
> Tested on a headset with board id 24, which gets rev22. The rev25 one
> is not tested on hardware.
> 
> Signed-off-by: Stanislav Aleksandrov <lightofmysoul@gmail.com>
> ---
> +++ b/arch/arm64/boot/dts/qcom/halliday-samsung-xrvst2-rev22.dts
> @@ -0,0 +1,12 @@
> +// SPDX-License-Identifier: BSD-3-Clause
> +/*
> + * Copyright (c) 2026, Stanislav Aleksandrov <lightofmysoul@gmail.com>
> + */
> +
> +/dts-v1/;
> +
> +#include "halliday-samsung-xrvst2.dtsi"
> +
> +/ {
> +	compatible = "samsung,xrvst2-rev22", "samsung,xrvst2", "qcom,halliday";

In case you need to resend for other reasons, 'model' is usually
kept together with compatible in the ultimate .dts file, as a
convention. Perhaps sticking a "(rev 22)" at the end could be
useful, up to you

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
