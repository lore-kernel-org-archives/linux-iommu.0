Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798601270;
	b=gApGpBVmxcQ84HeCq2xw8+UfUCTprPWrX7RlcAuRGIwR7W/0WBIOPLwTfgLxhW0dmrVG
	 0yQYTcrJJga51avQHn+hr/XqYT2/IrRK7Ke/SZG6Sv24aHHkWWX/41dM3ldekVta/BTvB
	 yQp35nAo8Uns2wcl66cHjnKC1cHrWuMMzORW9q7pQQV9RCknyttS1gXNYn3BQIaOrV65Z
	 wIlrADCtfrpnrvRfKuKaS/CgdTkSmei16FR4ChDHN312CBcJ9kFq/3ZEK4X1nX+7lVx3G
	 N8xWG+/NU4v2OCteO5Nvsh9HmFHZeCwHY75rLp5/X9UcEGpRyVEldMh6vsqcvle1mZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798601270;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=A07b3mlQyqR6ruH6Xa+vdBO6Evc0bXt7G667TMHAkM8=;
	b=tj1Nhp7zxJL038V1kq0Pj930DQusstkcUJKi4UPKn6mU2w6X8UKbdQDSBajddKhwxepC
	 pRGkBs6sGW7zkWFnGCMMdNGOSdXNddyWu9dau4bskzWuio+mih++AEsnmDM3zn1wUHZUp
	 C2PKhUF2L98vBpGweg+RMoXWbYD5xyXjeU52i9l3SYaFXFfILn8m3MxWeFgqRcvqA9lt8
	 6OzCV0Ck//Z7B+l4WnUmMBM9QnoIenNdIC4d6jH3xVP8mtsILA9idMd9Cgqc1e8kWrB37
	 XOuoBd0OFFR8J1B3YMzf1dkEUkK1Kfhi8JUX9cRHLGIkyTBQ1YfWfA/b7oYhUGlZLuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eyF1ze6t;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kewrjPkK;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AED5D606A31F
	for <iommu@lists.linux.dev>; Wed, 30 Dec 2026 03:27:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AED5D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eyF1ze6t;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kewrjPkK
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTNbV8K1617884
	for <iommu@lists.linux.dev>; Wed, 30 Dec 2026 03:27:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	A07b3mlQyqR6ruH6Xa+vdBO6Evc0bXt7G667TMHAkM8=; b=eyF1ze6t3AznGipx
	3YPOR+y8aLjgkOAdEbwc9adAxKlPQnPxNjZvJPv5MgjfzQyVZGEcg941D6ENdGln
	n+xwG5UNXG9i6eEwjF3WgM6Qb8bdJsdXzil/enwhhAVhDvkJHX8Ucrs+zotha9JJ
	en0T2DxPg1GnD4bJqHiY6SL7eWnDXestcK4ZFD1U4VVGR94brk8FfXThvBsITwoN
	ncsXV0BCsuDJhz1MHXfRtxQNZCQWl9jW/gbZMTSo9FIh2vLUdJCtAODhRPAkmbKh
	xHY2EaReLt1nO2Hyn3VWyC77x6L8bGRr4UFAqEahSoWalOfDf6R6D0WtOafFY+th
	JB2jOQ==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jve9xa0ha-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Wed, 30 Dec 2026 03:27:48 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cdb45b4ed6bso7532015a12.3
        for <iommu@lists.linux.dev>; Tue, 29 Dec 2026 19:27:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798601267; x=1799206067; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A07b3mlQyqR6ruH6Xa+vdBO6Evc0bXt7G667TMHAkM8=;
        b=kewrjPkKinn+YHA9jqSV5xjkqUfKrQ91FazV3uG1vVUrpqBSYRzdGarFXJwx0tXgHU
         pJ75WuhjEbEwF0Bz0T8npcDI9n0DrUAP0dScaIK4wt6nu8CFX8e8BN46g/ycFlRSjd7s
         AbP1dzeOks8IQcre83qZJZE3sujkJyuMpBkVNOoNFUEd84mEkkXUprMWrsGkiexCMC3R
         GG8qUtSQoZlQUV7Lr+qFhhVjmj+FykO7K27y97S8eRLpRrpyAgzuKT6L2OFVxGc+YCze
         fG9kwR1vbosICC71UB1BvkDFrHMHDF9pNi/JPyN5SD0WpuV9vDNbB9KwQC2336Kv64R2
         p6AA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798601267; x=1799206067;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A07b3mlQyqR6ruH6Xa+vdBO6Evc0bXt7G667TMHAkM8=;
        b=nfAoru7KHc+hfmIB0j4X3yHy7j5luA92sPo8SliNnyoxeLEW4Rt+vbhkAmpOkJvN9q
         oRiQ0ac65BtKx1c/88La5OBbldLRkUZG11XomDcjxo5Mkyxsa+ln1rBfbID7PBAGWL1f
         3R8PvMvo/shnks4M1kDCehHU8XayhQf5cEphDItnI2qdhJFzaj40+9cStGa3nq6bIG12
         6mTfUB0YNf5AMCAO9EmheL5KKQU/rv0QnETBYDhch269UNHDY+iFF4M+XMSSbbyX5b4U
         W+Qs0zvwkZuSM3P7ayTAEY8JzQiMINkIa1W3BgQSitlcX0E1yUjALC8TBWv21csR6nk2
         dwIQ==
