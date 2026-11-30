Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032190;
	b=dz8wUX0fsLwKgMu/bxfdOORHYQasywt6dCZS5Ml2UT79TO2tyY42I3ETym4Vn0mbwsK1
	 bkdyqNpbXOHRh71p3D8dUOsG+Sd3SsdJZaLnyn00b4GPKGRxXR37ZFkxYb2DdzEZZg28h
	 2QvlikFGZCLqMIa3g5Eqsu3aVKU747DJWotGmcRO9OprJE5VgBGT71NnwlRxATZSPVdl2
	 pGYcfQGG4SzmdO0ZZkPxAFt/sql2XBf1NXMxVXun5CJgyMgIXbX7Jhpv7NQI5NrH7FpKj
	 PitwhbxRN3shxJsZ2B1Y1YHX5WG/FN+0oMrjkH0seE3m0/IltIn5vdlS9iLYvx1AGFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032190;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qQhUWNad7HkooiVejMkYtkpp+OnD9CMzX6b8O/CPil8=;
	b=MY3/nhPcGmwQoKhYP8pH10iRnivzBJBT+L1OnXcOvuob+pB9GF38c32p6mLeW+kHUgN0
	 0kZwPnq2d2n6A2jhnE0kwVorvBgpHTZIa38/YWFtircAjbCRnCatHiYI6q5HPZ4lMLLhv
	 Ct5/xTuxpjxndCu474Mgn4uMSm6oM0u8qy5dXdA2bFx2x/VZYYJAwSaFwEvwcviUISZN+
	 QHADUulM4dTK7kITbGfwjhLFpNnKLg1Ezs8TF+vwz0QOFKKeCzghZLevDewK2yb2lG42m
	 9ARaY0DGr1IJiN3j4Rl8fztPQOvj+y/SqvK4s72Y1+4BvOY2dSvhf5firLmIAMLz8Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nwo9AGYX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ju8rXhuJ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 944EE606A32C
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 09:49:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 944EE606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nwo9AGYX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ju8rXhuJ
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9XfgC3935113
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 09:49:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qQhUWNad7HkooiVejMkYtkpp+OnD9CMzX6b8O/CPil8=; b=nwo9AGYXq0vnOoqc
	7kGLlGJZ5gsjrGvszDolWncKd2D3JnO0dqeNoOTD/Wc0Z0iJcUAmc3480EgdCveD
	ACsiBwYlh8vcL0mj4cOCndP7XmccVEs7JPYCi0EiLxMVjK8oykaggYsLOxxox8Sg
	mN/jbZHa7mOvtL8pTPyg1jCMSpb754eURLI2U667+HebA/nQsWYQImVLyYFSeQpB
	8P+ybwuujP3dy8QJEhFMOezH+wDmIBHldL6EKB1U6kMQdaZ4ZBKztewUHdzsLvfc
	+ERPHt005AFTy3IpMHikCQfUUx5jaD8hKLRF5jQtX5yNsuPC0m6gRvYqBbGB6NTj
	xYGutQ==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j8skyj66f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 09:49:48 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55b9c41fc3cso28664391cf.0
        for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 01:49:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796032188; x=1796636988; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qQhUWNad7HkooiVejMkYtkpp+OnD9CMzX6b8O/CPil8=;
        b=Ju8rXhuJamDhXM/ETEpoIogWJ6MAsbr8D+fqCK9+gm6aA4qD2fs6AkHTAr+vNoB2bP
         vaeXssRm3RWMS5ZYLL/dmWtKTX1ncKLtli0NptcbzJTgoETj6zFhpxzjzsbYZKGzrBU0
         Qs4UMoaZs/mC8/iFHgANakHAoALGTDzPs8QMFP7oIpnhHN9qDMowPuovxl+DCc4q5+n8
         Kiex3JGgUY5A3rWR8B+jK1HpehOMBoXtbc5dVcM7nt/nKPNSNnzDF8ncBPrDcgiuSdDl
         316pT7h416ngfYEb7VLa/jYlRMFufQj0X0h5D17C/NdEw0aEg5tRQ50wTkK6//nR1DnK
         cbCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032188; x=1796636988;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qQhUWNad7HkooiVejMkYtkpp+OnD9CMzX6b8O/CPil8=;
        b=nH10u/XmEdDtB71RQrV+Ct1d6fJW9TinkxcYp+HdB7sD0MLy3H7HGfUdYTM1x/iupP
         9JyIgudwT6gxB8QZ2ZJoaR1ahoF9G1ISbynrgPUhh/OOToju1QXedJhVEVErm5dAA0Ub
         2s61npx+UkhcVGrNUO0jFtzZYUygUZ5Czaileppszsum5Ec8wxMxGhw1FwDNrZWYhN33
         XqXpIl9VNSaXkc7FyITK3DDqYB0EdGE6JDgdYLS9+F25FwWplgkLBHLSSFKw8ZEzd2tG
         YHjJUyNgQRp74zuMUwdawPLlvjRvWvZA0DEfFaYWwmWbVw4qvVE2bdLAGCWjvxAOHWDq
         ze3g==
