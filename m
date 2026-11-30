Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796032168;
	b=lJvo9FMoSKb3G7GSvEJ7iaNWOMUPlK3cvfUAkXz2iDzx/QGowV1cjgcGPnGuKRqNoxB4
	 WsXtT3+UIS5R5mP2co9HIR7PTfdtR761PeB2tiFcOwunjAn8wEvCI7fru0d07XitHr0w8
	 vlF4ca+8bXXGO7SMW3iZa6PHoXPGI7f6WkXxOm/mKmsn3cDgtDvxDnAmUfJtdrABx8e4S
	 Pwht77+Fof1E8bs0Eaa+lVYmB5j3TSqJuS+nDG1VkmZnkRMZ8Iv16+jS7denbxgWLfwRP
	 jVU4Ob4Z3jtvyTWVylp5Tmy2ZuLaQaLhXVBMtS4Te/Dvf03yNIFKVxR0LvWwRiMHDUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796032168;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=fim/e39HPuNkC/8afQ6PlE+Iu8uI2o8Y/rgiNh+R0Cs=;
	b=sBqoVhHE66CyKiFG7FpoPcUmAQT0RiGqhC7lL+kmybxD/SRJ9pM5y124p3HnNOkMjsmn
	 OVRFgig+GzKykuSPguhVxMzb1sYyxqr0c8pRF6c7D8XElp2s0DCCQIzbpbMGFYCIXwdwS
	 WC3EO27XYxAG07yRI1k7F2EqRmVFePbyKmRofGjaZ09BHEjBKJW9wB131jgqXO/5elIn1
	 3vzC0buaIdUC3nBVEyA4k3VCC0vknaw6sF2N1M0zSwSwdLUIJwwwuXJNCn3BcPHTtJKJb
	 JWuzfWBgJ/8wwt7Fw5yX6R2qXrdB2/3u00PCILaZ89yiREZ2bwXs9C+zACAOTUdWoyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="n0Zj/bOZ";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WVU+z3Ah;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 035B9606A31C
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 09:49:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 035B9606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n0Zj/bOZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WVU+z3Ah
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9V7T81866246
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 09:49:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fim/e39HPuNkC/8afQ6PlE+Iu8uI2o8Y/rgiNh+R0Cs=; b=n0Zj/bOZvkuJ/jx4
	SW6d0SV74DZeBq02EAOxxTab1jkTH+JYof+NXDQAz0HGrUcAZ3+a07F7QFSi9391
	7VIh+Hw10u01yHutCjynAqJW4gDr8nviI5BKI8KsE4KjYZY9rY4SpClkPwzt/ocu
	h9CduUp7r2d7UQraRgrbynWsG8rXADYTvRgR1UEvx94PF1VHqKs6is/901oK9Dci
	30obl2U9UcVpS7+RUc8MLxgxhGJagZWafGj1iV2sLGV7DIh+dbDzDCKKRNz9ued9
	CkOjBdEkKYVX6v0r+/Dw2dxkVvNbFBHx23KRF7cESuqGlq5MxW+VU/CUJAINmLbf
	PNuAXg==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j7qb7dq88-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 09:49:26 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-53630cded29so32397521cf.2
        for <iommu@lists.linux.dev>; Mon, 30 Nov 2026 01:49:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796032166; x=1796636966; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fim/e39HPuNkC/8afQ6PlE+Iu8uI2o8Y/rgiNh+R0Cs=;
        b=WVU+z3Ahkm5g1L2QrVqV/L85p8b8RrDa1oe8+rZ+woSp8WEA/eHWW6ifZLy0KM4ibw
         8nhe7bPkzPjYVACihiiBjqPQP9NlQLYUYvBqKhiv187Hd047pt2ipslix6JaosTS1k5c
         q2rwDfFJROPwKER/rClWSIn+COZhmYhSNICiDDA0JviwZU4Oa/rm8fZTov3DytBIfVLh
         0m/70Q+2ddtagfTTRDs47p0mju74BJ2uYGcWYdBZFAZ7hsemxZMQDPh7HguyyuHrMW4G
         cjDzs/hMwPDAahTg/XVdyJFe14uWaqIu5zJZAVinK0x2lM6wie4izVK8+SrpFWn4dbBl
         WxTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796032166; x=1796636966;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fim/e39HPuNkC/8afQ6PlE+Iu8uI2o8Y/rgiNh+R0Cs=;
        b=bSoUOc5/NQGpBI8LJGxWvrBk8XI56ofXHSCGU0ozg/kpJ7JGLKR1HENR8jeIY0+VuO
         cQDQNdjrSncdhLkdeXqPVKPWNTMgxlZp28GS6cOMPQWsFnqmCs7KZQDkPsxl0AAHWx2n
         c9nmWaTw23z8QUtE7+Qs1CJUbmSZKaycuUcIyyQPR8gcaui9ai3Xzpws4oUoBDMDBzs2
         dv86sBkV5XCUZpdh1L7iN+rltbthDZ/VD73N9S17Nfup19aFiSJiy9n/nbHX+WxPsyxj
         ouGZE4fd6WTlhWyewdTBE81r0IdywUeOZ02DmWCBYXIXR+RduwGQo4kHjsabv3lpLsvl
         vWeg==
