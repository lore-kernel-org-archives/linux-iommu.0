Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032153;
	b=Ay0hAUDOkMC1yoM+iHAs3VnBQNfEAvJAnMAWnevB0Pcd7TJjmDZlkbXCmQcTf8BcWAaB
	 Ksk96IeCKRLSRrXVLkB24A0fGiWe6q7qAgOxKtfyajmcNP3fUuoNxVidzYBUO2jKTZ9zT
	 nz8dwhDCQEVOEShkgHXilGB42BuZ1SLH9iZOOjIiUfBV5oFH+qe9cGU8F2N2Isj9cVvaV
	 GjowQE876bGhvDiRY0HAxX0fmqYjjmemErazyZCFPcMTw9letO953KX1IcZT9az92JT9E
	 RFG1f+9gJrswHJY0hjQZ3SHNp/tHS7YZufrWYMGHygVsqF3B57Tspq9hHEFOTEJgj+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032153;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=qhCfUMtOlcPrIghfHxhAu7Hl/SYN/qFN2lHonoi7b6Y=;
	b=BC9XsAWO875l56kDCVhOM3j9vNNhkNklogEJ5aSI+Kxxkm3Gorg5/FsR7+tFoLACTnOo
	 JqLVxjT+/6URx7+6lHnijCBlaLhmWzWR4sVYP0tx/HOf+TO65W7U90rwAHXX6QnupTNrA
	 b/JB/KTfgMfIEIZJEE+M3ZBI3SDLDG7yCLGr0uT3AxCqLFnvi8UzO4yPlzZ0rkxC3cNjj
	 1DOQi2+JqpvbHzZiwJYUTYcxCYUAJiqH+M5fLSJg9urX9H9kxQc5vVR50ge05C9S1JvHi
	 a7ROc6v9im9gcpKeuaGVz0XeAeLwsKFLvVqYjUY8mwBwIQFT6gH6AQXO6iIc8GKm10Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="iC/xr+RO";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C0doJNwL;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A696A606A327
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 09:49:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A696A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=iC/xr+RO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C0doJNwL
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9V2N33018017
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 09:49:11 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qhCfUMtOlcPrIghfHxhAu7Hl/SYN/qFN2lHonoi7b6Y=; b=iC/xr+RObjiUFNs3
	Ahr+BvRXHxBroV1cE8p7jSMI4Rjts1OC2d1eXdd9zH5Uubh72AHMCuuyQgi3oRdu
	nJm/U//R2UpY0mQhewPFf2PNt5C8Vz03TBRe+vgxSHxn7a2SkP14EGIpbqoeNHRy
	CfZTlWbFR0Mv/FVzL1lfRS2p8hWw/+Xt65/IeVbapoLjkxtO5K96bfPE5F+cLVuI
	t9j5vsMY4NYtcd6xkG0jtci0J32+1icZrvdb+ZhLKeUpAnPiIXjG4Rgn+2zo5aiq
	tR0dVu8TTSE9Xm3lnqUz3jl2v/qr0iv+2hT0JQ483l+4B14mpTCLVQSq5kcGvPJl
	dvmfow==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j92qph1mg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 09:49:11 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94964828890so94774085a.3
        for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 01:49:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796032151; x=1796636951; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qhCfUMtOlcPrIghfHxhAu7Hl/SYN/qFN2lHonoi7b6Y=;
        b=C0doJNwLdhh6kLLcLR/WRkj0TkrvKxTq4X9OAMmqqGBV25ccQcD67PqQ9YviAZLl9m
         Pe4nsFWxlmREHEOZY9nyEe8RbzmljfHcszjCQhgtVIEm+w8rNuO/60VAa0GuOINpvtD4
         CcAjxrfWd5rM/S0w2/oOZ/0Se0WKAZESeA/YXhUTNuPQtSAm64UoaVogMmRE6zdtJ425
         UtJ+XZNoErjZ8WIjiEqf/0qL2oTQpE0EbVtWeyTpRQd8+bIOGQyQeVV0qQFtQlFxOnbR
         kzjdDiM22cbIF4zGoiM9gP1YILB4d4LIw1D0albmyoeWbjozMOQmMZX52NHWZB4ljuJH
         QmwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032151; x=1796636951;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qhCfUMtOlcPrIghfHxhAu7Hl/SYN/qFN2lHonoi7b6Y=;
        b=2wPCs7ErGe79OiompGGmfSKLBMFdlqtezaTWa/AHpoLLMhxzFgbueh7Y99OruXZzQi
         RkW0wNo/NK3qUsu+GLcjEQ82WgbJM8VOL9XttLyJtviEpYKdWW/PNDVrNo2WuGwMag9C
         7Wi6cahHiNRXCFKUwsb6Fu9EQKzS89pPb/5hgvx+uhS8d3ZNYYepK0Qs+l6OFkpb4L5s
         OnjDDW51d0TgrZK+L8cRFV2CpvES8VXcugkAVQw9yt2TaROgV0T4uxXNGxMX1Lpc6vE2
         NjDpkWB2quh3u2d3KY9MnENdI51i3Y4QXuIk/tYGobBoMe6NFbMfSVW+r6syHwGSv9c5
         Psag==
