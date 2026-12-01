Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796140007;
	b=bVg68RzhvJqkYXrhxuJmQVLFK44TcgiOtcmdy5wLjCZKrIEM13egrf8cec7qLYpgmrmL
	 JsZjv7gR+1pnvPa1o+nDnYorrIu8sPihBZbwhpEwR9iYF1Sag1erVjI8zbic/wz8M8XTp
	 8s/k9XWRgrvwbiNyuzxY7aYzyo9cZ/YR11Xu5YdbejY/BFYP9pc4ezic9shazxLx5NwMG
	 txY5JZK16pVvhbdQXhbVl2a/oQtLL/PPhuZVKc0alLNRwbeDzb8+lx9M9tA+wR5BE+u14
	 xUJ8hgZ1JjX7mC5FPyMrxg+LizRN5xHTcDhtV9k2P/+U3x3iDdp1L3ejIjYuaNvojRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796140007;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gtNWFxrkSpaJF/yN9sblYnBlyb3mMvwnYh/dA5se0yw=;
	b=pjOdQhJW0yIFhMpWu8k/TpxH/GqQ9QeqVphSDJMPaabyKHg2zM+3xOktlqxcbQMCoTtx
	 E8OkJsX5LOZwFwT7MhlqU4kQOlWnlvDN9SMfef3kTI4C5WdeZ+gtD2kjoQkPgkjjBtyIq
	 ZCjUXt2b83YKwVdqaGenqHBYKRXwpmqgFsW/bnazPmfTrcl5o1JqqcQGbuFrv9aESE120
	 JHVEG1CLWNI3/0033ADcsdG7YgKuDgQgkPIa9QviB0Y3MOu6z5aKTD8aZinhqbqYR94a+
	 m2+ukvD405/7cgrE2IpI+tSjSnIrFlp318xpIiflWE58QH+Am3agQ31TDJHZHVKxobQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hnqKvYWY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=drRykbfz;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD222606A322
	for <iommu@lists.linux.dev>; Tue,  1 Dec 2026 15:46:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD222606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hnqKvYWY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=drRykbfz
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F6mQ9085556
	for <iommu@lists.linux.dev>; Tue, 1 Dec 2026 15:46:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	gtNWFxrkSpaJF/yN9sblYnBlyb3mMvwnYh/dA5se0yw=; b=hnqKvYWYrCG+TYS9
	wzhaTAP6Z5tvlBFw3v95vUyHo3p0HE/JewtPGBW5t949+35qDCdKmenCJJQiI+M4
	bOxnzGMev/5XEPsk47MGBruiZGkLOP9DjDTZEaYs/bmxFfgHVubwkJr7Nvd5CVCC
	oxmubjsKg0+lVhpbHk2s/eXy/PKx57V84kIcWGsJ+vZsrU8s5jSrN0scFOG4ZS8v
	97yZqKUTa0cVbVvO/eg/V04KoXKDavdwhiDeUSTcy2iYFonJ4eO57U7C5RlHfCyu
	PbV+zAlZVmzryBssC8YXdhoZ4ehwNRedjcfFWKr7/q22QRi1mA8PNjEZVK75/gE1
	Sv3Xuw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9vw79528-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Tue, 01 Dec 2026 15:46:44 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9495f7e03b9so114444985a.2
        for <iommu@lists.linux.dev>; Tue, 01 Dec 2026 07:46:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796140004; x=1796744804; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gtNWFxrkSpaJF/yN9sblYnBlyb3mMvwnYh/dA5se0yw=;
        b=drRykbfzkqf9OSPyktVpDluG1EVWJjUmquHHitJ6B9yTPXk6fx0Vdl/0/msowCaMQ3
         B582LbNR+ouPfo/9H24AbfjLkAzl99rp1RaO4dBVjN8ptXxW916NtKsxxuTriMsd8g7F
         Xx94mqJ9JoNtd0DrXLjuVFtEVrCYwAr2uZS4jCL34Ubci4A3Gv4KOMvEbOvX0N0H4M8a
         kqbYGz+Fcbxlu9p+O+EfRutRrJZ1dJ+4wdW22GnkKB+2HLbLwbzomEMb9TlK/LWT8suO
         Nq7WuAgDMHRXP+tizW9KBXldkJzJd/l+gOnPiRAOmYAPmT3QBDUhSCo9VJ49uaioSyxS
         LAmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796140004; x=1796744804;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gtNWFxrkSpaJF/yN9sblYnBlyb3mMvwnYh/dA5se0yw=;
        b=0QCuZE1gATMNK8uff6ilANtja1tiyjV5pjopbnQMdIJnL/CcoPRPk4dXZGOJ450Og2
         sLTQonV/BW7jZynlMGSO6z4AKFM0vpUauHlU2GuGTiepHmhV8FcbbOSQfm0QUrjPAL43
         R0lB0bQkXo+pJ1nPq1iilPcVufOOs/oskyCfO2PpEGVw9HJiNi9PibY3SFbfuRoTK3Lm
         LOl5R/21H9RltGIrOsYAPWfBN55YYykuV8ObO9gx9qFyRym0sduTp9ZoNpE6EM23nny8
         ONHjJOE3fNVVXkAppGNC0WsZrirWY1AZqztQlFKvFnEiYW2wPOcaOsaKAd0SH2LZ0sd7
         t25A==
