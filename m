Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032279;
	b=ofsAOssdPbCO4fu8ymDAymCO1ExnvOHCB63QNEdwELG7rvXewNJveYGaZteIGt4kYYbd
	 TR+HapRqYYt18qjQceyfuGIaOVk3OQ38mj2q7es7VH+CaCgOCDr8Kbsu03/rpirV+l2BJ
	 E4V6iPQw6eLifVIaZHNl+CdFKhTuZpU9oHcCTSUFMpgyn59z7AohHEY/UVObpUJRR8dLJ
	 YSy60nW/AYP8eGgyW3wP6rYnTbIvvE1GyYis6kyZybzNBOAPHal+sGM/LxfanReLVrI1m
	 cd9H4tXEX4jT36N7tq/oRy2e3gqRYCXgcjhq7tgA74Ryl9GXS57FOwjggiJ0AYcYA9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032279;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gKueIB+oCamC/qmniVZEZpHWWa3R2s71n4utRgNXcV4=;
	b=1OOd1Kx1cqp3nKGSdYkrEwMQefAqxKOlt2rClBZT93QFVmlM5BPHI5/XXsqRiZgndPWd
	 O+TRIrntVh4MPHPqELxMhEIbayrG3j3KTIusPBt7NRYhlhBkRebiJRUuBKmMS+yz9yuZ1
	 q7kxI3PnaCx8onN7TzjTADVW5X/rqEXk9zaB08G0Sg8IFeOlXvGzRhESxriWBVAWxBbsp
	 5cSYJs/EC2M1J3G5eQSIyLVsDTXaneM9pWF5lhdmHbB7ytE+2jxT0nTuRxEqbUeMUWx1a
	 NK3HAqQodPc0G1hBNqYc9hi2/4l0dGw6bm2A83rstUc+M9pl7amDwlJ70iPxAIiVjUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BYVpoAiC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LcXNN+FA;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60367606A690
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 09:51:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60367606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BYVpoAiC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LcXNN+FA
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9V0EH2004036
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 09:51:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	gKueIB+oCamC/qmniVZEZpHWWa3R2s71n4utRgNXcV4=; b=BYVpoAiCxnutMyHg
	WF/epduMvikTPWpzxS+oj1Lda9bulYrGoeNMtX7WRombIrdSsYAaRhCWjQNaSj0T
	NepVGmAqNlCNE5V4OdDQdH3gOaSgwd6xy4EpHfi/5cXqD0FpwN5gyMhy5jNqcKL5
	BOp1qK33XNkAKKdhlSNbu02J1xDmw6sAqslEfp4+NWSUOm9u3RrNqEg9tq7vJrE8
	cvnrVnI/ykLX1SOgihtq8F3GO76/u3f273MM0V9VmiaQ/jE5QeAPfb6ytG8wnef+
	SXdBisBTnvLqr1W80J8su8L9q4lXDLkqyHOBu/gApQ6VenOtALeqwCAqLtp+Plor
	qv6efg==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9477gqdr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 09:51:18 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55d2d54356fso29632461cf.1
        for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 01:51:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796032278; x=1796637078; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gKueIB+oCamC/qmniVZEZpHWWa3R2s71n4utRgNXcV4=;
        b=LcXNN+FA0GU56yZ16uiX0vh8kU57grXAqMdZpBYgkeSwV93cYYgq6emSTr5HAXeY+E
         LxWlELqEye76uRHqYhKRZTH2TK3x6DEFftkkwWC/5xoodR6ah+emNlrs8KNY/qaY2nqQ
         PbXvaSsJ++txNOHNByFh01EhUmbf1E/e6G+sntLSjUXnM4DqaulyYH3iaSDKnplVX3S9
         eAQ+OJcb+x/Z4o5zNTa6I02HffSaAgURM+WzFnMcKmjEOZ3vis8jym5IF/Pt5OpAL1wI
         ua5CiyZoXs3ysC11pogjZKaiDl9CCBEMyN0nUFARX8N0hKHBn5ao0oylEsWJHNwWASyV
         eyYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032278; x=1796637078;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gKueIB+oCamC/qmniVZEZpHWWa3R2s71n4utRgNXcV4=;
        b=RaP7eSKWPc3Vc55O35cdkDYda6wK4/zwVPvXeUyXcid4/7L00j8KnLInb3LB7VAIdU
         8pKMBzD+LHuGxIOApu0+SC8h6zzmiLX5f9Ul3JY8EQi3mL7yPpwzzrWM0oEBv2rvRcs4
         fsglLxr2UiuZF7sY22gkEoufo9Oj2GRf40fnFh80TSqgzS6xIpAytUGi4yB5X0rmiovt
         MUduk+7ERU3BOrmyf0YFHvjfa8f0aCydAUj/vnuUldbuh1tfI4iTCsce8SFkcDd8h+UD
         PXrlTP8D0k+rIeOn5kDpBklHRVUAGuZa9E4GDMlyLP6VkizBSxSPlaxyXsTCC057/TpD
         FT5Q==
