Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797584664;
	b=Qa0IQ2XIwqWnJ1GUhYFlT6byCjUD/sla9lBF/znf0GAwOW6orZCX3kO1jxH5Hcjvn2/T
	 mglC4pjTnf1XKfmLECP3UbGae9KiINaKzvRKjo7twDI7O5pzugZOuCg3lH1oBPq3x0hRT
	 QLBa0+DTGPIVG6jnfjZJDQdQFPBhxbPHE4biFPxoNrt6g71THDIXld/9Rvxgul3Vzk0NL
	 Duy8ATScuxMbsJ+ZPzszGPm2ftEN+fEa6rTd2FDYgm1QkGOPYGrjCDhD46HjtAONk5y5M
	 +3gpJo2DGi/9j9Ds9cD+qj71rQ+JDQBplDQp+7BIa4rKT1l1gnMKVhrGmtTsCgN2oQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797584664;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0eAlFpjTM/oVjZlSVmzg3hYGSs6S0CpI/1IWn5MwjPQ=;
	b=ych1u8U9KiDDlMEmSsuN3mvUWKNTNqChLTCeLomZNbCJynM4HkMT9Shc6YvaOKHy24ed
	 U9/qEXR2NvQbfvgNnzJRWR0I/KUF3qYOHwSxsWr3WS9/0HLKktEf/pVkHLAWMg7HwY2w+
	 8m4i1yzfmzGqzS735+OS4EV30ZYNVviJ1mVHhe0LNwbAmWWbQgrSauhNkkyPKGf06h+d7
	 h8/y/YtC5pxeI1wjce1McuY2BXjCDKjIM2JiW3doBSjOzUKMRmFULSu7Ru2tC7ExCodJd
	 7V6Ea+igEJeqrAX3Rfp/ncN+hmtJWicoj5puUUZ6QkJHdEt01xxOwze73kmkA0aNytw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EN5bI+CY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WlvCZU30;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7E8A606A32D
	for <iommu@lists.linux.dev>; Fri, 18 Dec 2026 09:04:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7E8A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EN5bI+CY;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WlvCZU30
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q797479530
	for <iommu@lists.linux.dev>; Fri, 18 Dec 2026 09:04:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0eAlFpjTM/oVjZlSVmzg3hYGSs6S0CpI/1IWn5MwjPQ=; b=EN5bI+CYENjaH22f
	YxnoraVm66TTPTxE0Vxrn/H2SfGtiysL+yiyTPoR7gVWK04Qr0YzgIDYT5mMYNd1
	BXb9hw+nBRJLrhMK+sBcu8AUMVE9BbvHsjSrulJtPTV1wthPAcfT8WSGaOOLQnXi
	CZRqw3He61uEByl0rtjLHBuhv3/pG7uSfPst/Jn7zfy9RZ6GJqMja3bPkxkbEK0R
	u0nNzNl9hQQB+xFH0WSWdukixXQC3kpjlsQyfPkSP20pedPojIt4VazNpMmbkmvI
	Wux2+oz2p9OeTLbNCmugum4MbaRt3Yapp8plIm+3xgFP21tn/VublH6Wc//7Vt9n
	Z8do7A==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7hav7u-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Fri, 18 Dec 2026 09:04:22 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5f1c573ca4fso92198e0c.2
        for <iommu@lists.linux.dev>; Fri, 18 Dec 2026 01:04:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797584662; x=1798189462; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0eAlFpjTM/oVjZlSVmzg3hYGSs6S0CpI/1IWn5MwjPQ=;
        b=WlvCZU304T/zF1iVPwfwNW9kT+zWCJjlqZ/BP0lvu5qNswsKIMfWuTgWb89QD0xUNY
         JULWCxAUEkCabGKifQt75qMGBPoFe+/Lhu30nBLtchAv+XQQOjtYkHBUn03wfw/h6sxt
         4YD9ArahVB+uu2KLfupF1JjVFMXQ+e4HrIfLOnN6XmH+413YkSA/QN3Uefzhe3w/6BL4
         eT9z9rxwrziWccOXAnYBdVvz2V9+Qi6DMSZR7dRIS7A0ITCv3Eh9vVyI+MnDvKxVJswN
         fAfmXDpgMMpLrbBbY3vvIrtUsBn26jQhSiqzI3dBjy9KaiGYYR+sUzNPip9OQMxiQvE/
         sJIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797584662; x=1798189462;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0eAlFpjTM/oVjZlSVmzg3hYGSs6S0CpI/1IWn5MwjPQ=;
        b=mTRJFM0+yHqhDqPKx8e70f436LXHTZZx5XfEsf8sdQyap9kNZftVRNOepOdrpAr2v0
         JpO1SoqybebaYswxWfDN7uHjTJj+tImt/oR6U5CZA6iak+eep+lCEBh90z94feJMnEDD
         /QhGHrkFQk+qzoqCQxlhxY+FWiV2U+6reRF4cCW4dw6p5FEbxXV1p1y7+XoARwm2I+sq
         uahHx/z7anHzZF+eL6ds6tmiRnKgFdAlhaCAq2f20nq1KiczW7QMiIWUVrondxJ7bD7D
         JN/zz9FmtBXZdsBkvHrPLXo9IBBtXXs0aPabXZBpSA3KOOKqfkTT3NM3Hwxgxe4ugD3N
         7IrQ==
