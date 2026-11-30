Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032315;
	b=uKw56munvMA8z1uFO4VO/TCHSCr7x1A+CcfIM8nGPBgvsz0m99eIWJZoF9E2fRGvFezn
	 xbWqfOHDlOu7f31jgNO2LF4IFiHS+Zv5wmrJ4qO5iUsYUrN2h0yPQbCJf3GDzsU1vxecf
	 OHgdxQ+vhU1pP9eCHKgEDzuyea7wFWM9zEqXzMT9wi5m94BnPYutSc23GGOdpqWQtSjwn
	 Xgyq6YSIIz+HeysmAjuZqMM6yLpntuKKS2S80584B6oZIlbI2xDXeSfp7m1uAsYddrLeU
	 rqJy1015iqF6uGRVsUvOyqMQ4NNGPZ/bB61wnLN0HWDaDJwKmDWV8R73/ugxYuL6gKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032315;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=TSz5P0EPrJy7DPNUdw5LDIYP4A6/a94m82EYEPk8hJ0=;
	b=eWhwSggEp6x7P0+dhcGvANnNuu3YIn2bsP+vsz5qZZ53TbeLA0wH/jOIrH5jtreEIZnG
	 k6boLIJikL8hR5EdIB6ysV5VGO/TzJteWyzzznBrDFLePVtFiBCoGnU20wFzPEj1wt+xA
	 w8RPBNCA6G20+9Ce47CSg+2Q49LH0IXag87n1Jc7UlqeKwUVTroadgiqp3b7p1/uhc6bC
	 rTvk7mJgHGNHoCcrqR9KtWJf1/NYA3WH+DaFRL80pNL+hAAudi1hGVQEzHpo4HllxTyZQ
	 9jgCHMNT8Uu4sSayLPAnA/1lPgkgofxK/iqsu1Co3p6Bio3CZ4NPdC1K+soeHMbrMUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hNQAPTO6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hh5h82xn;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD8A8606A695
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 09:51:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD8A8606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hNQAPTO6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hh5h82xn
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9V4i23220114
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 09:51:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TSz5P0EPrJy7DPNUdw5LDIYP4A6/a94m82EYEPk8hJ0=; b=hNQAPTO60Yz076sM
	qPu4Vx6SROkb2eWFNBM7cEK92y01vZsy+YiWi+lCyxl9EQUVWYy7B0XUMi9lKA4O
	gYZRUJbF9rA4ITgaKUAflSaO+GlctQWT/VAgNab4smVkeuuUWi3dKXOzoI864gWW
	nkTXvbu2ynEmCDB3hbog9Ucmoq4Rd5ddYVwW2+Uyzisp/Gee1O4zkclhRpF2QKZi
	ChugSj4FxnOfo5qWj+GkONSsJONmOWiRNrtnKIMskDe6KjeTd51QaYSoCnL7ey4p
	Tkjxdyh9JJgP5LenPyJt/2AaODOQSEpd5UQCL1BJuychK0EGa2+CzDkg0Xp0FxyE
	/PGKsQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7mnep28w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 09:51:53 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9495e11a684so48648185a.2
        for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 01:51:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796032313; x=1796637113; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TSz5P0EPrJy7DPNUdw5LDIYP4A6/a94m82EYEPk8hJ0=;
        b=Hh5h82xn3UyPR/IzfFll60Tt9V6sSvhQebroDuPQWxuO4OYlVJW9FheCGygVLNpipF
         u2ec3cusE4xKbjzVgF4ETCA4QsEDInUkWFvkTMr8P/OpWD7C6NUpQpNc2ZrfeGEUrLAn
         pSfp2uiLSMwqg9N3uLQKHuzNEgbNbfL4h8LRvTpM/yC+RmKGnvFNLFBQDDlm1cWWuwyp
         4WkBtam1OStZ5Cn1up6M991G/A9jcwLLyXq89Ht14TBqZ9D1O3k31jKJGHiUq5JvXeVP
         YL5ZfAkyeRIeYWLSdd+4oHq5s8MNsNaczNwHy1U+awE2u+JAsWb4h6/Ex0Nrq7f7T5Y5
         EspQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032313; x=1796637113;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TSz5P0EPrJy7DPNUdw5LDIYP4A6/a94m82EYEPk8hJ0=;
        b=oM9Sg+QWlE6Ay1R+l7Wg0dFbfDZpJZKRT5MCFSMKtBGC17L2lbRn95Or52PaJT058o
         j5pbbkfl1oMhS0MckTGT645YWWfKAF57xh699Ak79lzaUj1bY2XYTWJn9SZwIkjiie18
         lUX3EeH5nQIbjFDMc1eD5Ieys8NmPONBorsGHm3dNNRSxXNN5N0WcOo5Ua2Nwe0F4Cae
         pG64FjJqjOtAOu7mFAxBBc0z2JVpWPkElojCG8WAyayoIycezBoskZSTlWk80Xdr4hOv
         D18gAPMIxLStymIvGXKv//eruJt/iZ0YvQ1xfevinaU98bjyrVhb/f+Svd6MnVm/uOtR
         WrHQ==
