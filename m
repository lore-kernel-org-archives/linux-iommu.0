Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797599824;
	b=14SiF8lLo17Z3v5RpSZbUoDBzdo/9iqtj/f2mu7Un1DTXaxmsAAxuGuvES6fyFRmA+mi
	 xobaAvAQiZ49VfgCOukQpxGA05XNzdJaCAISxHIT2fdgi/CF0/uSOgMzuuau2WxNM4k7d
	 ATEpx8f2/avPTq64+F3NhJN6/cq5sVPWaT20FoQhpkGb2mYNN+uARo3ln40KJKoINzhkK
	 raGZUwcdaab7t5YhVeT3k7ZMg2DuXjIXdR6Bo9hUbVEBzryatTuhyes0VAXk3mHBTqszS
	 ZE8QhlvV3iQO2L3+WHkRPkaZCXTX8tx85DEvZjjr32DQUBdmEzQoK8kkv2a1yT1vfqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797599824;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=bycG7Tj7suBvZp1gso/Ccxx6IK7jH7vZHuOhkIyxQqk=;
	b=ihRANblhvUCsyc7RJLTzWovdv6l/pI7uGmRF9jhkFUwNZF4unb/YPqM2eed90g8fy7Kh
	 5FYsVLIjL9gb7Nj1URg7xQeGrRXFeA1VBXwFl5bNanKhRIId/dFZOf9VzM+xwatvL0Q2S
	 cBV1YsRQY1FX07GvHS91n2pFEGZc5gXdNWvb7r7Wb/wOYdiXl6RTyFhFuZFPB7VWkj3I0
	 aXa6sPH3WU/cjD5MtP1pHLWGYACx4x98por1v85KtSeivlcMy2ceQv3N/N9XHt7PEDnCN
	 KVdRoV/3Vt7NP72rslX2J/1+QPtr6Ofv2YMykb92PwwUliRUWp/0prlhodXgU8ETJww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DW2E7Ufj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="a/x4Af/W";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4EE2606A332
	for <iommu@lists.linux.dev>; Fri, 18 Dec 2026 13:17:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4EE2606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DW2E7Ufj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=a/x4Af/W
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BICx42B3971973
	for <iommu@lists.linux.dev>; Fri, 18 Dec 2026 13:17:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bycG7Tj7suBvZp1gso/Ccxx6IK7jH7vZHuOhkIyxQqk=; b=DW2E7UfjW5Las4I/
	HTCUkvFr576TXAXD1cQ1bpwwg6uC4inM3wkrScM3fhofJscM9DU1wFFn2rwuv11h
	rs1v04pQBstgDAzHXU9mEvx6VFGO6sw8zc8FcAdIjnqjkW6/kEnpr84HTnLLTpL6
	7+V049q8DafDCvXkD4vOLFDMTQNKXGkNjcTPBeDwKPNmhmR6V3FqxihgxjS4bNMo
	KMWwsTCQkuzDG7R/zwJtJYvVCWW/8qviKUBuSoCKlPWmCykPPBpDoIf1EJZxgCuz
	ds2KpYAWa2lj5z3DzqP1TWiOBucgKn9glavMDAbBkiLWigU/f3/Dg2D3L3p7jq7v
	uOqV8Q==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn5ang258-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Fri, 18 Dec 2026 13:17:02 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5c9e0f047a6so133911e0c.3
        for <iommu@lists.linux.dev>; Fri, 18 Dec 2026 05:17:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797599822; x=1798204622; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bycG7Tj7suBvZp1gso/Ccxx6IK7jH7vZHuOhkIyxQqk=;
        b=a/x4Af/W9cwm4cwUL/KC/0mdv3A5DP75WgjXb++uJFutpEZOMWbjaneWdW75N2EEcC
         4QMO2XO6kulwLd4T0u3QF2sLfcgoFJbw/UHGfaoesS2Lrm5VRis5Xx4pZjwG3vIgrOqs
         8aAzc8E3aB4GsH92LQLRyJjVkao50XasnXSSnH9/rl7r92UtQJ1doxYcxfb2Nf4mZnbM
         gNbdFKjJtEj/BgVW6uvVrAzr89GMvluWZHc3odxRNX2XngJPZIsTSDL6jHBK1+Mj4Van
         U7vzToayrue5vTi+D02HPIyIWiuSDZayI0SnvDR9Sdwoy3GLF9+k/QBcMXGc2fXlPbdD
         N9kQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797599822; x=1798204622;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bycG7Tj7suBvZp1gso/Ccxx6IK7jH7vZHuOhkIyxQqk=;
        b=uR0y4pDexJ588Iq97WuIdDr5EzP2QLZ6TXiCYVZ1gUtnwsou4UHrFJEuhNbc2WhNUU
         mK8qglwGbk1mdTvLRIqxh5TssI66WBRB9uX7CsfU4LUsJ1c4sBJ8htUIj7nXvgERIJle
         ec4vYrJqGG+TU3GNU+tSBmrD5hBfaIqSC/IuXdcXwJztaXZTqfGKjTsAokPrWzmXuVtc
         lPL3KBD6ivmvphPdlCKvVtxe70nrc7C/SZ5scV4uoHJRA9fFGkQcdq6DgjxPzFA7NGQ4
         lYZTfpSqoJ0V/Rkb8t+b7+p5626BOMD/37Kd7caZXpIcoHEU/y0dNWSDeyzHc0KlSRSL
         fsuQ==
