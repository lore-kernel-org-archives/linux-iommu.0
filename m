Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797335890;
	b=cNsfR3KSj+ddhc4xx+lBom6QntaGXywDoXSjrP9qYnZ5Uwkl8Ra7BLHn3AUgE+qxG42F
	 +rQa6iZU06mhhWmz6HNbaBWnB0t6oOOz8tWNCCR6jvEW72E28Y5z8311tBBpCFtMcwJQG
	 Uvto7WnNClA+jPtNebiY5dFbuvm2MK8NyUtx5y+98s0bJSNLtfotPzu654116kzTq/tNY
	 le1MAR+XQkc4KgiW9WMob7ZzFwNGfnwWcEXCeN2Sb/yHLiS5ewDAJjhoY5/RTPvKwYdgH
	 P4zTHgITwfARf9pJYj9ooe5yD+Albh2Ch0veJdQ7VrmCTYABM/krj8bcQ+RV1X+mV8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335890;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zxMQPxaLN3xRtrROAQdusBD375YsMEoV/6Osbmcvbg0=;
	b=Bn3m6zTz1eQCQdgW1hMnfh8f4weSH/DjNfqowQM71bsV+hKoQ0l8PYVcTgf8im4J9nZ4
	 uh4AfQKdf4zFHJxFcELSLd4vNvU5pGqPIqkWp+zUXDk5ayyKlM1RXMY+DReQ/9/HMuIh7
	 eAoa7/88padw+uesPJ27IRvsqXOhP9GKLMktz9N3S3CZGsGJE2Xr2lanIT6345wAz+BOI
	 oPhP8Kpd/E+Lpqu2+t9HTIay59Yh2aUfd1/9i+U9Awi0xEGRarT3a7MsUPAXoar6zFgV3
	 vC3CPnEeUjBfVnEiL496ZXu+DinKaMZ3RkcQ3wfI5sgOM/0gfhVFMl4RmdhEu1h3AgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZuzikiOW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J0v8tQSo;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 925CF606A33B
	for <iommu@lists.linux.dev>; Tue, 15 Dec 2026 11:58:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 925CF606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZuzikiOW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J0v8tQSo
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF8eduX2932530
	for <iommu@lists.linux.dev>; Tue, 15 Dec 2026 11:58:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=zxMQPxaLN3xRtrROAQdusBD3
	75YsMEoV/6Osbmcvbg0=; b=ZuzikiOWEBNNg4gZsWbyDDJ7La9lPljnbye9/S1p
	W1of3V5tgo3ZBn+fE3YRe+FKCc+XcspG6hXlXoqks2hSqrOzalwa8MIVHyYUXsi2
	HJZK/5w77f5HEkZqlYTilC8Ukw4TnrlSKBzADOVmUGyueC/DM7+gnmQTXe0fjYwy
	eBJUpSCAXr16Efww9zE4tl34tEF16o+Uo1eMDyn7SK/IdWzptkCq7wssw6Q373xI
	IiN1UMSJzCErgF1sCqg/ySeewIFbFaboEH9Mu+EAgRogLkOzA3iWOsEieE8UDfI9
	dtYQCTPEXhGl49x1Ydef7kOi1iR8mJnGSTVJLD+OWIhgwA==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjwd5254t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Tue, 15 Dec 2026 11:58:08 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55e8d663d7aso12551171cf.0
        for <iommu@lists.linux.dev>; Tue, 15 Dec 2026 03:58:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797335888; x=1797940688; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zxMQPxaLN3xRtrROAQdusBD375YsMEoV/6Osbmcvbg0=;
        b=J0v8tQSowaDjEaD2FeBZeABaRXe5zrCyzSymytRu0Mnh91H135VePDv/djFx+Q8ViV
         VvW5XSNM+cAsjDtdKIUZYqyHnlKH3FtZorK/+oi3MqQfMO3v0A37GX/ciss3Yt1wzo3b
         37VnCYNtJiD+H2Akg1dvbH1aQkCioApor+cqs3Ky8BLwSjkzX7oy9Nl5jfXWiO5Hm4OH
         DDK0klmtKjcuZ2eM7X0u2HrCJxCSxdnkCfvaAtnJesaPlDtEo6LBPC7G7WyWmC+bhVYk
         Rp2F+dpLgx+jBjsuhbTu0ZgK8B01STrEAUSvdumqYBl38LK9cs30e+/Db+FAovUqnuaJ
         z7Ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797335888; x=1797940688;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zxMQPxaLN3xRtrROAQdusBD375YsMEoV/6Osbmcvbg0=;
        b=mzku/JmVwLLeppUMzhb57RAhkPXvnYJ8vy1pyO8dCu4UnZOoK+6FPs8mvz3ZwKPx69
         rb9sZFIIt89esh8bSt4fPluXo/isQHtM50AbvxSfWVpeDFd7N+fsr/UmDI5XwAK2aS2g
         kiGi/T9fq5+znp1RVt91HfliFXJcjWW8+/nm822Q2/hnvFBYm3YFZUSjBkw3ipG5pZAM
         XSeZH4awpwTi4fpz7r6IA3+0bygGgPuiWMSTh6dJpAatzCFvxaaZS2gIEPop7KMleDJr
         41jspZuGXt694k+QZ3uySalf69+Gm62tijrdAzmRqfPaXqTgZ3wMIrWIEXKzJaLSXvNU
         JxGA==
