Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798015817;
	b=0vTt2NsofjG2Oy+2FNXlys8rB6q+AlPJRgWE/5ylb/zmBLnWXLv7/Im/ooo+h+p/KpJN
	 xiCsGKUCUA1c2gPFy4BhOOgvxp/eykPY0gV5Q0OE4hgMDAKUdWPqntUEBTbDNePU9Ozuf
	 DQf2F5EhA+WlFMzifvKaN7DZ+7tyLdE/49+NJX6do92iPd93g3qDYkQQxlYWhovNODC0s
	 wmyfIvfAhGzqLFk8rcXDzjd667tBo7mY/NhOPmNX7B8am8qH0GbErVuZPWm9moRDSOiq1
	 4PrkkgbGv1zgJrOQzaq6uKlH19JLH6Q6MVSPar3UnBkGgvD80onrc/lKGj86pz5RBkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798015817;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=TWkqfby7U4qSjCleiG97qll3a4LsESLoTWBvJJhGtIo=;
	b=yGLJ1XmWnLFD/pmjiil6qk+WeAPywjhVXys27+nWp8sjaCQlpNZ5PL5MeO2sZ19dJKwa
	 /hfh4Z7C1+hDleqkB3nDEMyUg0srjWuxLJjHtethIc6fxdXIhBYazQqBJ5H/dRfAbSMHy
	 XSuhTFPR5YDVonHIoGWvcz0yRBmfUuWktAjPRkFxKi52ta7pKd54t+0aFh0bK/vsx5PTa
	 uikeonJuyo30/M/RU4HBKA+HT3mjnWq61IOjyqy/HsFFET6jldwJj+vzoIgCXhK+U5l+g
	 7ZdL72OVohmTiEm+dnA5FWm59ldFn7Yt9/8g8sPn+4Wetsu4IckbFojrSXcVPbwY+Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GVKqwGIe;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c7CyEfli;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4B01606A333
	for <iommu@lists.linux.dev>; Wed, 23 Dec 2026 08:50:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4B01606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GVKqwGIe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=c7CyEfli
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN7pZGg872572
	for <iommu@lists.linux.dev>; Wed, 23 Dec 2026 08:50:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TWkqfby7U4qSjCleiG97qll3a4LsESLoTWBvJJhGtIo=; b=GVKqwGIeZIOrUg91
	GBooDWkRFZcVl0Qyp4SV0J2Lsork+i46iKw4gXTrkCTYjkVF//Rr8NH3O3SPMgei
	shrAyimu3FEPQ0iMsT1O/NrwU6IS/ntBPOX/asHN5yZjJ5Ss0f5wlK0inpMVxG1i
	V7ZWs/xbJ01kyQj2+0WlbFoPGAmek5082wsBF0Xvr2MF6npkRJtgAc6uZGiawsTA
	SSBiQAGmXJ3/OosDSoMEe+Q+mX9joHlFd74Wf49bQIE1QRrCamp/OkT4+SDuVTX3
	k3m/IXEuxU1W5ZnOxg2hlGZTcTvPQk+pOTOmiO4vIt9jniZcZ9LNdYe6YK+mSf0E
	5qfUJA==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqujj3cqp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Wed, 23 Dec 2026 08:50:15 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3bba05c1250so2303509a91.2
        for <iommu@lists.linux.dev>; Wed, 23 Dec 2026 00:50:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798015814; x=1798620614; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TWkqfby7U4qSjCleiG97qll3a4LsESLoTWBvJJhGtIo=;
        b=c7CyEflic63hJwZTw6ohnDYUMvh5+el+nkt5r5BZCk8HN2QYbyhUQjNN6icVbm/364
         ihitMFnYMkNb+oSNKk2MUTvhoPJpIcoqhFIZkd3pymnPvSThmmDRKYHCU7obC5eT5AqT
         J6dlT9oQ5fXMKV9BVFfoaDTUPpdNqCMFMfo4qvCvKJKD3ypIf5M1NJqih5xsihNsHStn
         hIlGXRaRi3H6DXblepGhl5o/lfMPqW5+eqZKhIwjZvEEj5t8o3Ed97hhQ04eNcwZnYYh
         xoJFgQyoDUad7LRpQXElerTO2bnweEOVpb+8Wg2WZK8yoRwP0DWgXzuj4rXoCvVfM9xR
         BxUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798015814; x=1798620614;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TWkqfby7U4qSjCleiG97qll3a4LsESLoTWBvJJhGtIo=;
        b=1LM083ysW6/ZzYSiZCGuIPNa/kv2jukpzcu07twjIZf74hxNOeWfun/LymSSziv3J3
         ZVk4P4uenadST7mvkoaOcQWRKDTuJ2VI2GJ64+GcuRJ+0BYJim3p91wShIKOaua+7sJ9
         rh0nxoHjyKzGg+mnZIGlzEFRSlsYSnkBQ33zdpWZglKRmC0XlZ03ijo+54qZZx8KKuoa
         +J0uif187Pogil3/yit0KGHRsFJGf5l5o3SDdsnwJitYfsJf++8Njec1OAPFDRxDmsgx
         hv0onAO5imxyd81oLfkVIsODRY6wy+ckINYDZGHxynZsglM//RM0W7eNG6OQ/m76CKUL
         msqw==
