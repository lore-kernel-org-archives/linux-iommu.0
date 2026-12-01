Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796117675;
	b=i8MCAY/k76J3IBq3Xp1LF9Ifbc36xx/mTFP0NCxPJx9xFdFZGztdVDkF8AG1tjxamIHJ
	 8VeiJw2l1oOO7fSrgWWwfnmxVt8NodH1rz6EPZ9Z6lzpKRfv/R9bsX+pPPnSxO/d7MMkR
	 jB0pvTU9TnS2KgVE3qjc+/PDijPCz9dBghaYvBwB1pNmcuf/l696pjfKg4HI2QRbkSkHY
	 zW2dQPX83Qlff+NrgE7/OCc8MoE98cTWq+JcTX58LzIhTjujm7cBxuyqeZ1scYHM9SIBX
	 l2l6nf7562ujaFJ5fwZsD+NPbCmTWmFOb3EXc6rnB4V2xHkLlHRgu5dXRC4Bsox7nMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796117675;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:From:Subject:To:Cc:References:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Sn0Pz8+Wxic8UvLElJ5g7oLLroP87CmRcsw2ltguTdc=;
	b=JMmgZz6WFtDrm+yHpm8Sb2DGnlQ7lNE5OMuAZahEn40H5r2S/Uc6a6XSoEoZQwJvJC3b
	 h61ufocLW5Y0qHoNiwBSSIBU4e5U4/yE8h/OzmJmLlL08Q3fUDCnMAPuixuF8931rNGMT
	 qUhrUi5u4NLr5UNCUZbgsumOYACouhMkxMf5NjEW5rFLilsqUV+9OD0cgf0RawEZpstw/
	 oTlr44CEtEwQBWH0cBiaIItTRcvOEAXCaPP8fXBDA1cIP+NHH5sWUjYrNlFKoIM8pJjHN
	 B1fy1D34IlE0MzFFmCf2RdXYzFU5olXXzqIeuEiunylWGWNdeV1FakTENH0Si6vgOjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=O0Jj48vt;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QACto47k;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 654B5606A335
	for <iommu@lists.linux.dev>; Tue,  1 Dec 2026 09:34:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 654B5606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=O0Jj48vt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QACto47k
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B18aPpV851752
	for <iommu@lists.linux.dev>; Tue, 1 Dec 2026 09:34:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Sn0Pz8+Wxic8UvLElJ5g7oLLroP87CmRcsw2ltguTdc=; b=O0Jj48vt/kk/oRzm
	8vNGOvE3U79amAQt0THVVc7LGMAySc40YlOWOcVyzi3dFXQf2eQoZQOLtvHtlyKy
	RiJPA2MaLpryO0GGcLyPolqBapiMOTEZGixW4x3EwY5+d+PWM3SNWtNcHNNYgqCX
	lZxSKwbYfpqSB3KOtRMFizQDo6Zmsc70Hvr01rcIdtGTEopT2FcXuPUSNrsxq/ap
	rFStwfyQ4iUe855c7R5WgC9hSqEEqMMWSwy9D7iy46HXMyRYPaioT5xDmbbVXh8z
	woa5lzkce+tDaj2hQFH0IODzXcjzeKwkeQUe/eLHELFm4T15rVKDj1VYTT8RUa/q
	DJEtAA==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9tvg88m6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Tue, 01 Dec 2026 09:34:34 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2ee2d612733so87195315ad.0
        for <iommu@lists.linux.dev>; Tue, 01 Dec 2026 01:34:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796117673; x=1796722473; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Sn0Pz8+Wxic8UvLElJ5g7oLLroP87CmRcsw2ltguTdc=;
        b=QACto47kxNbDPy9p83hdO+SN28W6+sOZ0HceAREhv+nRXyZh8ALxahaLbzVjd2MMhe
         m2d1tCdgdnpvfdWke+7aarsLTJPmspFM43aKhBC3T3lWgfPCUmGWeq/5CrLzvkTosP6a
         IP4fI7iR8Bvw1UdxBpbuDNnoCRKEU6Iag6vNqUsXzB19YuL+5O9l+EDWCu06JsAy+O+P
         tlGZf111OzApUZmAYjCcsu80irBts+jgE4wJiPlD4p6G23hvstn5Lq/M+RQ3NYFNV0XR
         ZTS/S9gTBoRUGq3tCmwC7/8ggu357G96Q4FVrh4ntoUEQG7jNtQ4AZzOLcYjhSUSpnOn
         y/5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796117673; x=1796722473;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:from:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Sn0Pz8+Wxic8UvLElJ5g7oLLroP87CmRcsw2ltguTdc=;
        b=ehyq0a3PuVEeHVeXSLtJtxz5IiPv4GnMPY3irePaII2ovOzCVBXOPZpRPfhrOYtnxq
         aiLJRb2L0GLArQ+8PE8ZgZDPFhReDbZ2SCBuyz/LqTwzUuwG9VOtw4mNd7DsKJzXn8gr
         eq0sQnRs4tiUhNRLA/Q7PnaMmdpy6t23Ftvr0iDQD32KSJWBg3HAUoIqVm4X18U9o1Gj
         8YD4KlnLwxQ2pqgn32LDzrL3Hq5rRf93K6LSXdgxMB3TFJb2tBru7VyVlhZ0O2+zOlWS
         RPzzNBTMelBpkrqss7bvIl4QdzrMpbyGdK3/mifpl66YS/NBLEHDX3Ia9MT6fMO8eBEL
         KlJg==
