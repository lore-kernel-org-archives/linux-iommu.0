Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797328003;
	b=OOzIAOjumBIc9A4GjYNtPVaowNp2NWUshT0jUBgfI1LTvTIbqyjf+odtgQ/pOSA1bR6r
	 i8/YGvv6SgUlmotlJ2D+qHIlNOcp+7p59H+UxddYXi/LDlRtgI5/8LsOWbjTy7Awe/gaH
	 MdS/t9hRs5o+XP2qENWV+HtHC+LDD1oGXasqRsjrtVx5kQ6nDWftZrbjdC/fmtbibB4p5
	 75J48KIHFc25sjvHcMe2uLFAYN0cc6Vq1KyQBlue3ACoLsdXfTOAaPiSjWWPnC2usm6BE
	 2Ph3JIqpK2zGoKAfuzmyHz+D0GgaDUGQyjwP73IlbrBXcoJH3Fi8vsss8G8sNLA6f2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797328003;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=NYLPMywjHG7Pnk29hfmUFWGZ32hH1Itd8C8SKMac994=;
	b=PxYmLtmSwrG+m4ypuj5tKYqZVINHdntjqOsEPWyoU2V/FXGjRKouyctTVZ+l+TDnYkwT
	 ONeub5/LpBu3yHaqGSvG7RMkMWN0Ic3L38flRqEdUJYOFw4q+M3a7mTSmQT1+VqcoQhhD
	 6s+9WCdKPhep790LKLdnvm+lAdFbl54saFdfY6+TtJ8xEQa7CfLYmObyuECOxLrRvM1gT
	 h4ygAzM0LfrVo+AK2fSy/dTjt5cHB2/DE+Xq6+f9bHIprRTDP148zFy6PRbZEuDFx2naD
	 dm7rJ+VEXbn1s0RNR8aarQXkwvXd+HAhljK8zf38kb6ulRxfXlPJsJg2KuU5Dsfuolg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Rq7toguD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JrtNe6Qq;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5924F606A693
	for <iommu@lists.linux.dev>; Tue, 15 Dec 2026 09:46:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5924F606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Rq7toguD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JrtNe6Qq
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF6nLqI1749232
	for <iommu@lists.linux.dev>; Tue, 15 Dec 2026 09:46:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NYLPMywjHG7Pnk29hfmUFWGZ32hH1Itd8C8SKMac994=; b=Rq7toguDPtAOJZP1
	ZCaWu9uwOxQbRMJ2QPG9X1ORGxy4BDqz2K6M9jUrzBkozJ9yJai2/otiWzd+eCc6
	xd/Kw2MawyX1mGIT2pl+fsRa0mpCD7Y2N/GcqHVGDCWxey5xmaxKW8nnI8SFq4Pl
	pSrcvhNR3baRU7KN2VjuxE5q9e6Pb3leZ+dUjSGtypb2B5zCLkDEtMVbY2IxaGaW
	KetbOfB3HFyXYtv/xOT7wQkXD5+nCWedVE5t2cWj1XhOW9WUXwMZyTeN+NV6HCWH
	DFgSp2HS3bCVnKusoK/T1pODwfP+0/d1qv3VyblMsn5UlkFYkKWi4Ji3U0kPhcZI
	eEnOPg==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk0ma0stv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Tue, 15 Dec 2026 09:46:42 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-54e4ecd1b4cso1373651cf.0
        for <iommu@lists.linux.dev>; Tue, 15 Dec 2026 01:46:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797328002; x=1797932802; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NYLPMywjHG7Pnk29hfmUFWGZ32hH1Itd8C8SKMac994=;
        b=JrtNe6QqdWyS+BM4UJkWZ8hBQazmZBPFPxcoWWO2kfk0z2nX4j2x+jnehQmeryAwiE
         upy6euy+ZZYzo4wfOPkLcDLyephd8p9bXZCwNXbB6yRLOl9sNv5zRL8a2IbW159w1hGX
         SPgjEznYsZwAyM8fpcHvR9xpdRnUXrrSic63m6U7GDN+cQYZuX9MD6X3wQhtWDKNTLXQ
         5OVE7ovo4kKBb1eml4JmCoajTGWMmZPTy4/ANQgVjf+88TERCuga/83TnbuqmACHCcUg
         e/18kW5O7yXPjFTRlZ20IkDtPDVirMmxQTA7JWD1CaXE3BdV/NDDdawfUs5NygICzn7i
         GfMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797328002; x=1797932802;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NYLPMywjHG7Pnk29hfmUFWGZ32hH1Itd8C8SKMac994=;
        b=id43GnJ92HWKTd2GZyNB3CHqmfiyW5sEb2m3LwxdXLY6QAjzoHSCpI3fkUCxK3w9BX
         rqMHuEzPjqdvYCCW14NKt8HxmNk4yxV/hbqp4QXVQP/fYZ6hbGDAXKCJJTAO9aUy1oHK
         i1yva8lYAvq0I8CV5xZw3t6HI1RGZAo7BblIdevin/G29N89rBJ6c4stpjgkOFYy3cR4
         EphXgq1vz6L3/uSZ0QZ7leYBPQLjCikXxt1lnX/BGEVRYUusIawTYOMitXbKlt+GrZOB
         vdKSs1cy4kMgsZz5ZnsuTeJiSowSAXbaP288+r/olFPyKVxzZhFIGMWGLtbzQf280OZl
         GN2A==
