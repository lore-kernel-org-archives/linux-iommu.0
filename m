Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032265;
	b=ap0cfq1lRg1BtTCPVKrBUIc+rMP41bHZlVwnyXzpwhRmRt5oOizAw/IEI5PAdRve4dLA
	 7IN3aLb9JpzlEEBa4n+ZGKn0/qRSuIa6FWtytPEQZ1DPC1j+u7R/i7pkhcgasep6z4ebl
	 jyKRx6ufnKSN3dZH9tXtabqxPSOhnjN9BuYzpteI0VptgM/ytJRwLpqGkUzM79bXDqyPy
	 dDEf4L5UtdZBqF0L44wiDcbHtQWJyHEZ36HQ3rGTNt9liYHOITg0FYJyPLCOxPxstpkFV
	 SxsjmEx4VGFUSnq2aF5zIiFGVHXaDANt8Zj8EE8xJDIQPATBpS/XF3w8QSe+vfayXjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032265;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rgemiTOGoLdSryXMNhI/MlhRy8lzOBbdmLrCheNicmw=;
	b=pHPovf6F06ThUXrOISFYBEsxTPPesUc3/VHZmkaPXr2y7g/66ZAKkeqIXqZy5dT0QXwb
	 +PM4Q4xjrkV43r8aMTcCnXvwEAfqAC2omQX6WRwB8q9US43715iodJ6VdLyHLZrtzoo9n
	 qWHYYWo0KV7jzSG9tZ9okc3SsdWgxcXvkWjhX7x2xJhvjhC41zKuBYIahOjUCjv6ALlVi
	 wbaccRM4zHsfvATpHju36LNnPbBsnqUpIdbyAHaz60lHMycrstGqDCPBLJB0L+OojpWd1
	 5hxilTsz2B9lBsO1qkVeZnESclJLliBTuL903GrKNxV9TjkeCUL2x3sJquCyMRnqd6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="S7D/aj+K";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GBs1dxil;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 847CC606A6A8
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 09:51:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 847CC606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=S7D/aj+K;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GBs1dxil
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9UvFA2375820
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 09:51:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	rgemiTOGoLdSryXMNhI/MlhRy8lzOBbdmLrCheNicmw=; b=S7D/aj+Ku0Gq3k7m
	Deg4iaKnkSFX3kkVPjvDsrtd8cj7lWUoYtPYaLTF6sn4EFcmKv10t3Waj2WYkhx+
	IdTwXF+Nqm8ebjQd7LEjFe+hd3w0pEB1N5ToTfmmLKvdvv1W60+aMg2zLqcMmG9d
	Pnh0sZd8VforM6n5TVatgJLKhYKLQGIoSBViwhsETOl1lp+BlrsQ6laOt24SGZ0X
	1OTv2T4SN6lMKCnb8W7W0ev024TTqE2Xkx+41BWj60lWWwewsVk298MR5aTEflRk
	oOdTwU3leeCjQnGFNl5vnL3uihnnyan1rbqDeTdVwHGnYVN8lEM36VyaxYgSwOrG
	eaf9Lw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j96c0r4xp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 09:51:03 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-5476f5bd009so34288591cf.3
        for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 01:51:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796032263; x=1796637063; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rgemiTOGoLdSryXMNhI/MlhRy8lzOBbdmLrCheNicmw=;
        b=GBs1dxildWbvm3fAMWpAQxc6NsqeI3WCU5oneUAghp+Zd5d0N9oP6GxY1E6SB/zne+
         dONQLfKAsoKWzl350XEA21osnwwho6g0mBi3yzVM2kjqppfSKQKcjz1LQGcViCCd/nJB
         ShuagePNlVg3wbc86bQ2z2nFYgGqT7uf7OvMzXrTgJJCSXE/zXkU3dPF3GDdzNcoH+3q
         F+uIbQ5uQkPdZ8QyaaNO9oB2D9nb+Uv7HeVx8Lruv1aRL83nXrWmjALiKX0NTjC+V4o3
         FSOlb26ov+kdvnSXzb22TUMg3x5We22F+hqgjwHFy8ytTqWZi97IcnVVVT8W+U/0cjrz
         PaVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032263; x=1796637063;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rgemiTOGoLdSryXMNhI/MlhRy8lzOBbdmLrCheNicmw=;
        b=HiKrpajCXt0lKcsqXu3SK+V7NcXvl5pRswsGoOy3jtGSLrvGEtAyrt6es6PYL6Vpv2
         a7L0eoEA5JU3N5q3ub1SHrSe74SvSSFeOGORTnq4vbt0XKU6Ye1ZJaDR1Y38HSB9/rY/
         11vkm/7prpgkvoZVeW8ydttBJ34wxECpChBOGQ4MEJ8TLMoOPa+IhakvRhSIzztfJ2Zt
         VjVj4lksSlomTodVPwzSunah/jDkpG6Hboe72/VHLPjtKAABCY+4cYQHWMxwJBJmOD5V
         VFFpwXUEXEVk6A+8FhaHPhWXgaMzOcVA/Xazz8almya5FrScwpyNtelXqAFldfCq99j3
         25gg==