X-Forwarded-Encrypted: i=1; AL+hErFP/AoQXHb1cdohTTWwcfVyB8shmVLR8C9VGxlDIVzpiqSo4YLryUn7nXsQYGTdnvDcuqIWkQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uEgERRcH52QYfFAW2swTVJ0gFpNqWZbgDiEhI0xaFG3QldGQgAH
	3IWbSnw574ghAhD4upuKc53zvJ0PMlWsok4TAP2KOZU7j0Sd4b+5TOhDOBnpt5Yoqcv+2fBOzrT
	7x2GcPJDMtaOBsiD6uVI7IyCqtp99RyUhC2tYpLcaA04+mWRCDYG9mW26EA==
X-Gm-Gg: AZFdTZfTmjLpnYLFzU5GuiR0F1FICqLqPZop2KxYJ694FjIB3wCMWfARiSZVKPYeUSg
	YJQWPLQyHtjZlR+te3zk7d4OAW5MbgVMXgSzED5oZEojkHDuYUOA1OoqVGEhxCN07YFP55stGMq
	9ooX/Do0PtFoAZn/uCEzil71S35jNjKgNgYZkg3QJ9LnCdqKe7JgJmW+7F6Np8jFaTdVS2BXGQ1
	bFl48Qk6Gu4sbzuT/145n817nLUeIInVXHk6EV+Ur4CxL13JAyyW8SnYhmc/JKp3RJFXFFgYxL7
	4g4msrBIyheYkVKxanS4esjqEaEOs1H0v9H0NBysv1hzWYU7y/Pl0M29Nm4LbJUsyFMvfrz6abM
	Fkc+aHhe3tIO5ySV1amma1mH+94LKLU+qdLgzdnDQqoJg13WnE2QCYyGa9hup/rzz+2a/BNoQLA
	==
X-Received: by 2002:a05:622a:c86:b0:530:ea8c:1b6b with SMTP id d75a77b69052e-55eab4d1f0amr159503801cf.3.1797335887707;
        Tue, 15 Dec 2026 03:58:07 -0800 (PST)
X-Received: by 2002:a05:622a:c86:b0:530:ea8c:1b6b with SMTP id d75a77b69052e-55eab4d1f0amr159503061cf.3.1797335887092;
        Tue, 15 Dec 2026 03:58:07 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95ae5fe0esm3295644f8f.2.2026.12.15.03.58.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 03:58:06 -0800 (PST)