X-Forwarded-Encrypted: i=1; AL+hErGPwaOsmRr/J3e5VNq6gxXyBjnYVSqEI1xofj8rkcsogOyDYX2z9mWdCUeeMTizSpV7Yipwug==@lists.linux.dev
X-Gm-Message-State: AB4q+uFcgz7L6fxjRmYlQZCcS5ou8/1VNHYr+610Na1yHilpg1FqJD24
	7BIubOQBcx8NgvRcbY96GR+/Pka/YmeCAItOuvkFQp44g++4jGEDLBuEtjNR7Cx1acgk/3KDXDV
	yIo5faJj7iJvA8st5d3Nl0UtlosIGNgVP2f/aPXmxPDE9vUQ7vcSJL6+N8Q==
X-Gm-Gg: AZFdTZdiQGGWZ1WAV5KBGb91S5Ooldl6eTbBIcW1KA4jtgS8rCB7cnkyvsU2oKDycjb
	yIMIvYyQlEAT7UbBhsQgnz7UQkrIDvjjHmVP/VquvrPD+QT95Y2DgDdI2GdaUCeo+XtR7oQWYxB
	w+scY+bXbi7WzTZi/VQXWE6tpdRrEEH/IkfAg/D7fz2xwAbJy8IJmfWuwgChlzDFy6SngKy9GsD
	gEVPrWgIN14qbFWRAPUU5eNkMpXjCOeBIqU39wBdM62LLikVXs9sPekHcRz4U+FnsXA7cPmTqOu
	07MyD8nw8ERYwUvAGtoBf187nLG3d3EYK+yMsrt7xOCfJkPHksznMwoMtx0NoKcExM7oQ3n6iKl
	TGBAIvIaIVPjEFV9IdkjnSUnf+Ecw2F36LYy5CTxU2s7u2Be88p5yYBfoL1Jgy9vAp6DfXsJu36
	x5mcP8ZA==
X-Received: by 2002:a05:6122:e01a:20b0:5f1:cb96:9a1c with SMTP id 71dfb90a1353d-5f1cb969cd2mr633007e0c.2.1797599822077;
        Fri, 18 Dec 2026 05:17:02 -0800 (PST)
X-Received: by 2002:a05:6122:e01a:20b0:5f1:cb96:9a1c with SMTP id 71dfb90a1353d-5f1cb969cd2mr632942e0c.2.1797599821507;
        Fri, 18 Dec 2026 05:17:01 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ecefe1sm262393666b.54.2026.12.18.05.16.57
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 05:17:00 -0800 (PST)
Message-ID: <abb0f816-c827-4734-92d6-40fe7b28558b@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 14:16:56 +0100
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
Subject: Re: [PATCH v3 22/23] arm64: dts: qcom: Add initial Camano dtsi
To: Aditya Choudhury <mail@inferno0230.in>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
        Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Jassi Brar <jassisinghbrar@gmail.com>,
        Srinivas Kandagatla
 <srini@kernel.org>,
        Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>,
        Robert Marko <robimarko@gmail.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Wesley Cheng <quic_wcheng@quicinc.com>, Frank Li <Frank.Li@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Krzysztof Kozlowski
 <krzk@kernel.org>,
        Georgi Djakov <djakov@kernel.org>, Ulf Hansson <ulfh@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        linux-pm@vger.kernel.org, linux-crypto@vger.kernel.org,
        linux-usb@vger.kernel.org, dmaengine@vger.kernel.org,
        linux-mmc@vger.kernel.org
