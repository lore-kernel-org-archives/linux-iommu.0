Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798106140;
	b=Vd0YcQHwqXulZU51vHWc+qrDTH/kioYPcPrsP/r9i4vkcBQo+iq0+CTjOk4WZuol6Cd0
	 hHkUUv+TDX3vO0spWB0z2rtJAR7P38SQL/sfo4FiYOpOnioxpYowv00ORe+9p2B41Uips
	 LoPJPIiMBMNxLxM7VattUAB4AR4aQP6QahYBAnJ8maYZnarc3ZzhKMzShjBw9SeJ4wlom
	 3NZGQSUIxD250j2YqTrEWh0iQC5h4Ta58lVnWZw8bNspp+imYusonws6fNVN3Qzd9ncNJ
	 ksAQ6zPW0XVwGo+ISWsKK6+9NoQfkSlYMO/O35M3DFNUM56hKY/ZlZxWxZ26t+0om5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798106140;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 X-Google-Original-From:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Das7OPHMXxyMiB+l+C4lZTqYS1avoKM+nm6MYGO4zL4=;
	b=hPj/MwzKZ2gmYnknVgAF1rvgvFInSu2s5p4mCjaTw6EbOV9cJxrsfViXOnjJj+I2D69I
	 8B6V+uYp1FbFRfW44g8tpjjs5/QTQ9+MP7kX4muRyhBEtVyTNokr8hzh81QpwGwj7YCg0
	 zc1c4aW0EK7pGrNVmrhQ4BXs6I/OecU5ME9clm+3IX1zR3DMfjXTU+Xw4qNXzm/kdO7Gi
	 tYI5tkKzhfsu8UYFIg3vTB2cOx8msusRXtnsKVgnFSNXnt+P2gHH7Xxpjjk7+iJ8Xy2FV
	 BPwmP288muV+Jugr7RlrgmJGVXScq5mUwJTkxO2Mlmj5zcTdzA+RoRgwl1jGJ8Ksgtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Cgd9Z6o4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HWetmkn5;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43D92606A31F
	for <iommu@lists.linux.dev>; Thu, 24 Dec 2026 09:55:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43D92606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Cgd9Z6o4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HWetmkn5
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO93H6Z4139589
	for <iommu@lists.linux.dev>; Thu, 24 Dec 2026 09:55:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Das7OPHMXxyMiB+l+C4lZTqYS1avoKM+nm6MYGO4zL4=; b=Cgd9Z6o4TipG2Q+u
	9/cvG9i83zsEdXjnTYiDsy138PfPtcBDO5w8aak5vQQzpmtLRzNVzfRSxFmjgCoD
	xP3TZ3BKhNOWAAQ07D0NdCFcAFKKNJDoynYmSF2/3pE74TfwEajant8GZxiw81wa
	PBydEmZM1Aenq7/COKyenMg7le8L04ccN/6U+AhoagWAB35mjqGkW7ZClbuz7XRH
	5fmBXDqAecfoXVzcvecujv1AIGVQU6pSKyGaHwcHTIkxf5+mHjpCTmrKPhN6hgFq
	FZ5QKWsXHJFWG+PtadlpJaghvg213o/0bMs4fRK5OpRPb/ojfdnlNbEynP4vYLOv
	2lB8TA==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrbcem7nf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Thu, 24 Dec 2026 09:55:39 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f76b869f9aso37419265ad.1
        for <iommu@lists.linux.dev>; Thu, 24 Dec 2026 01:55:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798106139; x=1798710939; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:user-agent:mime-version:date:message-id
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Das7OPHMXxyMiB+l+C4lZTqYS1avoKM+nm6MYGO4zL4=;
        b=HWetmkn5TrTgQIX8MP5NpRVq16qdA1JjSABt9eiFeOQkgKHd/INoOlEzpo1lWq6Chb
         nwFJ1N4nNBCVanZ5NjdBh48aP/AGnLaBRSdAPZu12FjvQ6Fltke/+zgSNYMnnRL+h/C3
         KBYMj6sDqcpFCopb5GFO6qQQW8+Fho1/Gx213uXYFUh+hD6TRb1jjIZOhDStSEuSFrjT
         MDsqnDBJ+FMsLjCyt77Vlmq9pg88wIbZP4W4wJSqzvHLONzkXHXkKANtk+sfoETIbISG
         90YnxQFYjjiNzZwoRA+VyOQx5f3kH6Jdcnn+7Zv78e0jJjnxsTt8ghy9k6vm1pv2139X
         Ho+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798106139; x=1798710939;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:user-agent:mime-version:date:message-id
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Das7OPHMXxyMiB+l+C4lZTqYS1avoKM+nm6MYGO4zL4=;
        b=IDnCEwI3jMIYAeTCFwy16PeCL1OHPFEpX5cmzTGoVsT30PqRqCdomOY0Cz9cu4S4+h
         fjN2yC3qVPE3QnjpyA9nIKn164OKmol/FwBRFsu3iAnRzf4FJLvpxPls9pa1z3wQFjH6
         /h7uerfWDbu/Fhb63N/yjKCEW/hDCcjuj2Thb2JG7e4qCpWgijAiSvJfVEq7OtEN3TOx
         fr7UOc/0XmfoCBAejHn3TMmHAvCCMJUvYYA29wmnN4iQbY0C4g89my0fWOXMgdBzu6F3
         /gIVuyLZzv1z5cxF/XFsZqOyODJHX9ciDh8F5AAR+o8Z12KMO1cRLuIqsIQq5yVPLCS8
         IOpw==