X-Forwarded-Encrypted: i=1; AL+hErEebWV0ckiLlLAF8ywfuPfN4euZLriAMHO36oc5a51//Gg2aeGYQ8d6K+wvg+NDgCAaXhzkuA==@lists.linux.dev
X-Gm-Message-State: APuU4Z8kdHoo86EMejL/woqFQhIn+hVF0UxFQVXr8/wXLLev8FyB9oX3
	wHYaWJiF2xHp4qBSLWfVSBNfUQEdXi2fmqobTbjARSHnZbNEiUFpkYr2+zbvPH0SDEHvHL3/Jae
	4ZeSiB5wOg/LQYw+PZw1AEbax7wE6G38pgo+5xLFwKMnmNlWu+iU3or4Spw==
X-Gm-Gg: AZFdTZeto6aiSbe21Fy7Nl/lZJTox5GTudb8nPRVfuFW0Fx2/dQIt4VE3mFYHGg5jN/
	LAXCQLn1wQwIA/Szn/0ZGeFhQr00Por9PqgEg6vxXLYfbv1Oz/JW5Gnu7GmWYv2hfBpqF7k+2pm
	qAHGctSida4IRJDZOO7HAp+YKSFAvBK9v67gj/7A9C10ptGGb2AxxYdZSy4UWpcS9k6iPNppy53
	CYNZ58wcY+gyyTQGkPyhLVCLjG521knPEv25Q+j9/yhDHmCNkXb6OoRoshp4CK1pIIrbnE0J7Xx
	2NeJZ4PUgBdLQlYUAKHiCzetCFAEWYFr9mNAMJGPFd1nEUACUgjX1UwkhdXBsKRIOG2MFIWCt9f
	HhncwfGH6oCrAtDvKcaTAG4V5Bi80KauttzFDsEJoOlR7P4FXCFUER+mu9rpjlIczkZHCP1A=
X-Received: by 2002:a05:620a:a40a:10b0:949:95d6:4039 with SMTP id af79cd13be357-94a2e7717b2mr1218947285a.3.1796032150978;
        Mon, 30 Nov 2026 01:49:10 -0800 (PST)
X-Received: by 2002:a05:620a:a40a:10b0:949:95d6:4039 with SMTP id af79cd13be357-94a2e7717b2mr1218944385a.3.1796032150587;
        Mon, 30 Nov 2026 01:49:10 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51fcffdcf0sm160251366b.26.2026.11.30.01.49.08
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:49:09 -0800 (PST)
Message-ID: <28d5703d-8e29-4864-b06c-ccb240c4cff0@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:49:07 +0100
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
Subject: Re: [PATCH RESEND v4 04/20] arm64: dts: qcom: lemans: Add GEM_NOC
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
 <20261120-smmu_interconnect_addition-v4-4-be30526391d9@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261120-smmu_interconnect_addition-v4-4-be30526391d9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: WYmqGCdQszmOVEhmngvfrgSOJl8YyIGn
X-Authority-Analysis: v=2.4 cv=YMQKWhGx c=1 sm=1 tr=0 ts=6b0d4697 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=Rb4spO3wO8GJKjlRkwMA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOCBTYWx0ZWRfXzG2Tr84aTHvo
 Zvm0DRkYYZExJvjGaywDUOgZpgiED/CQxA39ifi9UAcpZsfALqvFAx9lCH0XWZJTI3K4+L/UDK1
 tx3rf0u5QHaY13gUqC0msoCraZgANpU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOCBTYWx0ZWRfX4uvOLw85ErMH
 NExdcw/EBHV8XBjU41Lgj8/1iV8Ut4ztgE9t0du9uIzdYeAkecLnyLho8fkVTu4YgYzQWInAkfO
 xW16IMOruRM7n+HQ4X10xvv1ph0DJavs0SgeRWHsR4mGgxv2W0NyuQFaoUvQb9UvIfDj9qmePxg
 AVGF1WQwlpQNi7BDcs68p6+MTOPU21Z2PaYHxYUewZ9YqAmPF3YL/P/G8ovJ8PR2wEVLjlyeLhH
 Dk3gIJ7GrQLfK4QjtRhD+qcOoI6ED0+FVMoX74y+rzGy/+W4asRFug5SX6IN/uSVS57rjcYFTbA
 RWBCiwLYb5eF1J84H1drHk5VmALh+opQsy+uz5eu6VWxr6EI/2ucHxv3BTR6AP2JJXKh34EbVP8
 l4sTlJE06bcZBMJAijcQUes1g8cM0LhyLgJ8ff8ZzPN7yxOqpC0EqibUeJycpzvpbJJGwEoBvjw
 NPGOgvjfe1K/UCmGkMg==
X-Proofpoint-GUID: WYmqGCdQszmOVEhmngvfrgSOJl8YyIGn
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 priorityscore=1501 clxscore=1015 impostorscore=0
 bulkscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300038

On 11/20/26 2:41 PM, Bibek Kumar Patro wrote:
> On Lemans platforms, the Adreno SMMU requires a bandwidth vote on
> the GEM_NOC path (MASTER_GPU_TCU -> SLAVE_EBI1) before its registers
> are accessible. Without this vote, the SMMU may become unreachable,
> leading to intermittent probe failures and runtime issues.
> 
> Add the required interconnect to ensure reliable register access.
> 
> Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
