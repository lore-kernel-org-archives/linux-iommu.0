Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032348;
	b=Q95yBctEUxyWRSzHr335+SHRJOSLeNs7jOeVZT7iei4utBcgcQIp91gzWdNhElMOzvL/
	 RLJg66nQZIgTX76Fo4mlS3BOR9IY0ca4VV/F42afsGmd7GOS7awKuxmlpkiuXZCwkWFbW
	 WVg8xGRMSB1gJ/16+K/9SONnGTflcJNs2Y0nDmX6z1NVDMDslWEgDU3KIKBITh72Kh6sr
	 rMSXJZK04VZBmpBmqCm40avL6R0o/rw2p6rLV17jsRp4OCTUidNcDqwob0R+XWVImtDjp
	 CTrs8AlmBQGJdoFWHHcF52F01mPwUxG9onDm2+Tbc735SiRggd2oiPmaIV/vWRThOkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032348;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ZtPg2VUona1U359xOIIouApbjVGMBPIQQIYY+Q+c+yc=;
	b=0Qo7lj9XNbqhfYrqN7OGJ4K55WSDjIqhdviIp5wjp5S3rn+MKuD5RQqAOb8Oz7lAZzEE
	 Bgdzl81LmNtPp2C78T5uyS2n7inGXgLwt3gWvaplztCjURT02pMzW3y64nolPFcRkLX94
	 70B2cwS6WmHNjoXrVUXwSc8G0f6hQ/gonk1/uIAR6FC54niG6xVIR+KyMplVXzWF2Ubw2
	 cw2lrjI0fP6Lc4uSynDbgzUdMN9pQsDvOjUdUEz99h0euuXAMenk7/aacWTriPg2kbsyf
	 wP4fylSR2mHORS9sPYTcub8K0PSn2/BjKRQqM9KIKaVEIgi68kIgQ+ZZXOHle5kKKFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=STRgnqsi;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WQh1kuzY;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB9B5606A681
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 09:52:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB9B5606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=STRgnqsi;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WQh1kuzY
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9Usrv1721300
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 09:52:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZtPg2VUona1U359xOIIouApbjVGMBPIQQIYY+Q+c+yc=; b=STRgnqsi0MwS+WvE
	A2Cy+yhKIQ8rB62F8ZwHgub58tfL85Im8WMHRJ03+m+23DMfULLA/4U2VsexF0M7
	3MxVQSbGm91IAzaqVtZM7+bfXf/0cknlrfCxWx63ctDbEwMRas2gsGeBcxdUBV8A
	xUqoGnWLfD5DHK3sE8zrjR5a/bGxcMk+lT2/ZXhkcWmIIb1KNhh0/Oh1XGDUq65S
	mJ/0j6aU5BRmOKEkA/V8t8Omeon22MX2d7bJ17/y7vmHmJZKoFSQa3a6Ch28UyOI
	E7LVWSKJWK5WyRSdWR/1nCV5TTO1q3zjco8Ve1fQdd/s+1O9yjy4KeJbd6hMUSyX
	e71D8A==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94wfrjqm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 09:52:27 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-536540909e5so23954121cf.2
        for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 01:52:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796032346; x=1796637146; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZtPg2VUona1U359xOIIouApbjVGMBPIQQIYY+Q+c+yc=;
        b=WQh1kuzY8jDPaNVgjiu0iy8fFth/fYVne8DeI7cS+J4jsrXUrmqnHFCY/yFI5/sGrb
         g1EbcS0fFLMO82DLeKzQZcEUokzZ0aZADXUy5R63DS4ZHoa6gsBDmq16vpLqFu9wE0Xq
         VMy7J1eJaL4vigqiHT6cheQC4/OeL17oXhk5DHkhQs6MlqY+sfpOpl7k2lxgXxVDOwiQ
         k18BAFnAHVAiImSz2CLJ+l7Fsg3ryD5Gyk6CtTFbn8DbBsPzbalzQiklbuyWL2G0v9Pc
         gYFiItHQp8Ov7BmnCxtrx25wPDpRV0WAocdV1qkhzfiO/xuSHiHFpwpTQHzLKXodU0Gh
         kFQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032346; x=1796637146;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZtPg2VUona1U359xOIIouApbjVGMBPIQQIYY+Q+c+yc=;
        b=gwxaOPKAU1fZB7CRiDGm8ck7et516If9FfAzy2SAlHyuPFq79e92ODyD4aqR36gzwp
         XXr96yt3+1JsWQ9LcS0AAQbK9HbbqK5oN0UfPzk1yjLJbwAQndUxGHGWzLkF9/HLd1Pq
         SsaLhDuhtviVffEnSVhS7LNgggyWJDBHyas3pQoKU9DKKWJUoEfbMPbDg2PZeouDDzl+
         8lJSb/nnM0Z9EOhK8V9NqRb0iFeOGsXHqr6aONXrXbiRqlE+ekskhjKXhc5YS/Emih/D
         ECIkrnfjDF39WlP5KTug04DTSH+IBg0BpA9M583RsVuL4UtOi4w8wVnq15+7lFalw4FU
         gnIA==