X-Forwarded-Encrypted: i=1; AL+hErGZJzZeR7j76Mg89UXTpxyxB665PzpYm8HePcXFOghyQ3WkgK25bd6oyz9KqTB3fdGAt9ivCg==@lists.linux.dev
X-Gm-Message-State: APuU4Z8yic8GyeFRB7qtoje6qLXpPaMPLsCJjAf/JYf0NSFlQgzJHiUF
	Mh6l8n4A2MZdY8MdrJdv4O7mEYkHYBQCav4pH47PuG1yUuDoNU8Li3pAHBksP37oAOYc5TlExKc
	3+NrdQaFoK/G4JcogKDL9Qon4aMC1yQlnhkEHKJAmHvUGfjLShFBnVXxzkA==
X-Gm-Gg: AZFdTZfn3wxk1EBPyTVS8p+hqKkOn8UaIHFowHeeV3yUx2bUEI3emiIoskbSkxbDPB3
	KzQj4ReqtntGdeiXxWKZw0br/ZYKS5Bq5aOHTylb/OxDlKmR2XJqa5FX4vBhC7i1Zbnnzcjwb0C
	z3BDi1VUsXpRtHTLK/uCHw3+gCYUP5YhJSWyxRLK83s11wXlmrtglbvUI/+O+Ji72nlguBYC9GE
	siMy5B4tHDTCLFGg1ZtC4vPs5ir+5u3gKyfhzMyxM4Q2ifdhQdpw2CtdGtF8iUOsfiUKXaQJcpD
	seTYkLRDVdystaKYt92H6QWEmLPYlvPmBUQwrCQ0hgesXo5NQ3w/NZWZA+skypLoLBd0wpqr1Zd
	qSdWwlk4dBQuzjSAFqD+jNm38yNs7DRPEOm/LO1y6uYM95pOZAS9OPWF9conuv9XHxAZ8Vnk=
X-Received: by 2002:a05:620a:5408:20b0:949:ae35:480 with SMTP id af79cd13be357-949bab50fdbmr5806123385a.6.1796032277604;
        Mon, 30 Nov 2026 01:51:17 -0800 (PST)
X-Received: by 2002:a05:620a:5408:20b0:949:ae35:480 with SMTP id af79cd13be357-949bab50fdbmr5806120185a.6.1796032277135;
        Mon, 30 Nov 2026 01:51:17 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae8db37sm1133720266b.35.2026.11.30.01.51.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:51:16 -0800 (PST)
Message-ID: <45df397d-bf52-4c2f-b3ef-74751eeb7c96@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:51:14 +0100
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
Subject: Re: [PATCH RESEND v4 15/20] arm64: dts: qcom: hamoa: Add GEM_NOC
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
 <20261120-smmu_interconnect_addition-v4-15-be30526391d9@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261120-smmu_interconnect_addition-v4-15-be30526391d9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: WEMAWtfLCDU1gySegRcgDw6zzKFl87Df
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfXzKKTeEO8gBuK
 evgUsRXfU5WVQTbKHjVOLPxSLgb6TU2Bqe8WuINCQeGLu5Fa0hurk1QOfpi3t102rFm+idxthHY
 h7HFyegV/k0tCGwxsf2HfDMRWPhRIaE=
X-Proofpoint-GUID: WEMAWtfLCDU1gySegRcgDw6zzKFl87Df
X-Authority-Analysis: v=2.4 cv=CN6/zhrD c=1 sm=1 tr=0 ts=6b0d4716 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=AOp_SCdKuZT4TQ9wWcUA:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOSBTYWx0ZWRfX6URWAlk9uGP+
 CeUF14/C4dnHtdGh/oNTBgKpP/9SA2uI6yGk1hEz22WOC0quew76/s0buS1M8QfA7NICfzFpiFE
 bhdtNANv26XXZPhFI7F0YY+9kbbAK6YbpP+V20g4CbRNS+j5olO7U0oluIKPedI2oflFsx/b4zO
 Hmarlg3AKJnd72ux2BeSV3Zn8gos412+hyqhfdblCfHTtc88taEpb4qjM7mCKSXSVnhXCAFh+66
 4qo3ChpE6ockV+6Esf8ic8WtqPdGyU9KP4etccEeE71F7tLorYYnpBxutLsZsheHf3wcFpOBv2k
 sYtz/ZIraOwjfuXGi3J7tGC1RCSrbv652BKZ2j+q2fEpq62pIRw5KXVBCO1B16xOR4nIFgsywdu
 vI44IXWfNyoiJ2XznZwYJpmn2Yw2TLj0QWm+6klxSbP9VytLWHo/N8YURk9hh7MBXgQJr37lZM3
 oF9XwGlUXxxWxJQ97Zg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 spamscore=0 malwarescore=0
 clxscore=1015 suspectscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300039

On 11/20/26 2:41 PM, Bibek Kumar Patro wrote:
> On X1E80100 the Adreno SMMU GPU TCU is a separate hardware block with a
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