X-Forwarded-Encrypted: i=1; AL+hErEFCzGnNZKpBSRNWX3Ascval4KEI93NNY+kbM/NCS0gGq3G1QffWeMCT7GpF/w2PRjrdHjA7A==@lists.linux.dev
X-Gm-Message-State: APuU4Z9+MirT2wmnNih4pcfCS/PjvNfhyrdpaW2bYwSulAsLx3VBIA74
	OwnCiwWlKwOA+VI8dGWrIhO6tXvwByOzM8jGAqWcP2N6X7sYcvqUeevig4ATBZvGymi3Q0hXNkQ
	ZBLIOJuS1zm7twHZYHsFBj7Wug22J7iJSjtClzMbIQogwfCKhClutW3Fj+g==
X-Gm-Gg: AZFdTZdMuavcZ2U8MFWoABOC4dd+HDfC9GmHaBH4XApFXZDODFPMgaTZZqHBeAcFU3p
	FP5MrNRX7ZaWzAH+YwsIu9+2t78Ibq40gnBz+Vv+kCchG22el3uMC+l/m3bToOEgomiaF8TSS7i
	uBFtJ2k4kZ73zluiXGh7XxyqLCW72kFUkS0jw8tiWs1avnlO5uNZRQI7lSUqjKZRSbp/N/dTPJd
	1UjmHS0DwLK/4NX/hBekfUvOljPK1li6LQhIlD7BKiDKEgRlhYpPuaC5j2J3IYGfyuXxrsvRVpr
	ZrVoKyH2QJgr4f+TJ8PxgUh0MeXRfhzAB6+KWQV3IqcbCK9quPOLU5U7Zpm8GOsYkNcZ975oa6U
	fd5PLnvmpGEpYArFV28IDLS1dPV8eZ72i0H2OqCsZjKlZs18zCY6HhQN1VVvhDAq0pIeGqGw=
X-Received: by 2002:a05:620a:6e93:10b0:949:7fd2:6758 with SMTP id af79cd13be357-949ba68c353mr5537381285a.0.1796032313033;
        Mon, 30 Nov 2026 01:51:53 -0800 (PST)
X-Received: by 2002:a05:620a:6e93:10b0:949:7fd2:6758 with SMTP id af79cd13be357-949ba68c353mr5537378785a.0.1796032312534;
        Mon, 30 Nov 2026 01:51:52 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8ce16sm1124342566b.37.2026.11.30.01.51.49
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:51:51 -0800 (PST)
Message-ID: <52964fbf-74de-4f5f-9ba7-8eafee698458@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:51:49 +0100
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
Subject: Re: [PATCH RESEND v4 20/20] arm64: dts: qcom: sar2130p: Add GEM_NOC
 interconnect for adreno SMMU
To: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
References: <20261120-smmu_interconnect_addition-v4-0-be30526391d9@oss.qualcomm.com>
 <20261120-smmu_interconnect_addition-v4-20-be30526391d9@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261120-smmu_interconnect_addition-v4-20-be30526391d9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: FI0NCQSs_uK16McJVAvLQ8JF50OTsd1R
X-Authority-Analysis: v=2.4 cv=Rf8FmFtv c=1 sm=1 tr=0 ts=6b0d473a cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=DAYPQi5bmq9KOONtfhAA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfX8treqdOqryQk
 WH7h5954+nECTnOA7VJ7JkZoAl4svK5KLmlRfwayUaskO3P6dje7hHPABRzdj9AgSSqsll7npEV
 vVcNVEGOZ0FImwS4gG+eK+JeyYWwIXQppBeNNkheV6y6lJTU8yIG99xMIXoy75q0RbNlZsswGQK
 lA5xNl77QZpg8+qvWKew1GM1+Z1BStLT0McXiK7LPaPRcOfYRvyUPhbKu3wvoylRsbngZxqFLKG
 jbUOgCyBCKhRzzp49Z8xs+D2pdSohI0Wg8ZBq0X9OUhgL1dmlO38CeZeGzmsnYSoUqSJsMXKG4C
 2wava857Ki24gfkYP/mPRqX6P9xE/uovQFdmpmtBHbmgtHLWERNKq5InVN9kdYCdectV3vvnPdW
 IEsMOY1AY8fMg96TR1ONIWkyz4a7L61iReY84GpgvNtCYduOLrFsQH33aKeCqCPtjKG6BsIZp4N
 yybFA3TxIzALphWrWAg==
X-Proofpoint-GUID: FI0NCQSs_uK16McJVAvLQ8JF50OTsd1R
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfX2QU59B3wfeLA
 NiIdH7ADSJUrGf1IBd29JFjydVnnN2H8pibxEUS4h5RO1SOgXBVDoNscv4IR2PbMpoRt57pSNdj
 CWAoyf2z2KZujVoGaSuZR8wLkzuWASA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0 impostorscore=0
 priorityscore=1501 suspectscore=0 adultscore=0 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300039

On 11/20/26 2:41 PM, Bibek Kumar Patro wrote:
> On SAR2130P the Adreno SMMU GPU TCU is a separate hardware block with a
> dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
> interconnect bandwidth vote, the GEM_NOC path to DDR can be left
> unvoted during sleep/wakeup transitions, causing intermittent SMMU
> register access failures.
> 
> Add the required interconnect to ensure reliable register access.
> 
> Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