X-Forwarded-Encrypted: i=1; AL+hErHnBk+1uCmO+GCbv9v4q9t5gINuj8SZD8P95tcU4vKGfLFvTkAGaoPsxPZuZYoXPxlDA3FF3Q==@lists.linux.dev
X-Gm-Message-State: APuU4Z/jMsUxr/yIKc5p45J0kdv9EgGV4+LN3HFFRAJGgoiGawYQsImk
	VUi2jCsKuw52JvTe9coLYlaeZeSkejmING7gBPjCCeS/rOPw0XqT5YEkEDcJUD1rpDLVRQvo3Y1
	ykUa/yMe2bMHiOoBVUpROGkkF+lWeLCkmVwMbauc9S9PT4tnZPbk3/jovGA==
X-Gm-Gg: AZFdTZfb+bzMXSvPETZ5/+SOYcB3KUlScswJoFVir+fcBmZ2maK856gZGbsEuEz1W2v
	3Z/AwfqDy+Tv9Ksfsom99YZUPtkAQhF5VWy9MTucbOlVdHQs9oeV2/n4kymNcNQGd6RaMsC3esP
	Xn5Zc1mZeQyhoWvR2tbZPlf7uS4wnU5/sJdIvYzuGkZ4D/t1fkBXJE0Ef/VF+EPTBCPgyZpbIyO
	Q8s+IpUTxN/iJAvr3Wjp6bds+wCqF7ghwq3SQllfJitFHODuFH3mxW+EE6aUunWqkZQi6qlqF8R
	5B8heivswIq01CDyyvqyWmc4Sx12jkAg7lbTVorDOXlVqzm8rLEDvCCGAs7R8DGx9eB32lmV6ul
	5VxqGuT1aX5XC1QIw49VnxWMw3u9rB/J3u0mqefLleg4neS03OOh5Wwr279ap7FFxnbyMAp8=
X-Received: by 2002:a05:622a:e31a:20b0:54a:a0ae:795b with SMTP id d75a77b69052e-55d76a3601dmr557166591cf.3.1796032166355;
        Mon, 30 Nov 2026 01:49:26 -0800 (PST)
X-Received: by 2002:a05:622a:e31a:20b0:54a:a0ae:795b with SMTP id d75a77b69052e-55d76a3601dmr557166351cf.3.1796032165907;
        Mon, 30 Nov 2026 01:49:25 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51fcffdcf0sm160251366b.26.2026.11.30.01.49.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 01:49:25 -0800 (PST)
Message-ID: <5417eda9-e125-47cb-a7e2-df00e696d80e@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 10:49:23 +0100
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
Subject: Re: [PATCH RESEND v4 06/20] arm64: dts: qcom: talos: Add GEM_NOC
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
 <20261120-smmu_interconnect_addition-v4-6-be30526391d9@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261120-smmu_interconnect_addition-v4-6-be30526391d9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: eOuIMfMbNlAUJCaQafJ_wdoUyejSiAbK
X-Proofpoint-GUID: eOuIMfMbNlAUJCaQafJ_wdoUyejSiAbK
X-Authority-Analysis: v=2.4 cv=VaBir1p9 c=1 sm=1 tr=0 ts=6b0d46a6 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=llHdCVt3w6ifLJCDUH0A:9 a=QEXdDO2ut3YA:10 a=zZCYzV9kfG8A:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzOCBTYWx0ZWRfXzd1h6erGdtAs
 uq7OkJ/n2xgHDEW00t4n5TkGqNVyAY3XLDNnLMlY0LHZ65h20WeR9zJeh+3Frm8mki0PU+DZnt2
 rQWs95tNUsHtDiZL2eAuSPLHqNtst5U=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzOCBTYWx0ZWRfXyiICHay+4//D
 2ei6QvlOxDM5EEBncDs4kYXC97cO2jno8OIHIywennnet7i29ZNOytxicxJs1xt5oet47Hbc283
 +zE4Vzae9XnAETQM8btwR5HS4U/3FEL4wn2u/Yl7StY3zzBAaCA+BmaMyXvAwZoc/thMyccTO80
 vEBfHlZQ/1cET0uAapkvjy6rhoFCl7wRYbOUqhvyAiD/AfLz5zTvhrnWWzFCP11RCLFUdroFi3k
 p+d9CJDCP6BPXrkLoKG143YSgriBPRfXofJTnQNEGUOmH717O3b8pFlxs8B7ckL1QcnY4dRYeX6
 RVDlREiSO29P1EYwgmmgiy+xJe4KvZm4Qf7fNVccN5MtfSNIhbDSoY2oG1PDQ5WzZoYygHY0xhu
 RElTXv/aIffRkqjjH8o/g9AmHxanDF7Vk8+QT7wujpa9cNE5sY7neS9ksSZpEM5ammVld1EXbMW
 BcwDW9KS7CGCejYBwSA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 clxscore=1015 priorityscore=1501 suspectscore=0
 bulkscore=0 phishscore=0 malwarescore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300038

On 11/20/26 2:41 PM, Bibek Kumar Patro wrote:
> On Talos platforms, the Adreno SMMU requires a bandwidth vote on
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