X-Forwarded-Encrypted: i=1; AL+hErE6IWWfOg5nUM21FaTGSHccbj5xhuMZYrLZGjzMk4mAxPc1Omr3gRDLp2zLWSXWiwtVBg+eLQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uFGAz4kaP3CincHRIXmjrjBfq/chuvylw0618vuRS1SzJZOArHY
	j6p2uwTr05q13rSVvfaDuAtAJZg8rEtyCkhEbWJkXSwIzkbRxWR5hdU81xBGeuVb9OrQfuovnkF
	BNj4FHzzuZNevSd8C5oBkTlOjrR3KeG8xNp173dkaTjSPpTlKZfUg9g803w==
X-Gm-Gg: AZFdTZeWKQpvPyST+oKfCu+1D+nxHluFu6YsGt7sv4VZYwHmbZpL1sKBeATCBkkBs9u
	pYiHsfrGW6d+QLrPSbVmqW668fK+OcfflCxVA4FtlHW165MX/iL0Jv1pEnHZUiRXyM1rJ9guE/A
	1ji2+IwhDI7OVS4+8gwmHpjVxD46NJ3f+RCgpaD1BGcUDtx5THhvvnH/O5K2pxBUSq+Y4kG3z4Q
	p3AqmPFUrklb6JprgCcVYy9aFM8G7YEWL0ji47UHeeftGbmYly1kBhrIVzMKEXNXp9b9ZFczdux
	b7nstcspz9FpXoI2eDU9WIQqY7I+LAqsMjlLGGSLCiAGx2/4YvTkb686x5ijX2ElZxhkKWjD+LB
	OApLT9WQcBFZO7+NDG+cxN2/kFgydj7XaMS2F8oIcZ2B85px+a0FQbO61v8ORGb0V+yb7aiRmvr
	ABIcB5GSdMgBO1Edep1is=
X-Received: by 2002:a17:90b:442c:b0:3b0:968f:fdef with SMTP id 98e67ed59e1d1-3bbbb7dc4e1mr8283399a91.49.1798106138700;
        Thu, 24 Dec 2026 01:55:38 -0800 (PST)
X-Received: by 2002:a17:90b:442c:b0:3b0:968f:fdef with SMTP id 98e67ed59e1d1-3bbbb7dc4e1mr8283376a91.49.1798106138235;
        Thu, 24 Dec 2026 01:55:38 -0800 (PST)
Received: from [10.91.115.204] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbbae813c7sm14026658a91.8.2026.12.24.01.55.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 24 Dec 2026 01:55:37 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
X-Google-Original-From: Jayant Shekhar <jshekhar.shekhar@oss.qualcomm.com>
Message-ID: <81899516-cf68-4afb-a813-1521a767ba8e@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 15:25:24 +0530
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
Subject: Re: [PATCH v4 03/25] dt-bindings: display: msm: Add Qualcomm DCP
To: Krzysztof Kozlowski <krzk@kernel.org>,
        Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>,
        =?UTF-8?Q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>,
        Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov
 <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Jean-Philippe Brucker <jpb@kernel.org>,
        Sumit Semwal <sumits@kernel.org>,
        =?UTF-8?Q?Christian_K=C3=B6nig?=
 <christian.koenig@amd.com>,
        Philipp Stanner <phasta@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        Saravana Kannan <saravanak@kernel.org>,
        Marek Szyprowski <m.szyprowski@samsung.com>,
        virtualization@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
        iommu@lists.linux.dev
