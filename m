Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797327983;
	b=zPS8UmR4bkWOeRS+/Y32LQQOZoSyvZpG0lUZ5h4KH4kO16p5YaYIl7ScsyD0Egp/CoRc
	 XRJ91tLR6sMJ9N19l3xz1CZOt2HX9fKe7/PfpV4QRIqc7szmQ8BQx9jBo7RaWQDKZWUdK
	 QqKiCAqyUaE01tqnE5OOm4006wFXgKNde5lFhhD6YUoP7UwEsWLuooiBm0UYoWYBfvVvN
	 0EdaFKFHjnkgNsAvqzZAH0TF3lwqb/QwtmnCPG5wAHzyMt2XAQb3s0UYdqKdO3bBsxwov
	 +eJWMo7ij1AeYTaxyxRSxM9NEJZvX3QFkdsYNuXdj1TNUbOPqlZbVedWRYZDnMqob4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797327983;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KZjEcKzZfx/0k5PwVraP0levVCp4QYYQbMT27XjvmWA=;
	b=Zln0z/ykvDkis9CiM9yjTEzRvqiDiY1kNfZZwJLtDngpmxD9wTzJdHVSihTciPW2P+57
	 BsAfIN0yRmagBMmSbZGgCKYue1uamGOiuhE7fPzUWlzWm0j9X2hpq0pH2jJD/Wh5jEMgh
	 e6RHDFONXenOcFxVjdKM0Tm1yyuJj7t3ATRItAUGDSBAHkHNwyE4L6fzhUdH1kT3ujos/
	 3e6OXoPTVRKUCa5u/h1zQJwGXxym5jCCZm3BEGUyA5JS6P7O/5fby5cQsDQMPIGhcPSC6
	 J7pY8Qj3j9ueR2uOITpEkzwpZnq1ry+86cmZIdBxyp4b/8fMZaIOEIcM+B9EpuVoh8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IV+ra+lX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YBT1NYfw;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B29A6606A322
	for <iommu@lists.linux.dev>; Tue, 15 Dec 2026 09:46:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B29A6606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IV+ra+lX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YBT1NYfw
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF950eR2170439
	for <iommu@lists.linux.dev>; Tue, 15 Dec 2026 09:46:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	KZjEcKzZfx/0k5PwVraP0levVCp4QYYQbMT27XjvmWA=; b=IV+ra+lX/dZqIsFH
	PXL1MpGpHUByZWEy0UZXK2joTrlC70FRJhrmGs6TgXFXvsWx5kQkkUqdMBgnTA9V
	ZlfolBUkOAe/4wHkZATXSfNkhWLt1j5ZsIidXhAIC4ZwByh1m/cj/27rks2Z9TDA
	87OXm5fy+HwAxdGQMc0JVWvI71LhEPJFvJCuSmzP6lhRT1bmA1DLX3hYaxFgSY3x
	MS0UnMmcv0QxhHj6yeaf/7cAJWbaYDzbNXEfzr33xI9n+ufGcuAjFZZ2JGRbekOh
	MYKe3BEzOH+F42TFxVJOAVT/d+fXnDCVIUFuGvHmAiM1Z2R3lfcbPUI6dezFTh2P
	wMxdjg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjvja9mdb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Tue, 15 Dec 2026 09:46:21 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94b036d5778so17387885a.2
        for <iommu@lists.linux.dev>; Tue, 15 Dec 2026 01:46:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797327981; x=1797932781; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KZjEcKzZfx/0k5PwVraP0levVCp4QYYQbMT27XjvmWA=;
        b=YBT1NYfwyGihmmSzSNAzsMjB8uAXLPCRSKG+uDNJvlgf1gCBH06TZA+DJxTNAWYy3E
         OF2+jA3Om7vT1vGG3NbTi8to34hosHM90ejCHlptHOMIWQUcaYyCFT07XrlOMCaCO5C3
         G33VvAXyLUikpXHa6s0qIatzYQOJ6TMLyE6sEbps+EE305ZLEHQKgzB/j4YebU2SnIGM
         EUzoM9AQ4YkXnfzPodGMvx7HVhVnJh8fpM6Ik1KlAI6dUmpWgYSft9UY+BONEeui4r1f
         7lOctLauxGTDerb72/n9zMBVOPEGFS9SqY8Zn0bPJux4j7Gn9hSt8VxH+lF5F7CJb+AY
         UlrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797327981; x=1797932781;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KZjEcKzZfx/0k5PwVraP0levVCp4QYYQbMT27XjvmWA=;
        b=k0thYN7QWkesYi3O/ioWZr4jHp4F2BjTJ+DBYQ+ZqOrIBRRmaxSG/it0RJ/65Phyqa
         k0KR2Z+rxW0sgOMDlJXeau31fQf6xl7QYM6eBz3V24qPxfVBLSIgOWRIz8dmcwv6tX56
         nCU3yKmYW4nnVDYM8UF+5I+QlyQvjnm07w3/ZIHVDyOdnLgAqS/D7b2W15JQW0ZH5rv7
         17+nmrbtbvX/BPNd+BA2ljXW2/XY7ZLh8VlKRQ9PPoGV6+FVoQhCPYLI7Z7L5d64tOt4
         vNFEVcOI1IkoQAplGdXwN5/ADETDvAk6VvwAQT5DMX7WjMdP9RM8YBMf9pQPZrSNOlQa
         54xg==