X-Gm-Message-State: APuU4Z+7luNULQg1R5wxMdyq/ZJv/8AT/y0fT3iGacgxvqDaZy8Tx4sB
	ewi3qh8ooft7I2UB94+CIMynTFtHcDEQeIzFE/5D1dGo3ArHWVduAFO9QGy95b/45e2M9Ku6oPQ
	BCTTEQkf429EU+wZkab5cpN7TQZPXI/ONzdgHtrOyn0JgcwPF7h9b4zFtw97888CaZA==
X-Gm-Gg: AZFdTZdAGiJAt3g5nNf2Rfz+f0wYo7+yPcW34/r0cGZIs2k9I6Hgb/NSO3PTZloWf5V
	C1Y9Z43HVCGOuZCdkJ4ay8rU+RAFJBDK76U+b25qZL6Hwl2C4W5qHWP6mlwpuTUCN/LfmJEUacY
	8ROp2+PBhTkl2kPWTMqxqSKM7fGMvkvMNWZGlC8OIEMo0LYbysS+R2l4ldW3E5PwqtQApoj/XTo
	U21JzxSoPx7epKb/BIHearnO/lrOHRsRCruKtd2iNzazEVlmfTHla1LRESYGJ3AMdRbw1wscPQK
	xkjf2p8RHKR98BU/hPbxMd10gWB3LIkV3P1gXS7+OVz7zf4mFmEQbiTsFeZrc1rsg9cyd5Ms/b6
	chK0lcPzMzvfHFLQAmQ8+Ea6EoxGdYmZyQgJHQ6Bj/nnJj1aWEee41bTbLwkSuXxKQNcAN1M=
X-Received: by 2002:a05:622a:e404:20b0:55d:37a8:9d96 with SMTP id d75a77b69052e-55d768e4598mr586508741cf.2.1796032346184;
        Mon, 30 Nov 2026 01:52:26 -0800 (PST)
X-Received: by 2002:a05:622a:e404:20b0:55d:37a8:9d96 with SMTP id d75a77b69052e-55d768e4598mr586508341cf.2.1796032345775;
        Mon, 30 Nov 2026 01:52:25 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513aeca720sm1130736666b.53.2026.11.30.01.52.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:52:25 -0800 (PST)
Message-ID: <31d3d138-f9f8-4289-aeea-e36adf2c2572@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:52:22 +0100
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
Subject: Re: [PATCH v2] iommu/arm-smmu-qcom: Add Kaanapali MDSS to the client
 match table
To: venkat.yadlapati@yahoo.com, Rob Clark <robin.clark@oss.qualcomm.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>
Cc: iommu@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
        phone-devel@vger.kernel.org
References: <20261123-molokai-smmu-v2-1-b269afb64de1@yahoo.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261123-molokai-smmu-v2-1-b269afb64de1@yahoo.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfX9UtImv3EVmaR
 T11pQsHUPjkuvhgBpIlzqqAchFCfyhLh694kvwjjkWLQE93qs4P9WDEmh2GMhy4BP3Xe+Mz87JI
 W5q8rcBEG6inBdRPjg+9rSFHJoRbkzI=
X-Authority-Analysis: v=2.4 cv=BZ1NQbt2 c=1 sm=1 tr=0 ts=6b0d475b cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=CjxXgO3LAAAA:8 a=EUspDBNiAAAA:8 a=ErhbRJfSu3SVNpJovMIA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: p47WHwKrJ-yU4Z9SKlO8O9o21-UAPIdB
X-Proofpoint-GUID: p47WHwKrJ-yU4Z9SKlO8O9o21-UAPIdB
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfX0e/ji7qfpOku
 BxOlbld7YJZ8YKaTMpfS2xM2Vtu6cHQC+GEepO8p2pfGGKsw+BSCx84kAlvOA8aGJgbEkIfACMK
 c5R8mWNXaSurg2gPBHVvHyzm5zwbw5we07YtecRy9fZyhtvknWdbX95anqBO/l5Tt0Ib2jPtvcZ
 hw2iXZ8C1VuRmtyN8EEQ4UAGDS2U9cFSpcPDLgTiH9+eWFwGhX8plI6AFKjOVeHz2/IAIhc9gfY
 mUEAwDu145h5Pe0nIHQlcb8eJzlUu6zqIhCdBPED3wTFIZvmMBKRx3aj1PV0OG+/ZBKQ4ddBKp1
 RIWUgzwl0e6DyGE7l/mmVXhSdkfczRhJTj1AiIsq+yjDNfLTYWJtj98bVqgTjomUGM6nxCOQcfR
 Cc1lR+KOu53itAcvaSWwDg6AUyP9mg4ZVRhos10bOTqxOfY3H4Vb08yeNpWYMiosjPgex6aDYBr
 95OVol/Sp3uUho9+xqw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 phishscore=0 bulkscore=0
 malwarescore=0 impostorscore=0 clxscore=1015 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300039

On 11/22/26 8:20 PM, Venkat Yadlapati via B4 Relay wrote:
> From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> 
> The display subsystem on Kaanapali scans out the bootloader's splash
> screen through the application SMMU. Use an identity domain for it like
> on the other Qualcomm platforms, so the handover to the display driver
> does not cause faults.
> 
> Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
