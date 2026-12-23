Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798014840;
	b=OyWhhVOPdTkOxO8EjA4QGJFqlDhUHkG7xyNL8+gSGC64Sz97B4jS+W7xBnI+8wtrETrl
	 0O8DyksYZKELYr9nbuKyE/u8t/XV8COMDxN4Xeq2mVbbCNh+ft5VFN67yodbo2DUWMKdy
	 L6ID8ViJzjsfEGdrIiWb8Bx/qzkPLKKpYvvgZVIViUKhkxZLTEFPSspJuCQnGttpZudwI
	 y6LMGR9QHPe82owqzzaR52aMmQ3XnaurPyMNamKLgq4ellbKlnvj+rUsnUYj1+2vvT3vJ
	 n58jPrWg8K3ULvSzuhXGfu9DjzTOUzLKb0yvYsDfygwxlHRGP8s+GPLF+cRFkKPvq3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798014840;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To:X-Proofpoint-Reinject:X-QCInternal:X-QCInternal:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=SxloTLny28Hk0aEiCpCnobvsPx4ccJmq5zybjVC58zI=;
	b=O3NvnB9A3XXf7maGJs5QykY/tldQjBSPCorMf8xm/tNwEBDsktx3oH6qFvLYYy1dEbAG
	 svhCRJD1nfXrF8ZfwD7Rdqygrd1yUA3Iunh9zG/A24PvhpUURyTIjlxSEcukxhYNvP1Se
	 2b5K37iMbZOpMzDybkkuIjAf4gVtHbELAwElEGVAU5hKZhlFVcfGKbJZ4GWoFsk0dogDA
	 ImnuO2nFaxZK9hXPch7rhc8xv7ECXx3Fg/aAMEglAFNFsXZylTURs6nv+u3Fc0hYFsijD
	 f6VFN9EdGunC+Yp/ZT9f0wC/1jx08YCkmI9wnJzB0CPo0cJ5DKtH50/AJVImfWaYUOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hRMOkkHs;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92995606A31A
	for <iommu@lists.linux.dev>; Wed, 23 Dec 2026 08:33:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92995606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hRMOkkHs
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN7p4FJ813408;
	Wed, 23 Dec 2026 08:33:49 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SxloTLny28Hk0aEiCpCnobvsPx4ccJmq5zybjVC58zI=; b=hRMOkkHsoF8BZv87
	VsKRLhqOozHzw7Xi9iFQXFyKd9wN6VHcfpDv1EGuwNs3RaSeu0mQA6VUUeJm8Bat
	OZhm8gGj4ffo8X3fHyfO8RgUAyYGntISkw7dHVk9j2rfgrPIqd5UXI6NI9sCxtiF
	fP1NX+dNyZfQuQhdaUFnZIuDpetDZTxjnJjr4JZyeD2oZJPI5zoGv4srfn+ia7en
	k0l/9F9D5d6sYNq88EvLn9fVA19OvVaXuX1TuoHONFSoVMZ9tkZ9aUMr65s8lePV
	rKNOvJqW9NHf2fPOXOq1UmZ7/0PDny1UfYjWVhjwYeDOBa0TT4gMrX3nHa0d+6e3
	Uh7zIQ==
Received: from apblrppmta01.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com [103.229.18.19])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqr30c0ny-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 23 Dec 2026 08:33:49 +0000 (GMT)
Received: from pps.filterd (apblrppmta01.qualcomm.com [127.0.0.1])
	by APBLRPPMTA01.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN8XkC62349501;
	Wed, 23 Dec 2026 08:33:46 GMT
Received: from hu-devc-hyd-u24-a.qualcomm.com (hu-bibekkum-hyd.qualcomm.com [10.147.250.136])
	by APBLRPPMTA01.qualcomm.com (PPS) with ESMTPS id 6BN8Xjed2349495
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 23 Dec 2026 08:33:45 +0000 (GMT)
Received: by hu-devc-hyd-u24-a.qualcomm.com (Postfix, from userid 4253010)
	id A126421C61; Wed, 23 Dec 2026 14:03:45 +0530 (+0530)
Date: Wed, 23 Dec 2026 14:03:45 +0530
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
To: Will Deacon <will@kernel.org>
Cc: Fabricio Akio <fabricioakio@gmail.com>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Val Packett <val@packett.cool>,
        linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org
Subject: Re: [PATCH v5 02/21] iommu/arm-smmu: Add interconnect bandwidth
 voting support
Message-ID: <mhbidzg2aqtpvksckkgv67e47oage74vumulibe7ouh7pxo6nd@f42oatwgeout>
References: <20261201-smmu_interconnect_addition-v5-2-4d22c4b85e30@oss.qualcomm.com>
 <20261222015853.1089366-1-fabricioakio@gmail.com>
 <aypRUlGOmcN63u9-@willie-the-truck>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <aypRUlGOmcN63u9-@willie-the-truck>