X-Forwarded-Encrypted: i=1; AL+hErF3vFWT9ucHDPJYvzIpKJ7HGz09dqqG6o+qt0SZY+NtNhNK1gHx6dcNZ/uVHlgH9c3I2sbvTQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z9bG1CEx5Uf3nmr5j0Aqk8l2OhXiZ3NihZ+VcMfJ2hv8d5Pi0h2
	HJ9FIIGTymXgZ3rdhBry5ce00n2md4+VsJj8V4mdk86U7AtpDYDc+NWwbkAj/TTQh6ibdiMEI62
	o5DuXu58EUh+3YU+izwYi7+AGsJrSBeG6tai2cOWxSnIzr8+I6JlGj/A5Jw==
X-Gm-Gg: AZFdTZfRt8q9/WbGa92HmGeE+78jegAv5q2QSnsALxtZTDRvCL9S0JPIiXKPTTCOYG9
	mVnBBIelHtU9Iqtag2PDOQZpqlQGT2EJuBXheHp/uE5GBbqPfVXcLz68OetnDn9O1fld4jSXasg
	Ydt4wve7lZA3PrYH7mLgTD4g7RR0GZxgqGIz+8Ezmt9EZlbgUb0zKMmvUZjCfVs/vK//mSBFx1R
	xvBUIucSgowR0TUPdzfPqV3VJ7sjPBmoxG0IYtkZPR6CPg39Qpl1X21j8dTed5+uEDxKU0SzpPg
	bTTgikq0nMZiucBHCr47vDyETnFYmX/qOkAwpmtvWjeB1LSUDSnuc5eopGrYVGZ//iRbpshicFK
	RiJvbpZXMaNWZwfehoQdo6YwGBLUAvG3PjdwxfypArM55fiJY++hWK/bmIUI033ldSFMBRd2Ld2
	ePaHgf
X-Received: by 2002:a17:902:ce8f:b0:2f0:ea79:1280 with SMTP id d9443c01a7336-2f0ea791333mr136149465ad.41.1796117673153;
        Tue, 01 Dec 2026 01:34:33 -0800 (PST)
X-Received: by 2002:a17:902:ce8f:b0:2f0:ea79:1280 with SMTP id d9443c01a7336-2f0ea791333mr136149275ad.41.1796117672666;
        Tue, 01 Dec 2026 01:34:32 -0800 (PST)
Received: from [10.218.39.50] ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0fe7f9d1asm81205545ad.54.2026.12.01.01.34.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 01:34:32 -0800 (PST)
Message-ID: <501b7274-601f-454d-829d-82b1d0dc8ae2@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 15:04:12 +0530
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
From: Vijayanand Jitta <vijayanand.jitta@oss.qualcomm.com>
Subject: Re: [PATCH v5] iommu/io-pgtable-arm: Add support for contiguous hint
 bit
To: Jason Gunthorpe <jgg@ziepe.ca>, Robin Murphy <robin.murphy@arm.com>
Cc: Daniel Mentz <danielmentz@google.com>, Will Deacon <will@kernel.org>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, linux-arm-msm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        linux-kernel@vger.kernel.org,
        Prakash Gupta <prakash.gupta@oss.qualcomm.com>
References: <20260921-iommu_contig_hint-v5-1-e7fbd1c3774d@oss.qualcomm.com>
 <20260924001502.GO1540250@ziepe.ca>
 <CAE2F3rCVh0CmW6+a__PcCrBgsMJVompKJX_qYBdQ=exj3bYtCg@mail.gmail.com>
 <20260924225340.GC16465@ziepe.ca>
 <7ab6eab6-ec6e-47dc-b387-eb380e2e365c@oss.qualcomm.com>
 <52ba8a64-2d3d-4c3f-ae8f-54ab4f0f164d@arm.com>
 <20261009163232.GB14213@ziepe.ca>