X-Gm-Message-State: AB4q+uGhbue1FqUCAK41ytJCMNpO2vEOA+Pev/m0GprKRb4Q5KX8rPv2
	dqPemtLpeL8jMQ8m/0qNA0Qu6W/1FjoJOYMWbd8LElHSh+ruN2v0/vyO1xyqgu4neLe/WaUzTeJ
	A2zM5ta4d1gEDoHdtRAD2exxFTMJDZaM0a48mMOtyE2icQ/pux6nv3oPxvg==
X-Gm-Gg: AZFdTZd7ICrQhxTJyS13ueSyQukNUd0vBuk5hMam8o/3iQcUjQzFBCgu8ZPVC5Wi/YP
	7kJK5zdvl92Y/B3yWHkN/J/Rd0ZI8qG/YAJgRfdqP29YrkyZh/+VYvrMkOti/LPoLsxpfnNPAT3
	SC3yHPUfbfO4Esf/ETFDn5BIvZ0B2oF0HLrl6242JsG9AM5tISkN+JSp0BQN9BypR9p3Xi/q5O0
	X/yNCXAl4kkkjOudNmDgexBBHtD4xTN0B3Z6yHpLIB9X0nVMrlFTpCtA06qn6xGxPx0Xy6DPd2o
	zotvk+uchyKDlfGp8qwGTGdSij1WsGLVHD/mSlyY8P+d1O7RLwgvYeiXQUhBNM3p2BQ5wCXMZC8
	gq85PwKs5isCe8r/3CERq2w5cv+ikrYEvCsMBQdRT1zPNtGs72VuXfTiWHqdyTvfOixTU+K40H4
	ERnxYJSmxS11UD095uHZNiuaPBN5U4VX9tOZXPxLid
X-Received: by 2002:a17:90b:1c86:b0:3ac:ffb8:183b with SMTP id 98e67ed59e1d1-3bbbb7e08cdmr4265902a91.51.1798015814536;
        Wed, 23 Dec 2026 00:50:14 -0800 (PST)
X-Received: by 2002:a17:90b:1c86:b0:3ac:ffb8:183b with SMTP id 98e67ed59e1d1-3bbbb7e08cdmr4265892a91.51.1798015814067;
        Wed, 23 Dec 2026 00:50:14 -0800 (PST)
Received: from [10.133.33.204] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd376a0c2sm5172258a91.13.2026.12.23.00.50.07
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 00:50:13 -0800 (PST)
Message-ID: <7dc137cb-7c17-4e6f-93b8-612a7343d9e1@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 16:50:06 +0800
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
Subject: Re: [PATCH v3 19/19] ARM: dts: qcom: msm8974: add the IOMMUs
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Alex Williamson <alex@shazbot.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Luca Weiss <luca.weiss@fairphone.com>
Cc: iommu@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org,
        =?UTF-8?Q?Micha=C5=82_Szczepaniak?=
 <m.szczepaniak.000@gmail.com>
References: <20261223-msm8974-iommu-upstream-v3-0-4a3c5e71e61f@oss.qualcomm.com>
 <20261223-msm8974-iommu-upstream-v3-19-4a3c5e71e61f@oss.qualcomm.com>
Content-Language: en-US
From: Yijie Yang <yijie.yang@oss.qualcomm.com>
In-Reply-To: <20261223-msm8974-iommu-upstream-v3-19-4a3c5e71e61f@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=O5OsLx9W c=1 sm=1 tr=0 ts=6b2b8b47 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=lmcUDJz8gdgzC2CIjksA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-GUID: LdhMWFL-vdaFCzcJCJs-c1n9cA5l7-57
X-Proofpoint-ORIG-GUID: LdhMWFL-vdaFCzcJCJs-c1n9cA5l7-57
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAzMiBTYWx0ZWRfX1QPAoqSk1fDl
 UL1ESkopcOUp+hVyfoCz56pnQV4NJcW9Gj0dpzjLkDXqOyFBPXKkcl1dTZPzTu3+Bo21fcDxkzh
 vart+nyYQCG1Iimmoa+HIFTU829W8fg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAzMiBTYWx0ZWRfXyB32aH/m78Qr
 p5aAYN4vhDwNtx2lswABJHDbMWj1BqjMyIorOyg6EW7Au31P5n4paJJ8IkUazvkN+lcM0lgbZga
 f1Gno/8Rfb/2ei366xk4ZhhSJ4GbUq85CPiSIGKvlmD+shjlo+Feo+nk8/oeoM9gMSMqcJXxNEI
 GPY70/Tvlk3JdyjaF3mv9WnHd145v4k9CzBU9WoDyqv8qQytovVgavpIav60Q16vqFkA9zTRwXq
 Wus5ZBqTY92eV6mEy9XDLhj8fqXI1cVvdHZdB146rRncnq1QrZiGWZi4tFsfAFfBZzleN9MjoxH
 35yq4VrVdyykoD/XyGmaIxF6oqbjav6Y2y5mrf6YOWm+9c4mv2XvU+2UIJrAvpW4sMFOwJZuMtk
 fWQrPdiMfw9i03ZDJwrL54jH5w/ElR19pSUUgZ8eey4YULx3HGt9MO2ES9pleBQ2qJWg8l5/4bb
 +r9tN37daBOHSK/Vudw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 phishscore=0 lowpriorityscore=0 bulkscore=0
 suspectscore=0 spamscore=0 malwarescore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230032