X-Forwarded-Encrypted: i=1; AL+hErHVXZxyAaWLYollX5RXXWgbNUljtZT6V0Uh35ETp22rL8omVnG01fb8/0/oBtzxttNLIVE6OQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z91xfPHTFsOpu3T0FrYfD5XtXI/8vTC/ykfgXDE8Et0ZZz44P/G
	pthVNlikIU/yDRAVlPQvFjbdURGcrjASx1ycLFfsTPHCXu+lKDi18xG+mC4UTh/kbnL3hKl5Avw
	FyNhC/UyD0F5y3BjSghBHR/zXc0qHBGozsUmHrsVOL491q6SCIAG27ALVsA==
X-Gm-Gg: AZFdTZd8YkbfodvbEm98zMlCsh22PZMJ97zMe1GbeAJZpMPJ+MCWb9ZBG6n1/VVLSK0
	ESLpM7kjbe64+nId1SOxs0kAjnrteTChnm16RDImj40WKrFJpJc2kOAs4XiQkC/oqJd/AnNl+il
	zL4hBwnr0FDF/eRy10+gpI1S+GlQ9l0ZE4Pq0f9KSS4bvf/BCXSgp2kEEV6hCZi6YlZRSfEyT9l
	M76TF8FGfx43FjieCVkmQ0KCh05MF0b46UjsZlDV2c+KfqlDzOtz8oDD8562Lh6qHkTobhUUqRy
	cGTLSNbUqFljeEw6Xe4E7u71vdZsOwn5rlD4ZXBxcGxbw8NLpwiJRdiap2LC4cSbmqW2MyVhjef
	mrBSSO5XauhwuRrCrkWu9KGcIKkcqLEu2BPlkdwbvT8/k+48fqMSGj2DtpNNNAGNDFdgGVPQ=
X-Received: by 2002:a05:620a:2310:10b0:944:12fe:c8f1 with SMTP id af79cd13be357-949ba68ae5amr5734816485a.0.1796032262948;
        Mon, 30 Nov 2026 01:51:02 -0800 (PST)
X-Received: by 2002:a05:620a:2310:10b0:944:12fe:c8f1 with SMTP id af79cd13be357-949ba68ae5amr5734813685a.0.1796032262456;
        Mon, 30 Nov 2026 01:51:02 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8db37sm1133720266b.35.2026.11.30.01.50.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:51:01 -0800 (PST)
Message-ID: <59dff1a4-672d-4c5d-be0e-e92ab5ee653e@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:50:59 +0100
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
Subject: Re: [PATCH RESEND v4 13/20] arm64: dts: qcom: sm8550: Add GEM_NOC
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
 <20261120-smmu_interconnect_addition-v4-13-be30526391d9@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261120-smmu_interconnect_addition-v4-13-be30526391d9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: qrkY_ErYuo7fwW3OJ-_eaXjrq0vmtwAo
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfX75Xy/SkXM0qP
 hJXkNQOhjho1I7bjQi8t3MHMEFEwbTEAI8j47+jmD7VgUlnf/MfSRxtfgD4Tc0NSzD9RKaTrN/B
 VXoRgUWvmTupw0tR5kZNdP/Yd/Qk9lk=
X-Authority-Analysis: v=2.4 cv=OvnaWC/t c=1 sm=1 tr=0 ts=6b0d4707 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=hxsashYKOrg_e0hSxz8A:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfX1eaIELJtq23l
 TBTmET8gunc2MbTwfihcVgKga3iqGT643iQQJsu6OitLFToKFENGhfhvSv8GpZ0PdSBVCfvVtZI
 iUEtocxql7BHBPn+8VQEqJ26JCZtd0srmPr3ZwWJ2KpfcMmXHto22nDm2K7Rc3RpcMV5VdFI4NP
 pd4xjPUIM/S9jAVZGdvvalswmYPbOQ/XDEI3zaQt7fMF2qLvkSX8KSXBuq99kmzGUsqiNY90HEF
 jr2GWG5ZrI63zgYR+fZcPehb49HihSmpUh8fgInYm3eDQ3oIRWmrNMsoa/apa9QDQ0Z4WIk35yo
 37sQO7m2TLHMslxAUz+Yp13PDmptWF/aoLt3RCf4fiYZ32oU8NupD5PW7cAKvxZgnQjrXQn+QvS
 bAuYcLU/mzKCvyH0p6q3h1fS1vXzOkQSxvp7/LdCBFLt/C3/FG1Krm6y6RoYNoOgLSmGkTh1ej4
 4demZzHy4FG9IWd3StA==
X-Proofpoint-ORIG-GUID: qrkY_ErYuo7fwW3OJ-_eaXjrq0vmtwAo
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 suspectscore=0
 lowpriorityscore=0 adultscore=0 impostorscore=0 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300039

On 11/20/26 2:41 PM, Bibek Kumar Patro wrote:
> On SM8550 the Adreno SMMU GPU TCU is a separate hardware block with a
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
