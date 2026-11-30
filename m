Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032272;
	b=ZGguaxozUNsU3mLJoQVj5hSkT6fPgoxgSn/glgUiP62cT3FIFS/ggqdDtpxloOaWYu5q
	 snCw5cWBrP8p66mrTNRQicw9rPFPQCA+W/bKUHXqJE8QJ2WkGfHvCHqzGxRgxg6X/pihW
	 Ta90JPfB4F82T+CHIxu4ae9TdlQzjLO/CyPZvBIrGFTPySnCbX2OUGDHV/N6igPfK1fyb
	 BjVpQYOy544nyUqhPhqaKT13IoUSx+4wudY5ERCRc/LexyINdtxrzuCYVm6hF5KRoKF7D
	 cY7k0StQM8tRSym6JHdu0gd6Yr0eSh3Vzo/FrB67H9NtxojcfA7WKUcCIRM8b2wmeYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032272;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xhcFdNz8G1+w4yScJeb7cVqHvVwiBHyEIy8v4TRSi3I=;
	b=1KGlsaSFLLJ6D1m0E999uur23/XBasJkfH7bRQXf2KZ2enHyu3NXqrg0MBBF5YnKD9l4
	 KM1jlkB1UQY+8EkXSrWh4AUgcfg3pWz7b51IchsCud1S7LazJYWW1pY4sUgbVSkCp5gNt
	 kNLTgmGDFC8oafY4CE5vdeAzj85VtOlHokZnaFa+As67BilmweYjMDYfmGscqBgH8CkLg
	 tsXvKXCh1+LeaoHilpmAT1jygUK7qK/VGIg42DVQeGANf9bjfgph4CPIYz9CPMP5q/Pt7
	 jy1NF+MobuqBrdAaiMSmw6O+rjkOSvz73XgM/vSFBuTsmAT5iOAvqwk+E9MAvJo7Xeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FmRYOpZo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aDI7WzJe;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E99D60A262B
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 09:51:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E99D60A262B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FmRYOpZo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aDI7WzJe
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9V6C61866239
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 09:51:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xhcFdNz8G1+w4yScJeb7cVqHvVwiBHyEIy8v4TRSi3I=; b=FmRYOpZoiputgYnq
	E37JSbJ0uRFf4xdYKBpZFWprTB+OuyQYwCsb5U/eMznUB5JL7JyBmPEL3k/a1gzx
	l9wV4N53Z8017+3ZmM7JcJEfJ+1sGwh9n2vD4YsuImnoDO4f6e63DVONVCqB85x0
	kI/gTszZkvmFVs24SySLOnpnoezZeNWBlJkDUK4Z7CpdKNgZ4VsUsVD/xM0M9jri
	FvficSUU2jBq8muWK9AJcaDFZ09evE9PyNh1op2axpjg8/gEgSpUNi05ExnAL3Dv
	4NXmQ2OPdfUQNuZUuFndFO8P7PLHd1P9iGi0eSzLfEgz4oCUzvhLoQyJ3+kiYdiq
	uDtTcQ==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7qb7dqkf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 09:51:10 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55d3ad11f50so14354411cf.0
        for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 01:51:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796032269; x=1796637069; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xhcFdNz8G1+w4yScJeb7cVqHvVwiBHyEIy8v4TRSi3I=;
        b=aDI7WzJeZr1TvJ4hZTrld7K5LKoR+MUosNpLq7ewE0HM1yhg2uRd0T6n/DfGwFctSq
         9mX0YuF19r7+j/yisd4bU41KlgAdN+8+lk2BALTZiv/xnmJJ/uQWfEe3F2G7QG/qemvl
         qbXTliYaeovQZAH6g5WJNBqv4gUaGIfJ9cMAkpdrUvIY0akWsD3vQkvkURSAIa90BNZy
         QH7EM07GwmKG+1VnZ75b1fldR7OiucwmAVf+JqWR4H5XZ/gsJF/NYlpzZrcW05vWeRIF
         8gI5lqv7UM/d3Tc7/s1QcRrKAau1tqE7dYVm02mH+SkZmWOQAHKf3G5Ji8ce0GSxVHjK
         R+vQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032269; x=1796637069;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xhcFdNz8G1+w4yScJeb7cVqHvVwiBHyEIy8v4TRSi3I=;
        b=f6B06t+IcLJ0KBfMoWardZceHC7OwlFuJJ8uNXBVBs44+yvsISzjViog+xUjrMvj0K
         BL8x+r2P6jrN/eHG40ifKYvYud7GanvX4WUyz/NGJ36kQNYLQo/sr1GKui1hEtUiF9xi
         K/G5CRKC4MHgHEyquuwyAzTO4HWqwtBxpJEnAjBDKutnDMi/PFXTZJbzaOSlEMc5MtvS
         /5iEPf3TLhfgR2WC43WwR56sk6Nn1KX1rfUH+YyusJxBGYoQNeHnHxmQEXCdoz+BU9h+
         u3NkFaiNDr/cTnHQKRimI32H4xSWofRMp/oOs/px5BfiSqgssBk+I0IDMw2QAKFmUYgb
         /ZRA==