X-Forwarded-Encrypted: i=1; AL+hErEVJI1iK3J7Qr4ZREuehvrEN8UTEyC1pDCcTmFSAYUB76NEtwGBhJtGlGE4TpoBoV4WsbUGNA==@lists.linux.dev
X-Gm-Message-State: AB4q+uEiMIXRkeMlQ+HLoip4hkKOGH0wkhBhBvlJPYVzYf3zbKZc5oet
	rB+Umo3g1NbMaBO6i6+ZpgvzL5FpX72kllMT11PR9Xo4Ow8ClUVZ1ZfkvZYYR0vZY/9GHiawFye
	TAdr9EovCGLI8qnHTNARrgCuVtBEPpRKj+C2H1Y9pysWRf/9GjJwAPC9C0g==
X-Gm-Gg: AZFdTZfkiPdYYzyxoNANpbbEHKph+UDZnxdaqxnqz2nNwn+KtNhYRr8WWXSAMEQoZJw
	45iC8xlMtaCsjTShh4fGWdUIrfILjwD5XVW9b85BNLfhFzW4iS53dchWAzf8kO9Pqw5qs0MOBuH
	jT7IyNtKQVvF16yEagpgcO0LfG9s22AyMUkfUaMvOK2GsLitTbOBgl2CIsaXgHJ1wErAC6wAJzG
	1SIzi98ey6QGPl/nzItAdPi58FXnl2xN2nqBHiZiAe+WL8NZrkjvKdOtdxGO/pRYorhkgiEcapw
	JcDC1kJJQkbRbX0UXG1JH84uRSOlutpG7B1QIZ1u7UWZ/RiqO+Q5Z7m+UHJAAYmm/iebPUfZHCH
	imDt90QNCUPGv6wMesZqMYzFAC9U8hV29T59czMFyEDE4W1886ebdCRJtHQHy4OobSs8tDcPQtP
	PVOkHzcmZRW+xdgHE9Uz9EVGUk1d66CU+6kQ22S5U=
X-Received: by 2002:a05:6a21:6116:b0:424:7416:6dfd with SMTP id adf61e73a8af0-430de2f0266mr24042028637.62.1798601267519;
        Tue, 29 Dec 2026 19:27:47 -0800 (PST)
X-Received: by 2002:a05:6a21:6116:b0:424:7416:6dfd with SMTP id adf61e73a8af0-430de2f0266mr24041988637.62.1798601267064;
        Tue, 29 Dec 2026 19:27:47 -0800 (PST)
Received: from [10.133.33.41] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce43c12aed8sm17046669a12.27.2026.12.29.19.27.42
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 29 Dec 2026 19:27:46 -0800 (PST)
Message-ID: <68550716-844c-4eff-8135-c1a2a909197b@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 11:27:40 +0800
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
Subject: Re: [PATCH v2 2/5] iommu/arm-smmu-qcom: use identity mapping for X1E
 Q6V5 in EL2
To: Chia-I Wu <olvaffe@gmail.com>, Sumit Garg <sumit.garg@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Arnd Bergmann <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, iommu@lists.linux.dev,
        linux-arm-kernel@lists.infradead.org, dri-devel@lists.freedesktop.org,
        linux-remoteproc@vger.kernel.org
References: <20261228-mica-adsp-v2-0-4605bb83dce9@gmail.com>
 <20261228-mica-adsp-v2-2-4605bb83dce9@gmail.com>