Content-Language: en-US
In-Reply-To: <20261009163232.GB14213@ziepe.ca>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: 6bI-tnHlhJdOT5yNSGyVl7d8SwmJrL3J
X-Authority-Analysis: v=2.4 cv=I8nw19gg c=1 sm=1 tr=0 ts=6b0e94aa cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=sG_tVPOB0uitxx3Vbc4A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAzNyBTYWx0ZWRfX/rvURXjgNo+E
 5ycarRPYgPw7mcIT+h3OqksElNaQYY2r30S43Fmn2XFXtnx2yBQfY0aCNK92O8GM3kSpNtdTXch
 skA2+XQHiqOztTtuX07R0UHdvIqSHcL0oWU0SiMkf9AmKKrniFmkB3tyKlSQPEqPrbL5L1Sn46l
 3YW3Z10zpGQsczzS1CHLY8ezR9tSRds/6Kt0XFZ896cbqHDHH11fcuY/Ky/ajw6nLfYCpuje4Ea
 Xp3OxWVxIbdS8GxA9aSgUzSrdzIAoHAKLmsBxNKeBr0WkHl7Hh4REC+P7MR5z+VFVw8AXbh5p9V
 b42vkoG0pKZWo/2MXkQFY9nrEzeUDHPvkDtqJqoxgd2vrhllcBNpwrz/Vca9f2T83ZMAwjQj2ei
 EInduwy+7DKgj09wVCLNCAjueYYwr40ohzAx08PONT2J9PRfB/po3EE6lOmj6mgAgJJ8VQn4po9
 MagpGwCS6Dr7XB3Bsuw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAzNyBTYWx0ZWRfXwB8i+/LQsAyk
 vYHOVwygxAxLE+l2RGfQpLTce9TicGCW6KNe7Exm8jLbj5bqEpjs/C4l1wmwGWRdHivocaqPcPE
 eTwYnP1H9uY0pNKXJqB0VhiGb+FRFq0=
X-Proofpoint-GUID: 6bI-tnHlhJdOT5yNSGyVl7d8SwmJrL3J
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 spamscore=0 impostorscore=0 lowpriorityscore=0 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010037



On 10/9/2026 10:02 PM, Jason Gunthorpe wrote:
> On Fri, Oct 09, 2026 at 04:37:08PM +0100, Robin Murphy wrote:
> 
>> range size being unmapped, so even if the total gathered size exceeds a
>> single command, we still wouldn't split it _within_ any single one of those
>> ranges, only at a boundary between two unrelated ones.
> 
> The question revolves on when the iopgtable path flushes gathers.
> 
> If the gather only holds a single page size and always starts aligned
> to that size then the RIL splitting algorithm won't cause an issue.
> 
> It isn't a question of allowing CONTs to be split, it is about when
> consecutive unmaps can merge into a single gather. iommupt is very
> general here so it can create gathers with mixed up page sizes and
> trigger the problem.
> 
> For iopgtable we have several layers of logic splitting and flushing
> things. I keep forgetting about this bit in iommu_iotlb_gather_add_page():
> 
> 	/*
> 	 * If the new page is disjoint from the current range or is mapped at
> 	 * a different granularity, then sync the TLB so that the gather
> 	 * structure can be rewritten.
> 	 */
> 	if ((gather->pgsize && gather->pgsize != size) ||
> 
> I didn't try to do a full analysis that it really is enough for this
> series, but if size here is the PTE size including the CONT effect
> then it seems like it could be OK. The gather has to be aligned and
> has to have a single CONT size within it.
> 
> My original reply was mostly to be taken as 'RIL alone isn't enough',
> meaning write an explanation someplace why it is safe under the
> current system. The commit messages for the SVA and my later fixup for
> iommupt explain the general concept and problem..
> 
> Regards,
> Jason

Thanks, I rechecked the current ARM LPAE path. Partial unmaps of a tagged CONT
group are rejected before PTE changes; a complete unmap submits adjacent tlb_add_page()
callbacks at the underlying PTE granule (16 × 4 KiB for a 64 KiB group). Thus
iommu_iotlb_gather_add_page() cannot sync partway through the group: any granularity-change
or disjoint-range sync occurs before adding its first callback.

So, I see this errata is already handled in case of io-pgtable as Robin mentioned.


Thanks,
Vijay