On 12/23/2026 8:17 AM, Dmitry Baryshkov wrote:
> Since the switch to DRM_GPUVM the drm/msm driver can't work without the
> IOMMU, breaking display and GPU support on MSM8974 (and MSM8226).
> 
> Describe the IOMMU instances and point the GPU and the MDP at theirs.
> The display and Venus IOMMUs are TZ-secured and follow the MSM8916
> qcom_iommu convention: ranges points at the context bank array
> (base + 0x8000) so that context node offsets equal the context bank
> indices. The GPU SMMU is OS-managed and is described as an arm-smmu
> instance.
> 
> Tested-by: Michał Szczepaniak <m.szczepaniak.000@gmail.com> # Motorola Moto X 2014 (MSM8974PRO-AC)
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---
>   arch/arm/boot/dts/qcom/qcom-msm8974.dtsi | 74 +++++++++++++++++++++++++++++++-
>   1 file changed, 73 insertions(+), 1 deletion(-)
> 
> diff --git a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi b/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
> index e405cf754c57..6b50782b22d6 100644
> --- a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
> +++ b/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi

[...]

>   
> +		gpu_iommu: iommu@fdb10000 {
> +			compatible = "qcom,msm8974-gpu-smmu", "arm,smmu-v1";
> +			reg = <0xfdb10000 0x10000>;
> +			#iommu-cells = <1>;
> +			#global-interrupts = <2>;
> +			/* context faults are signalled on context interrupt 1 only */
> +			interrupts = <GIC_SPI 229 IRQ_TYPE_LEVEL_HIGH>,
> +				     <GIC_SPI 231 IRQ_TYPE_LEVEL_HIGH>,
> +				     <GIC_SPI 241 IRQ_TYPE_LEVEL_HIGH>,
> +				     <GIC_SPI 241 IRQ_TYPE_LEVEL_HIGH>;

Context interrupt index 0 and 1 are both <GIC_SPI 241> here; shouldn't 
index 0 be SPI 240?

> +
> +			clocks = <&mmcc OXILICX_AHB_CLK>,
> +				 <&mmcc OXILICX_AXI_CLK>,
> +				 <&mmcc OXILI_GFX3D_CLK>;
> +			clock-names = "iface", "bus", "tbu";
> +			power-domains = <&mmcc OXILICX_GDSC>;
> +		};
> +
> +		venus_iommu: iommu@fdc84000 {
> +			compatible = "qcom,msm8974-venus-iommu";
> +			reg = <0xfdc84000 0x2600>;
> +			#address-cells = <1>;
> +			#size-cells = <1>;
> +			#iommu-cells = <1>;
> +			ranges = <0 0xfdc8c000 0x3000>;
> +
> +			clocks = <&mmcc VENUS0_AHB_CLK>,
> +				 <&mmcc VENUS0_AXI_CLK>,
> +				 <&mmcc VENUS0_VCODEC0_CLK>;
> +			clock-names = "iface", "bus", "tbu";
> +			power-domains = <&mmcc VENUS0_GDSC>;
> +			qcom,iommu-secure-id = <0>;
> +
> +			/* VENUS_NS */
> +			iommu-ctx@0 {
> +				compatible = "qcom,msm-iommu-v1-ns";
> +				reg = <0x0 0x1000>;
> +				interrupts = <GIC_SPI 42 IRQ_TYPE_LEVEL_HIGH>;
> +			};
> +
> +			/* VENUS_FW */
> +			iommu-ctx@2000 {
> +				compatible = "qcom,msm-iommu-v1-sec";
> +				reg = <0x2000 0x1000>;
> +				interrupts = <GIC_SPI 42 IRQ_TYPE_LEVEL_HIGH>;
> +			};
> +		};
> +
>   		sram@fdd00000 {
>   			compatible = "qcom,msm8974-ocmem";
>   			reg = <0xfdd00000 0x2000>,
> 

-- 
Best Regards,
Yijie