X-Forwarded-Encrypted: i=1; AL+hErEeT2re3MgorFjrchk4U+ZEqEIlJ7DJbtadTWreW1Xq2QCIN1qH0EhpuEKsONYkrIF0aBXn+w==@lists.linux.dev
X-Gm-Message-State: APuU4Z8poyQ68KEzjxhcAGzjp+kT8YnMe3A7bH+aoBroG0Fto/R6dtnc
	zzXvKmQHbXuIgA728QuoonXyuOEvsyt4i471dtVdqnPw11AEdZ/VoA1sd5JQyiMBsC+TP0VKeZP
	TAbNcbAPdRpVRxt9oQzS0JRZeOBYepz2eKn78nJO72iRK8OQdUzeYTt6pVg==
X-Gm-Gg: AZFdTZf8XCuAqLudcJC3kWIUcuIhGBrxVnYZXBwVGMy+qqbrC5rZPmB7yFmSyBom84D
	k898ZL+CcfDvIoUMg0UtvzEmMWx06uZwK3BO8iee/koj4YbZv84u7UjT+/BKoeQeSum51XpAKL/
	ml9p/xj4VFVlpheLRJIdFQR6GTOpEQBPWyaVNClrrmyfekyNrkkMlFNMD2pIgg1CAk6q0fbuNDb
	5cBtt2mBm0yecV4q472oVxBWWvHHBEekJRD+hq/zsgQ1mkXp95zQL3rmaMGsJmLAl5pbBKjXOAr
	VKTV5u0t3wjYi0/H3VKO2BSvNr3vdcgKWdpWaa+sIEdBYMAKqtYZ1h4tydPD7g976/26BUUQ37q
	HvRgmRABp70Dzmf2rwhHU4jF1uHB7BGsasTsA5SwyfuPYSFAF74yDBlhtlCaOEQcCTTojjVE=
X-Received: by 2002:a05:620a:a7de:20b0:94a:ff6b:3337 with SMTP id af79cd13be357-94cae6e6642mr247869785a.1.1797327980844;
        Tue, 15 Dec 2026 01:46:20 -0800 (PST)
X-Received: by 2002:a05:620a:a7de:20b0:94a:ff6b:3337 with SMTP id af79cd13be357-94cae6e6642mr247865385a.1.1797327980254;
        Tue, 15 Dec 2026 01:46:20 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c8036263d9sm505404a12.1.2026.12.15.01.46.13
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 01:46:18 -0800 (PST)
Message-ID: <13ee244a-243f-472a-b992-1afc2a56f16b@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:46:12 +0100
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzOCBTYWx0ZWRfX1fRGjkNfH6nc
 1qLf9k6klg/HF3ROCyoVFIXGvCVyMGi/2lYZmo1ysnf3Ghg5Ntf2WrJHHWjtU31YArN4OmYQ0oD
 ZoN3mVa7SgVNnL40pYMBlRNjgfv+5v8=
X-Proofpoint-GUID: iYJheIFWsxY3iKDVRmeacqszbO2a2d3R
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzOCBTYWx0ZWRfX6P4M1sgIZTtt
 9WgFQTiYBZBvBcNAIyYdq0WlVqeP++n3LWlGkS2sBN2Tr1pg3jwRiLp3kEeduFHg0y9CQYDgylS
 7KIhrWmXk/2lL5plS84rchiT7mW69vw0PM3bDMQJnnP/3fBmc4uXB5uI0cm/U2hDKB9TDJDIOGt
 XOnsxKNXWCjh7O/VHO2gfznFbWTSyCtwXNTY3UmJjq32+Tuy3IKQW36H4Rfe08e8itQ+iooDSJp
 7a0inqJC2Jqs0K7hysASMkCleTyBCkBK0fLdOdlnjtrKHMhInnQ/BlawIwI8gDN3E3/NtMbkcNV
 5YCOMjSvwFzZuI3Qye9B+GB0cr40dqmLQWKtyouk0NT/laGrUf+HdOnvRdWo5Ay4kI/Kre3MJSX
 DMveLJkNlJNb8Z6KNK+FllA8XS7bMg==
X-Authority-Analysis: v=2.4 cv=ba/+w+PB c=1 sm=1 tr=0 ts=6b210c6d cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=OuZLqq7tAAAA:8 a=NR863tVgglks16w-jwIA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22 a=AKGiAy9iJ-JzxKVHQNES:22
X-Proofpoint-ORIG-GUID: iYJheIFWsxY3iKDVRmeacqszbO2a2d3R
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 phishscore=0 malwarescore=0 suspectscore=0
 bulkscore=0 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150038

On 12/1/26 8:43 PM, Muzaffer Kadir via B4 Relay wrote:
> From: Muzaffer Kadir <muzafferkadir@mainlining.org>
> 
> Add initial support for MSM8952 SoC.
> 
> AI help is used for calculating qfprom nodes.
> 
> Downstream reference for port is [1] which is very lightly modified
> version of [2].

[...]


> +			blsp1_spi4_default: blsp1-spi4-default-state {
> +				cs-pins {
> +					pins = "gpio14";
> +					function = "blsp_spi4";
> +					drive-strength = <2>;
> +					bias-disable;
> +					output-high;

The driver will assert this pin as necessary, drop this line
(also in other places)

Konrad