Content-Language: en-US
From: Yijie Yang <yijie.yang@oss.qualcomm.com>
In-Reply-To: <20261228-mica-adsp-v2-2-4605bb83dce9@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: csn23se5LnxF7ImgEcpXU2aKZa5QAtUh
X-Proofpoint-ORIG-GUID: csn23se5LnxF7ImgEcpXU2aKZa5QAtUh
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAxMyBTYWx0ZWRfX3Ir3ssngNqcg
 tqjgcNVhkj06vUCcEb2JnFsRdVoAkGFhY1Ss+83qzUJfjirql71aRJWrjzKkZAmJ7TTWR4fno+J
 8xGHlcSd5/44d7O5RVNkWfkSazc1HwgVVJpsNi26UxrkKl00YClgZGWsR5Zy6oDKZQuyFhFOj2a
 HtpE5gCvvxGfono4LM7X2+860RUgDTC//QGaLZ2aBVDE8lz1Dg9XkJGel7in13abcrEM8WdMkqu
 Y1qS346UOTZ4gmFFTX/tSaXE+2UwLGZf+WZGGfl64C6q4QJCJywVDC6HHLXf2n6LQAudOSvu0O0
 9N0gGMs2nFXtfwTXbcLKdaC3s3L+xl3NhYa79HbDCf7tZmcaIn1g1oja2hdzqmamQGZ7zeeaHHe
 klOfzFUMjKfRrNJhOn/tNKLgQRWdfpVSMVXF14Akq6JfSNg307MY9SebzKLM/KJEmpR7WJY5A9u
 3mpFC37WpBMw0rnC4Gg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAxMyBTYWx0ZWRfX/NVzHmg/bgOq
 VLyqls+kICvUzbxiWtaJgzD2zxAfeI0bd29vxESMJbo43CW9QJ6YkdIq+yNHzXjYG574DLZoRDM
 eUdEjBeOdmQtpmVGgjWVZ6Sejkgy0Jc=
X-Authority-Analysis: v=2.4 cv=KYxHIgYD c=1 sm=1 tr=0 ts=6b347a34 cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=pGLkceISAAAA:8 a=RW_WBB6k_gAAaxkNOjcA:9 a=QEXdDO2ut3YA:10
 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_06,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 adultscore=0 malwarescore=0
 lowpriorityscore=0 clxscore=1015 impostorscore=0 bulkscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300013



On 12/29/2026 9:31 AM, Chia-I Wu wrote:
> When in EL2 but SCM lacks QCOM_SCM_PIL_PAS_GET_RSCTABLE, we have no

The code doesn't check EL2; the condition is "DSP has iommus and
firmware lacks GET_RSCTABLE".

> choice but to fall back to IOMMU_DOMAIN_IDENTITY.
> 
> Assisted-by: LLM
> Signed-off-by: Chia-I Wu <olvaffe@gmail.com>
> ---
>   drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c | 16 +++++++++++++---
>   1 file changed, 13 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
> index 583bd58fc7b5c..3a743ce3d89ce 100644
> --- a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
> +++ b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
> @@ -436,6 +436,12 @@ static const struct of_device_id qcom_smmu_client_of_match[] __maybe_unused = {
>   	{ }
>   };
>   
> +static const struct of_device_id qcom_smmu_pas_client_of_match[] __maybe_unused = {
> +	{ .compatible = "qcom,x1e80100-adsp-pas" },
> +	{ .compatible = "qcom,x1e80100-cdsp-pas" },
> +	{ }
> +};
> +
>   static const char * const qcom_smmu_500_tlbival_errata[] = {
>   	"qcom,eliza-smmu-500",
>   	"qcom,glymur-smmu-500",
> @@ -617,10 +623,14 @@ static void qcom_smmu_write_s2cr(struct arm_smmu_device *smmu, int idx)
>   
>   static int qcom_smmu_def_domain_type(struct device *dev)
>   {
> -	const struct of_device_id *match =
> -		of_match_device(qcom_smmu_client_of_match, dev);
> +	if (of_match_device(qcom_smmu_client_of_match, dev))
> +		return IOMMU_DOMAIN_IDENTITY;
> +
> +	if (of_match_device(qcom_smmu_pas_client_of_match, dev) &&
> +	    !qcom_scm_is_pas_get_rsc_table_available())

Why SCM directly rather than qcom_pas_is_get_rsc_table_available()
from patch 1? If it's probe ordering, please add a comment.

> +		return IOMMU_DOMAIN_IDENTITY;
>   
> -	return match ? IOMMU_DOMAIN_IDENTITY : 0;
> +	return 0;
>   }
>   
>   static int qcom_sdm845_smmu500_reset(struct arm_smmu_device *smmu)
> 

-- 
Best Regards,
Yijie