References: <20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com>
 <20261224-jshekhar-dcp-v4-v4-3-cc623f1deaa0@oss.qualcomm.com>
 <20261224-tidy-meteoric-perch-7bfecd@quoll>
Content-Language: en-US
In-Reply-To: <20261224-tidy-meteoric-perch-7bfecd@quoll>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Jb0pPkKV c=1 sm=1 tr=0 ts=6b2cec1b cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=ifDcVXwDOcBMfMFkqWMA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-ORIG-GUID: IKXvWgefIFTxWxvnVlmYsp3bz0zwqk94
X-Proofpoint-GUID: IKXvWgefIFTxWxvnVlmYsp3bz0zwqk94
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAzOSBTYWx0ZWRfX45tqEAJwJ/wK
 v13J2tYShBj2nTo1AJ/NDQbK98do76vPwfmla0wdVHyEu0G5w5QRdWf0J1DruhRm2xG5VDsag0j
 g0zo8PVNwXmcQGeTHb3f6qS/aUGKfk4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAzOSBTYWx0ZWRfX6ICXsKEX1Cmx
 GZjhOAzDSTgenzSY8kgSnBPZksWhFiPbRPMRwyLTFzhKAec9fbMtvSGe1N2ERHoZlFix9lEAv7v
 vU9qtFDU4JTMQ6TGVqWb8PxBgLIoPQ98GjOEEcfqbdBNDj/7QDKOr4Jybkts8Xj9dPjVniZBwKl
 DqtrMjU5S44A81co1rdE1UGd99sJFW1roc/8pFha1H0qXFIE9AQ/ZOZhK7dQK02I6TtUv0X5Xt/
 StMPs5lOBABW+tH2Fr86rukvjr6x1lFXdmA4A+wHAFMITl1ZiUE7upX3Y57g8i3Ey3r6616mcDz
 T+AVnegvdLgHDHxl3Fl/PnMp/jxEmpiJtHaYybSMEwcLWbV7A+hbNZFA7HQoYc/BeGFOxLCctjp
 TdoyzsdyiK9v3Wh3JR/D+e4eJ723nXeIruaQWRFmcV7ncjUqxwJS2Avs2zIfP4ratwZ6yVwCRg+
 JPmUvD/ygAkRfdHhR1Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 phishscore=0 spamscore=0 priorityscore=1501
 suspectscore=0 bulkscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240039


On 24-12-2026 14:39, Krzysztof Kozlowski wrote:
> On Thu, Dec 24, 2026 at 11:27:03AM +0530, Jayant Shekhar wrote:
>> +maintainers:
>> +  - Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
>> +
>> +description: |
>> +  The Qualcomm Display Co-Processor (DCP) is a firmware-controlled display
>> +  subsystem. Its host interface consists of a VirtIO-MMIO device and an IPCC
>> +  channel used for power notifications. The VirtIO-MMIO device is described
>> +  as a child in the DCP address space and references the DCP power domain.
>> +
>> +properties:
>> +  compatible:
>> +    const: qcom,dcp-power
>> +
>> +  '#power-domain-cells':
>> +    const: 0
> Drop, not a power domain provider.
>

I may not have explained the purpose of this node clearly.

|qcom,dcp-power| is intentionally registered as a generic PM domain 
provider. The driver initializes a |generic_pm_domain| and registers it 
using |of_genpd_add_provider_simple()|. Its |power_on| callback sends an 
IPCC notification and waits for firmware acknowledgement.

The VirtIO-MMIO child references this power domain to ensure the 
notification is completed before accessing its registers. Since 
|#power-domain-cells = <0>| defines the provider's zero-cell specifier, 
I believe it should remain in both the binding and DT.

I'll update the binding description to make this clearer.


>> +
>> +  '#address-cells':
>> +    const: 2
>> +
>> +  '#size-cells':
>> +    const: 2
>> +
>> +  ranges: true
>> +
>> +  mboxes:
>> +    maxItems: 1
>> +
>> +  mbox-names:
>> +    const: dcp-power-tx
> Drop
>
>> +
>> +  interrupts-extended:
>  From where did you take such code?
>
>> +    maxItems: 1
>> +    description: IPCC interrupt used for power-notification acknowledgements.
>> +
>> +  interrupt-names:
>> +    const: dcp-power-rx
> Drop
>
>> +
>> +patternProperties:
>> +  '^virtio@[0-9a-f]+$':
> Best regards,
> Krzysztof