X-Forwarded-Encrypted: i=1; AL+hErEIaZwcIi7nldykrtOeItzG04yoLf/ephuN50gFOqZRaMMPO9l3UMrTXcyqHjBcDVtUXGdiGQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z9ILeALxfbVD2WSXgGTxe+OCiyoowcf/nYULOHZto4fzYrQx9DE
	CIOjljhOzgCyOcYJNgHDL7duNHGuC96rR73FHHN5mVuXh7LD49L4PTjex6iLbH2qMJBo2FbUIM9
	6yXBi1mzzCKzzx4MqqPa/PNS2kfcEHVV1pMM9QW4qNnCFBotQIosi+tdqgw==
X-Gm-Gg: AZFdTZdqseg//WnwVNIXQPJCWNU71+2uX938VsprG+I07K0Jprhc7Bw1zJmK4rObzyn
	f6EU05XzEGExI78MDjNUTpH7QR+e7+0wVC/DQnYCIZh4b9kIFIZPiojJxgcWZ87TFgy+KQR7Kg2
	GR4Z9K4hjLU92Q/CZd2lOIFA9c17Jwze767XlN6K7cY8/524Owih5z2B5k4mtIU/0AHFgexTCOO
	a+O5wwJcvzdhBSkRJ/0Mr45Ggm9drDgtgVAEiAjUjqUo7G7c278TORYM/Hf3NuVOOIMJ18lY2sU
	c2oCzg8BwDonrKhx9j30SKWMkA+Ld7dUWFChDDJVmgtFGA5IBsrW0/gMHZDmqnTcR1h4negFRId
	Ye74kS/qXyLY5ThETho50U+f+s6lVTtjYaOHSxsHzga+N5ZLaMaKFN9bQdKqYMFM0KnWMtaI=
X-Received: by 2002:a05:622a:e31a:20b0:54a:a0ae:795b with SMTP id d75a77b69052e-55d76a3601dmr557177621cf.3.1796032187822;
        Mon, 30 Nov 2026 01:49:47 -0800 (PST)
X-Received: by 2002:a05:622a:e31a:20b0:54a:a0ae:795b with SMTP id d75a77b69052e-55d76a3601dmr557177311cf.3.1796032187418;
        Mon, 30 Nov 2026 01:49:47 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51fcffdcf0sm160251366b.26.2026.11.30.01.49.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:49:46 -0800 (PST)
Message-ID: <5b3752dd-5c08-40df-b197-c418e97c6e32@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:49:44 +0100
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
Subject: Re: [PATCH RESEND v4 09/20] arm64: dts: qcom: sm8350: Add GEM_NOC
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
 <20261120-smmu_interconnect_addition-v4-9-be30526391d9@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261120-smmu_interconnect_addition-v4-9-be30526391d9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzNyBTYWx0ZWRfXyepXWtRIFdzo
 YaQiqxOKzntn55i3X6g0LF/Vf+/RkhLQ2HiRJmG9z1OuWr2Xu4/pLCAqeRBImbj42i7FasMVIvS
 ZHlWlaGLPc8nvwUO4mpBNUfgJ0F9VWdSMkXoua6dAw0U9rQoSbERXmAotbeXy5clxpn3kVB9qZK
 q4t76h5U6pa52fQw+93whZkmyTeNVVi8FaPUJ2smwWtbVoB7KXpdWZUykobUcc0wz7AVr01ON32
 JQ4j/BCF5XVJ2v6F+WK4usqMFYbvWavlyL/WMH47EhPHcZx703dylcq4MXvfpW6teAdyiTVxzTC
 HmmjU0LbwAwerIgow65+5qDxjBhdYttVPUrAHGoWJ2UrWFTtVFlYCYmpfpS41MuaREBNNCa8/S3
 dy0MB/MTR11BUH7lCXFzbOkMqM3/dpcmBUUJPX9G2Bv63q4pdtt1FcdqgPXsgmYm86i5CcjnXqX
 vx3B1oe3jC5ddREVdxw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzNyBTYWx0ZWRfXwlLSQWZ9Bzuj
 eZr1EFb2LwOOVFJa8XG3OYAT7n1ePXJTMNS1OEr2Ayfcn+SXzWmRHt1/bhtnsJnPSDIAxkHguOt
 pzqWdc9/De5vlh99rRW3+lXFTQzqd98=
X-Proofpoint-ORIG-GUID: RvufUWz5MnFw7Im2gwN7v02Nk2MiRXbw
X-Proofpoint-GUID: RvufUWz5MnFw7Im2gwN7v02Nk2MiRXbw
X-Authority-Analysis: v=2.4 cv=Ie4Symqa c=1 sm=1 tr=0 ts=6b0d46bc cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=XHo9SNCbuCHclOXYq2AA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 bulkscore=0 malwarescore=0 adultscore=0
 suspectscore=0 clxscore=1015 impostorscore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300037

On 11/20/26 2:41 PM, Bibek Kumar Patro wrote:
> On SM8350 the Adreno SMMU GPU TCU is a separate hardware block with a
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