X-Forwarded-Encrypted: i=1; AL+hErGxTGvV+0l7wWFrzWpZ9vX1qwW1Kw0uh4O4PD7aVoImVyERiJPGX4jSK5abUqi1BxefylKVdw==@lists.linux.dev
X-Gm-Message-State: AB4q+uENw+vAwNIwHDK4PpNU8713dXL0+Pl+VIkKM9lBQ70Zj0/8Qf0R
	Q10NmWgJXJvHzJ0z2BUZaCLO4yjSkQUMoZd6ryQqf7HhBxUZ5J42QxQ8Mm9rYD7nrK0s9Uy026j
	kYDIVdNGI5UOSNo/5hS1PCdZCNn4dywnTitpiKtoGVZWfWdKYNxgIdPfAfA==
X-Gm-Gg: AZFdTZedcCLx4mHmSqCWZSiEEHIlXydg7YA13pUCO9ebiXH8Zrw62gz6FLGWyzRHOa6
	9to4veWdLAo/P0GAaaYnyhZFEDMWBpbsY66piZloNPF20/t3kL5ZsDfuaz61ah4PeV0h43/oYc5
	5vavCzZpnuukOHD8bNoxuN/dHkppsOu1tlwBwKL417/R0+Tjv4H1hud66axZ5u9yUBOVmXzcNZL
	avsBetgREC4Aot4mWENjnlOcMFuxJiRhxMKx4LKHUPjWrnbbp2oTFnHUr0R+fQcZmbJHqYMSzoE
	9bmq7nN76OIQsfgnBFH/krZkg2YQxoBvLCd7dmcQXJj1ynjFKrXpjdnElcNlJw2ng1isU8qM0Ee
	Zmj8WN42pC3mQs3h+kPIEFi20QVx7HtOVfxask/bYX1/Yq9qYvj8wVWRkEPa10UG1rbkJv949dl
	g/G6M8lw==
X-Received: by 2002:a05:6122:6857:20b0:5f0:4838:564b with SMTP id 71dfb90a1353d-5f1bf8fd0acmr2723331e0c.0.1797584661882;
        Fri, 18 Dec 2026 01:04:21 -0800 (PST)
X-Received: by 2002:a05:6122:6857:20b0:5f0:4838:564b with SMTP id 71dfb90a1353d-5f1bf8fd0acmr2723299e0c.0.1797584661246;
        Fri, 18 Dec 2026 01:04:21 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c569682a870sm144668666b.23.2026.12.18.01.04.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 01:04:19 -0800 (PST)