X-Forwarded-Encrypted: i=1; AL+hErH0Ifzcj0b1SihuMYNED2jjjKQ54h7mSiidKJpDr3WkPc2CCEjs9XmaHt4pYmoHcXdWvnJx0w==@lists.linux.dev
X-Gm-Message-State: APuU4Z+gZzwnzTkk1lr9+p9NZNXcqAF/pY342qQZtgoiQi48Lb6iO2Fg
	EbCM0PS9umTXzo2abSodEgIX/tF9CfS0kS6USdFImb1ydQsElXPgThFV+rxC78svZ/zX1dBSojQ
	EvERIUwn9L4zJqOWU+4qMWBcs/bzV0LqwmrJXC+wK9+ou5k6+0UfT08GjvQ==
X-Gm-Gg: AZFdTZfbjcsFDN7uHrnhhJ/OxPr4BWfcm1RdOHG0Zw/2kXI+cpP/Z5v8gzGfhAy/0VG
	T5Rr/fgKeayynyVc8LVmnF/COQuX33pAZHxEGkBORGpYi+ZO4cue03pjazPCLU7J4OWoroscJo9
	Z6f+HKFsW4YBwTyT1IpQ2KP8X+TBW45HWpEM+JPlVKh2g9C7RFlUMoxF9Xu0j5438IMlg0QmNwy
	afzgJYzr3Ubdu0L9O6n6yaRL5o00ZeaisCrBle0vUSEsYiawBMjDrMSKx4F/dN1E/FLf0AymrXG
	Nr24UufUvI5Rr4Aqlf10wl9LRp6Avys4SO1gDdCvj1fz2WAaRybVfkviHAB+OVrWd6vcEFkbX7m
	6VuyEtP6zWF/zVXGvojpM4XE5DeZCxMqYIifBFQ+Qv1gKo4cFq8J4hLHoCJ6h9J1s6dTIuqI=
X-Received: by 2002:a05:622a:ea04:20b0:55d:3211:e2e5 with SMTP id d75a77b69052e-55d76740b19mr583465771cf.0.1796032269513;
        Mon, 30 Nov 2026 01:51:09 -0800 (PST)
X-Received: by 2002:a05:622a:ea04:20b0:55d:3211:e2e5 with SMTP id d75a77b69052e-55d76740b19mr583465381cf.0.1796032269073;
        Mon, 30 Nov 2026 01:51:09 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8db37sm1133720266b.35.2026.11.30.01.51.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:51:08 -0800 (PST)
Message-ID: <b24e9e38-e54a-417e-895d-2db5c101b444@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:51:06 +0100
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
Subject: Re: [PATCH RESEND v4 14/20] arm64: dts: qcom: sm8650: Add GEM_NOC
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
 <20261120-smmu_interconnect_addition-v4-14-be30526391d9@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261120-smmu_interconnect_addition-v4-14-be30526391d9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: 7E6XIy8vQ9TSCe2HE4fnSiyHa7nuId79
X-Proofpoint-GUID: 7E6XIy8vQ9TSCe2HE4fnSiyHa7nuId79
X-Authority-Analysis: v=2.4 cv=VaBir1p9 c=1 sm=1 tr=0 ts=6b0d470e cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=-6LNK2qfndYdNMV3lHIA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfXzRzUv0FdF+/5
 VgoFcCJkCyrex6aDdqm0diTHjSU6fdETPowfHzpTr8vlbu9DLtiaV4A4K9H2qXv+cmzPfv1Kduy
 wNwTYZRWS9Z7/oZ9FAyeQmXMkIGcQIg=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfX/OIFYVhUlD9m
 rugizC6SSvhXNf1IjQrp4myb1vXn+BeUiT32jSqmzcjiSfM1UHlPAup2lumIk/RvtE0hdTETIXB
 AZELaSuZBVQsBikDpX4OHzLMzzI7bYE3p8lj56tp1NsY48D4L9XOFtZHpDVuFvdOHYRgx8uXfzo
 6ernnvO0Vdp1TpNPA/XfS1zY/QerKvh7b6JMI3OygDXIr0Jx7lL51UMSGO6KvZHNVk18z/473bh
 Le8h5G3gtSCtbAjtCO2qpBICqa8YWJvh3a80pRQBWZL8ryXJQhLoH95SvEbF/VzS6WPcZcvfLkB
 XApk7QMnjV/w5eezn130/dqKuneqVWjlG+FfFS+gDXoSp4+43OEQA8GtCOglhgTOa7bJc9NPInQ
 F0KNOhzpcBLRqE+4KDeJwguZAEyIjp6J0iWiWCIPpkLHbUJFzKPOkAe1MPOk5y6JFrDEH7fBsw3
 Ia6G2RJEzlznlZilC9A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 priorityscore=1501 suspectscore=0
 bulkscore=0 phishscore=0 malwarescore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300039

On 11/20/26 2:41 PM, Bibek Kumar Patro wrote:
> On SM8650 the Adreno SMMU GPU TCU is a separate hardware block with a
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