X-Proofpoint-Reinject: loops=2 maxloops=12
X-QCInternal: smtphost
X-QCInternal: smtphost
X-Proofpoint-ORIG-GUID: 5l_h1WTkoc3uwIGHfSdCnyMO7sryCrg9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAzMSBTYWx0ZWRfX9OOfqk2RtrJ6
 WqVMMj8L9q85+FAYyHYaLdtE8gLqplLPETSWj3y5hMPcMwH0rS2ZY8QXc5gfveM9mHzIIDYJqws
 yXSZkqjc8y4MAteej1h4A6kUH3eCc1U=
X-Proofpoint-GUID: 5l_h1WTkoc3uwIGHfSdCnyMO7sryCrg9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAzMSBTYWx0ZWRfX72RKqpQpIGfF
 LnwB3ww/hC2DkjuCXe6UGbCTJ43BD9+O0prJFyNVzbJXiLOpNXKvUi8RnONOEt3mW7aIDAMhsYv
 S5ZI/epvdzRjkwpkMhUjZX5t+d6QRzbmB00fuhf/KkfvgIfJW/93vtV5EBrRop6c9D6tbEwZyWI
 55Wm19P0S3Vj+ifaS5yEN046bt+6LiFHAcb/LruhSV4DwoBgIsKszYo+KHWSjKWebBhiL+rvdDd
 wJg86a2bY2iwAdIp/sEB/EIA39xSeY4nzUrCltEKNcdQ5D2sEf8xVMEke5G51G4TPWJuK+mXH+O
 /qKKRvpyvc+Bv6yE1aR/uxrdPpNlrojsu5WlEi9aV+Ft2MhdZlW4PDxsCGKhZjjX2xEuWXhx2EB
 N1PYC93z2MNjhhAshVaIQ8H2v/OiTDTPkZofq4n5ygCRXyvhKqFlNU3dn5O1O5PkKk1vEeS5mev
 9tF105b802UkBOoE4yg==
X-Authority-Analysis: v=2.4 cv=CLu/zhrD c=1 sm=1 tr=0 ts=6b2b876d cx=c_pps
 a=Ou0eQOY4+eZoSc0qltEV5Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=Rvqzlnjp_ftj27TmopwA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_03,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 malwarescore=0 suspectscore=0 spamscore=0
 phishscore=0 adultscore=0 clxscore=1015 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230031

On Dec 22, Will Deacon wrote:
>On Mon, Dec 21, 2026 at 10:58:42PM -0300, Fabricio Akio wrote:
>> On Tue, Dec 01, 2026 at 09:01:32PM +0530, Bibek Kumar Patro wrote:
>> > @@ -659,6 +699,8 @@ static const struct arm_smmu_impl qcom_adreno_smmu_500_impl = {
>> >  	.alloc_context_bank = qcom_adreno_smmu_alloc_context_bank,
>> >  	.write_sctlr = qcom_adreno_smmu_write_sctlr,
>> >  	.tlb_sync = qcom_smmu_tlb_sync,
>> > +	.runtime_resume = qcom_adreno_smmu_runtime_resume,
>> > +	.runtime_suspend = qcom_adreno_smmu_runtime_suspend,
>> >  	.context_fault_needs_threaded_irq = true,
>> >  };
>>
>> In fc543b428340 as applied, and in next-20261221, these two lines are in
>> qcom_adreno_smmu_v2_impl, not in qcom_adreno_smmu_500_impl. The hunk's
>> context is the same in both structs, and git apply of this mail on
>> fc543b428340^ puts it in the first one (offset 27, the other hunks 33
>> and 37).
>>
>> So qcom_smmu_500_impl0_data gets the path in icc_init and
>> qcom_adreno_smmu_500_impl never votes on it. I have no SMMU-500 board
>> to test.
>
>Thanks, this is probably due to a conflict with the identity domain stuff
>which initially broke the build :(
>
>I also can't test any of this stuff, so I'll have to rely on the Qualcomm
>folks to send a fix for this if it's broken, as it's now in Linus' tree.
>I'm also going to be away until the 4th.
>

Thanks Fabricio for catching this, and apologies for the mishap.

   Confirmed — the hunk offset conflict caused git apply to place the
   runtime_resume/runtime_suspend hooks in qcom_adreno_smmu_v2_impl instead
   of qcom_adreno_smmu_500_impl, so SMMU-500 platforms never actually vote
   the interconnect bandwidth.

Since the tree changes have already landed into master, so did not raise it in arm/smmu/updates,
instead raised the fix[1] on top of next-20261221 Will.
Given the holiday season , no rush :) . Help pick this fix once you're back. 

Do lmk, incase any other help needed in the posted fix rebase or other changes touching this file .

[1]: https://lore.kernel.org/all/20261223-b4-smmu-interconnect-fix-v1-1-af3def29c8c7@oss.qualcomm.com/

Thanks & regards,
Bibek

>Will