X-Forwarded-Encrypted: i=1; AL+hErFfGUv8zBfuFwA5NUJSvXcpetMrIMwZW0CTtN9SzaXPURNSe7dmP59+sKWM8P/qe91laELRRg==@lists.linux.dev
X-Gm-Message-State: APuU4Z/diXl1YA/DhzUffqdbfpF2J+vtef+U0A2BbS5Eq03A11bS1Kfp
	w+3daVUbFzV7kfgR8dNIQSOvj1/Vxaov/HFiZN199EsRVTGODt9wWmNXFspY1RV/rlJbb2S/2uV
	+CHD/hzu/a1sfOl1HqcRpGSYznecbz8SFape1cZYikwfVT1hCW6k7XcqgYA==
X-Gm-Gg: AZFdTZcUIOtb3MhFbM+7C/qIPRVMEMZbwURQiXNIb+sSg2dw/v8ATqQ2lWUaPa+laLt
	GtCsE4cPdokHUHQnAvNGhEVrX8CaqVreHIfUYdT89QvnDutMM7DatR0pKlE6m8CJFq6J++3m7Kn
	WGbg7GRdhgfBxYGmgBL3VZOMoIQl84o6MLq4fNgnIBlc5OrlyjAtPobpGtKe3N1i6TWjqb6eiHQ
	/vVXN2P/FtkTwmn8g7UC+j1UCst15QNiWGzfb7PWZ09KKH8WR6k6fgk6ucme+XGcU9SQEI8WpJe
	FYEVJhIDTNATEI34MvMvrYwIzR9q5JGm9ORgNaVwHauaMfZtUd0SPZp9Z10FY4lT5kPX+VYOPfy
	5xfcuQpGRHBH3ahkHGlXTvLKojvAZymgMRSIxuEzMOx2hLgDZqdvIrIWxCRbS4oZIcEzoRw==
X-Received: by 2002:a05:620a:5632:b0:949:a1be:c22a with SMTP id af79cd13be357-949ba9dfabamr6238165785a.3.1796140004121;
        Tue, 01 Dec 2026 07:46:44 -0800 (PST)
X-Received: by 2002:a05:620a:5632:b0:949:a1be:c22a with SMTP id af79cd13be357-949ba9dfabamr6238160085a.3.1796140003467;
        Tue, 01 Dec 2026 07:46:43 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bb34386705sm7735535a12.35.2026.12.01.07.46.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 07:46:42 -0800 (PST)
Message-ID: <68645a6b-c394-4f0a-abb1-b130ba858fe3@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 16:46:38 +0100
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
Subject: Re: [PATCH v5 21/21] arm64: dts: qcom: eliza: Add GEM_NOC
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
References: <20261201-smmu_interconnect_addition-v5-0-4d22c4b85e30@oss.qualcomm.com>
 <20261201-smmu_interconnect_addition-v5-21-4d22c4b85e30@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-smmu_interconnect_addition-v5-21-4d22c4b85e30@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MiBTYWx0ZWRfX5xxsXgfPuh8V
 kZCve3IlncUqCLhaqH0ZfIYbgm8CrqaaqI9TPaREuCaGnxJ+9+4uDRe+ZZme97TgK3WYmMdteZ8
 W1vYBbFJ3V86vifUruEGK8XGXzkX1gDXwxRMbacPKHwL5Qt0d9hssj1MyxJTMIhU0qW40OmfijC
 NV2ED4EogeoPVzBntDPM+s1pjcxJSutR2d0od64TzHJ0B0AqR7gp50g9OlEON7kfyjTBOStwZ++
 mM9tJGLBql2yD9A5agLYTFJETQjBs0nd8HRwH/Xa07bc/8bmnm9cGCI03BAz4MaMgZPgtpOIAN4
 c066aiYaGE02I5UomAoDYCeoRveeICf47R9aR8AObWA52bvEYgil8Ewlw0ZkDKIGhOc0sRcQZBA
 ZrHVuB/moNNtGVs8pRDfmi5iJ5CUobG0ba+Z/T91KRbs4cwMIAvQgo3CnjGpMrcxl52kSEIvK0G
 8nSaP795Zz91jIT6F2A==
X-Proofpoint-ORIG-GUID: I31rJcaGFryZoXANHRvBajGg7jIA2TSi
X-Proofpoint-GUID: I31rJcaGFryZoXANHRvBajGg7jIA2TSi
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MiBTYWx0ZWRfXxWRdGGo9FrLX
 i3aikSa70+Vu5RoHUXgkOn34GL4Kw6mTZ2b9+4ck0gsGpG0X8Fh6Vl2x8GDyaYjlGmGcjpM0CqS
 E6sFHJWWHSEuSm2sANbZ44ICr1db6EE=
X-Authority-Analysis: v=2.4 cv=AItH9idw c=1 sm=1 tr=0 ts=6b0eebe4 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=jAy75CqWmSRsgNc4pWAA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010062

On 12/1/26 4:31 PM, Bibek Kumar Patro wrote:
> On Eliza the Adreno SMMU GPU TCU is a separate hardware block with a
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