Date: Tue, 15 Dec 2026 13:58:03 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: muzafferkadir@mainlining.org
Cc: "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Jassi Brar <jassisinghbrar@gmail.com>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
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
        "Guilherme G. Piccoli" <gpiccoli@igalia.com>,
        David Heidelberg <david@ixit.cz>, phone-devel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-clk@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-remoteproc@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Subject: Re: [PATCH v9 8/8] arm64: dts: qcom: generalmobile-shamrock: new
 device
Message-ID: <sl5vcu5qbw5h3vouacwvi7fdcx4eeuz32h63zrmahppyetqokz@6z3htns6eu4a>
References: <20261201-msm8952-initial-support-v9-0-06eea7c97f69@mainlining.org>
 <20261201-msm8952-initial-support-v9-8-06eea7c97f69@mainlining.org>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201-msm8952-initial-support-v9-8-06eea7c97f69@mainlining.org>
X-Authority-Analysis: v=2.4 cv=I9Xw19gg c=1 sm=1 tr=0 ts=6b212b50 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=NCdQflJRAAAA:20 a=OuZLqq7tAAAA:8 a=EUspDBNiAAAA:8 a=gPgdecO3v_1KJYKv7AYA:9
 a=CjuIK1q_8ugA:10 a=kacYvNCVWA4VmyqE58fU:22 a=AKGiAy9iJ-JzxKVHQNES:22
 a=bA3UWDv6hWIuX7UZL3qL:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0NyBTYWx0ZWRfX6pK6cDz03qPA
 TemjdKyfOauYhRYy+HlSMApPDLSADR34tNtlBlFImM3m5bg7efGESJb83X92DdHopp7x44SoV5w
 s6QdeROK0smkBgwbXU/YDX3/WShC5s+T17SISBKCLLwhTtbjykdKfkNCW4+8rVIaYwRM5wlugM4
 zMzVug3chHhgNWQCZ3xI4+b7U0WoKPTAkT29Hro7hrIQSRmRbApAi6MNRVMsbqx2LCyXmTm9dJX
 X5cW4TeYyNmceU0gZShFmsZaoiRHTTrYSwJs0CAohcFPLCgTI3SIF3MLYUK/QS1jTcsa3wjpm17
 FnqmnisjEgFN5U4TI7j7wH4d0uqUyo6Vo51NhZr7ARkKX/Ef25ATGWiF06EvDRg0YOYA8twDGEX
 tsjJw21SYf07PyjPSBTB8l2y5o0pj/qIkxk1lUuOz0kv0UFCKdjPJKlSLkhzQOa5llnpl3OxpCr
 ojIlFwpAAU8LnVDD04w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0NyBTYWx0ZWRfXxSZRAEV+m+gG
 uRazHTzjNFN5V7Zlp5jESEfLCbOIZ6a6xlaei21q/xR78yAHYzQ6k3nU9zekGi5J22m2o3NXoaG
 haZUKJWMK9zVyQWUioN8mNIY+a7ttV8=
X-Proofpoint-ORIG-GUID: 6ydzAThIEgDZWeJ3xjf3yOwHkjuaVLBI
X-Proofpoint-GUID: 6ydzAThIEgDZWeJ3xjf3yOwHkjuaVLBI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 adultscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 priorityscore=1501 suspectscore=0 phishscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150047

On 26-12-01 22:43:50, Muzaffer Kadir via B4 Relay wrote:
> From: Muzaffer Kadir <muzafferkadir@mainlining.org>
> 
> Add General Mobile Shamrock (GM 5 Plus). Shamrock is designed
> similar to L9300. Downstream reference is [1].
> 
> [1] https://github.com/Asderdd/android_kernel_generalmobile_shamrock/blob/cm-14.1/arch/arm/boot/dts/qcom/msm8952-l9300.dtsi
> 
> Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> Signed-off-by: Muzaffer Kadir <muzafferkadir@mainlining.org>

I'd change the Subject line to something like:

arm64: dts: qcom: msm8952: Add General Mobile Shamrock