References: <20261218-sm7550-soc-id-v1-v3-0-33971f121835@inferno0230.in>
 <20261218-sm7550-soc-id-v1-v3-22-33971f121835@inferno0230.in>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261218-sm7550-soc-id-v1-v3-22-33971f121835@inferno0230.in>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Q4JHcI2a c=1 sm=1 tr=0 ts=6b25324e cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=qMWoSTNsDcoQiBdHuD8A:9 a=QEXdDO2ut3YA:10
 a=tNoRWFLymzeba-QzToBc:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MiBTYWx0ZWRfXz7SMl9kIAI5C
 M2X9BF3BkEqZn+df0pLTxba4o5cm0pY0PKVNhLJEexd9AUBtA+IqdxfPuVZ+ZiXTq7iqK7rGUXa
 QkHUipASIP6ToMSEHj1vr4s3Kk4jMqoEXGpnpcZdtoJYjRAAZ7ghWol8dIShQtEkHxtdssEmQzH
 DWPLJAdLmIAXoE6CwbkDF5s4wcN6iyqIlZeZYt4gDx6OWBB1eBuLnRbuVfpEeKHSnGR5KfqWQcO
 WcBuiNN1KuRK0EzRf/Z3QMTHCQP46hINfwvHVEy+VwHEacD0TR0H9suq9j2gFIOEN7SAEQ+vnn+
 fr0Fq+SUsYqYWPeuIkpQpiuNNfDGvO1smnNcSXa6qy06XM8UuLXuzmdul2JqlrjfZeZ0DjIDCYg
 AESQV06D9fDo7SnndV1fyoHNwCpYjAB4+3WO5jmAiOlbOKi4IVuSzKnKdmyDzdUBJdYdIkMbbNV
 aeb4RG0z/v/iCk4vNvQ==
X-Proofpoint-ORIG-GUID: kEQ87aKN_sL_e0qwDnvEjwUV-PPN-is4
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MiBTYWx0ZWRfXx6QZ7CXMHqwP
 UZrB1dOIMmV23h1OlV/aLl0Ml64/CuUVlS1LbKedFx8AgIahuxssY/o+ua/5w5Tx37H8/GLzpg2
 3xWkILq30o7rVu6XlF9XtRQj4E39xIQ=
X-Proofpoint-GUID: kEQ87aKN_sL_e0qwDnvEjwUV-PPN-is4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 suspectscore=0
 priorityscore=1501 malwarescore=0 phishscore=0 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180052

On 12/18/26 1:25 PM, Aditya Choudhury wrote:
> Add a devicetree description for the Camano SoC.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>
> ---

[...]

> +		tsens0: thermal-sensor@c271000 {
> +			compatible = "qcom,camano-tsens", "qcom,tsens-v2";
> +			reg = <0 0x0c271000 0 0x1000>,
> +			      <0 0x0c222000 0 0x1000>;
> +			interrupts = <GIC_SPI 506 IRQ_TYPE_LEVEL_HIGH 0>,
> +				     <GIC_SPI 640 IRQ_TYPE_LEVEL_HIGH 0>;

Sashiko suggests we should wire these up to the wakeup-capable
PDC interrupts: 26 for tsens0 uplow and 27 for tsens1 uplow

> +			interrupt-names = "uplow", "critical";
> +			#thermal-sensor-cells = <1>;
> +			#qcom,sensors = <16>;
> +		};
> +
> +		tsens1: thermal-sensor@c272000 {
> +			compatible = "qcom,camano-tsens", "qcom,tsens-v2";
> +			reg = <0 0x0c272000 0 0x1000>,
> +			      <0 0x0c223000 0 0x1000>;

Please use '0x0' instead of '0' for reg

With that:

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