Message-ID: <a007ff3f-5a34-4a8d-8eb9-d5bb56af3b6c@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 10:04:17 +0100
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
Subject: Re: [PATCH v2 1/5] iommu/arm-smmu-qcom: Offset the SLPI IOVAs on
 SDM845 and SM8150
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Bhupesh Sharma <bhupesh.sharma@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, iommu@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        devicetree@vger.kernel.org, linux-remoteproc@vger.kernel.org
References: <20261217-sdm845-slpi-v2-0-f1c3ef227739@oss.qualcomm.com>
 <20261217-sdm845-slpi-v2-1-f1c3ef227739@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261217-sdm845-slpi-v2-1-f1c3ef227739@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzNSBTYWx0ZWRfX9Ye+wGwLm9j8
 gDiSzIoIb5hMyQh0z/6he6vO0wuFSxMIz4C/FfBEXce46md+/3c317WmjoSiPRDUoCFJd4L3Nmq
 mrTPwvZM+N7PRj8Mbrw5DXw1M8dM4TCx2hcYk9i3DQakCqkaSe6gA83yrNEMm8RH/2wtflIACXD
 Kvem3W35xh83cCvGZguK/q1ms58+NWAJtap00BlETLlphFS5CTTWZKf83JZFwONgmig7DwZcmqw
 BpiUiTW6yM/rtZqeEg7kVn0SvJXTDF8bP9oZgIndcVgIyBOicTzHYtXRqeMLAH98KXtoKsmK18L
 0pzup0ExrJbKniQrwk8lYSScIWdfgiELoGTPul+eOoQdLQoEgb9DUu+RXdQuXH5aJa2qBBUb2D6
 EKpbraAd9eYzjzsQMwn2aIlpI0T9vfJeztyldKyqYjkVSB/UNRrnT5Qj81bZQEIfUQALg5JC2lT
 hnId7uy2FGFKerzi6GQ==
X-Proofpoint-ORIG-GUID: hFyFBxaEbT2xy_mPb_M6yocecRmNtEan
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b24f716 cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=ziSroituFVS_UdLWyC0A:9 a=QEXdDO2ut3YA:10
 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzNSBTYWx0ZWRfX+yVv8CdEwO0V
 s1HiDaXSk0ceJxbCsbJ/6A2/VttRjPxGOHxGVccR7f20YIsKKLyF5xyCB/iolfVIFfjL5uEfjQg
 YsEAIwKAfPQNlb12N0AjX6Pg85rwA9w=
X-Proofpoint-GUID: hFyFBxaEbT2xy_mPb_M6yocecRmNtEan
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 lowpriorityscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180035

On 12/17/26 8:45 PM, Dmitry Baryshkov wrote:
> On SDM845 and SM8150 the SLPI picks the SMMU stream of a fastrpc session
> from address bits 32-33, like the other DSPs, but unlike them it doesn't
> strip those bits from the address it emits. The fastrpc driver maps the
> session buffers below 4G and hands them to the DSP with the session ID
> in bits 32 and up, so the SMMU looks them up at an address that has no
> mapping, and every access from a translated SLPI session faults.
> 
> Give the domains of those streams an IOVA offset matching the bits the
> SLPI leaves in place, and apply it whenever the page tables are used.
> The DMA API keeps allocating ordinary IOVAs, while the mappings land at
> the addresses the SLPI actually emits.
> 
> SC8180X uses the SM8150 SLPI streams but strips the bits, so it keeps
> the plain SMMU-500 data.
> 
> Fixes: 81729330a70a ("arm64: dts: qcom: sm8150: Add fastrpc nodes")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Sashiko has some easy-to-fix comments

[...]

> +static u64 qcom_smmu_iova_offset(struct qcom_smmu *qsmmu, struct device *dev)

qcom_smmu_slpi_iova_offset, or something like that, maybe?


> +{
> +	struct iommu_fwspec *fwspec = dev_iommu_fwspec_get(dev);
> +	u16 sid;
> +
> +	if (!qsmmu->data->slpi_sid || !fwspec || !fwspec->num_ids)
> +		return 0;
> +
> +	sid = FIELD_GET(ARM_SMMU_SMR_ID, fwspec->ids[0]);
> +	if ((sid & ~0x3) != qsmmu->data->slpi_sid)
> +		return 0;

This may kaboom if someone wants to boot without Gunyah, the firmware
SID ends in 0.. one way to fix that would be:

if (sid > slpi_sid) && (sid & ~0x3 == slpi_sid)

but that reads like quite some spaghetti..

Konrad