X-Forwarded-Encrypted: i=1; AL+hErEpMZQGgpyUEjGoWcY8f/KQ7tq31+203x/fJlZStaKQbpEqRSf/9Vmh9naV80u6740UtREX3g==@lists.linux.dev
X-Gm-Message-State: APuU4Z/Y0Yenz/cFpoSBcqHgpQK9IZN65BWb84J2hXS9pWlX05MsiIMp
	2d2cWzYd/wNO7Fgy4oIO6XAlblqZ9qKWYXIPXVvsrBiEDNnN8/1yS2+mr1f9l2ojAZF3O4JPw9m
	kp3HcBwv5vXaSHO2XmRpCw6+8ETa+rwWgmjE/MaNOU5jAlTM1GBtyfR152A==
X-Gm-Gg: AZFdTZeZMIem82IwXbxbKm+pnMr8kk25fPe5aSFCacHC0UH5eudTbgeqmMr8Gk4Y5cq
	RLJkZe19EhKzE+GojFoYkJPmcZcM5/Ptayb4Ip8vdAH6SLCv0/L8r+c8STH7ZsJGnrDAIj0OnTn
	evCy4nMrpWRWmGVZ1OXPsGiy84T0+tiYljH9BbtXz6EKUP6tzgv+kYFWzPMgOfdj6d5QaPRq1G8
	YbDynaBqdm/G8SiJ2QNMYslTOI4Ib+bhzLZDoFYwVLiS6/7QDAvdg4y3hFM4AEILkRro6OKb+J/
	N8TjssaIOsuo7QPqhkZbaE3wEPhPSPnIw09x3tHYXB8zB6EOkb1oyz/FlLFBLafwFLJ442+y/HJ
	R7PDRnBlgZZ357vRg86hl+kmxD5E2pQSr9lXvHBQ4wih7hoVl0dVpqOo3/SD9xjWryM5Gvk4=
X-Received: by 2002:ac8:45d7:0:b0:54b:18a5:ce08 with SMTP id d75a77b69052e-5602fa29c80mr33053111cf.0.1797328001507;
        Tue, 15 Dec 2026 01:46:41 -0800 (PST)
X-Received: by 2002:ac8:45d7:0:b0:54b:18a5:ce08 with SMTP id d75a77b69052e-5602fa29c80mr33052501cf.0.1797328000894;
        Tue, 15 Dec 2026 01:46:40 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5657363e80sm39857966b.7.2026.12.15.01.46.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 01:46:40 -0800 (PST)
Message-ID: <3b40bb93-e3b6-407c-afcb-b6b12fa3773c@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:46:35 +0100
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzOCBTYWx0ZWRfX+OF9kexvPpj+
 7gnipLsNBNl7bpHyjUdd/OMgS1h7F0AIkLCehK/LPOi46bwYfwyjY7W5VZ9GO0YAph+Q/YXantT
 EagUwuNAp53f7gRkd6ZtUl4gfhZPvME=
X-Proofpoint-GUID: E7EdTuykFCQDze0CqDbg6uk1gYgZUjJB
X-Authority-Analysis: v=2.4 cv=Qu/LTlyd c=1 sm=1 tr=0 ts=6b210c82 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=OuZLqq7tAAAA:8 a=S0lA9zPEKkImxuqWPN4A:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22 a=AKGiAy9iJ-JzxKVHQNES:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzOCBTYWx0ZWRfX7puexcEL2Og2
 r+osvb15msabzFau5vt9tNmK1PXhfSmucqJ1s4XfVBW68+5OVV8L9VtMIFK4rrRP8awSdhsDsmN
 GNb2RKssX5qmbQJAOak1mdx6rZjEie5+oRLL4uZ5VpxM9gATqGe/3yZvedW6A/Vz6iC78du12oK
 8TAm9q/6ko8O4m1+oHZiOIo9rqHbQH0gwuBMjjxTl/DG11whw+kypRw/efJEe7wlTK3yIeDSTBO
 F6xDiVuehquDV+r4NXwR26GrG3hjzvHzZKm3FuYKlf5IGpuq+lAts6dpssiy1bRcxq7TOuHYMul
 ZHDyDupEOt1Eh16evZlHz7ul4yWaskpROkO9ekHYhANYpWWRz9k9unDZndeq0ODmQD8v9/NfeUH
 X0jSj3TQOyeZA1TLbWdkd/JwlJK/+mpwLyOFKl7lWI+2glzhGKC4BjPQfKipCJIJJWA1z32DOQ9
 1eE4jpqOexJP35iV93A==
X-Proofpoint-ORIG-GUID: E7EdTuykFCQDze0CqDbg6uk1gYgZUjJB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 suspectscore=0 malwarescore=0 priorityscore=1501
 adultscore=0 impostorscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150038

On 12/1/26 8:43 PM, Muzaffer Kadir via B4 Relay wrote:
> From: Muzaffer Kadir <muzafferkadir@mainlining.org>
> 
> Add initial support for MSM8952 SoC.
[...]

> +		usb_hs_phy: phy@6c000 {
> +			compatible = "qcom,usb-hs-28nm-femtophy";
> +			reg = <0x0006c000 0x200>;
> +			#phy-cells = <0>;
> +			clocks = <&xo_board>,

This should be the RPM XO

Konrad
