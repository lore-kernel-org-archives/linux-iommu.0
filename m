Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798694320;
	b=V0IStffgi8ERUfGTlNbgf6xypl+5M6MKReZ56XPaVFd0AZAtUGzIniEZ5Taj+p0r/jrC
	 KwToMAkS9/iWAvJbXb5x81sN4cOwxTYPRvf7ilBW58BB7b3kXa8z2YWNPl4KwueEFdT5y
	 aE5SM6zYD01u7sLN/2m3t8++vRJkmYrFdNPe/ISnaRXR38hfuUHTL3gj7A5ZbvmqjrLGu
	 +/TCAIleYh7lmiMsNimdXYx0mw3WUV+SfjoiFFkVpRC3aJeEHGsLARGHgCExV2bE96nCD
	 g4kWc+zUe6EbDBXfC3jIFhlaou47g0mA4Ytg0unJACSKUVnaQl2kBb1QVuipTHArkwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798694320;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=FLhJZv/NPDamPRdL3edKDo+voRfxSKKBmZMxvJe7Tjg=;
	b=cmsOZhF1Kdcqr7Fb+D8+EEdHhM7rLRC69j/DeWJUSJxdzR1hzkXD3ILFvT36otcgfexa
	 JSyC71y4+kii1hDOR4fpPxZ4BSfJrITYdDSVFaDbRysbAUq/+37LrWRIIyDH0oaFebLww
	 IoOmuz+Isfz8x1o4KJMJjz2YZLcxVINRSCu00jKBGkLG4GgA+BrlxtCg0bLsdsHaTQ/h0
	 TO6m9B6BIVJO4UQPf6bpJ8w9kdRPT2CryD+/luUQkANUk/02sSTJhVY8i8SrA3BEaOV13
	 LMZv/hJkfDNfeQ+hF0V8WrkPZMPxrdV4Ke00Yq/u7O2+kwXyr0WB68yCYj2zBtc2ZIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GqhWivm3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GO69BqZG;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DF7C606A685
	for <iommu@lists.linux.dev>; Thu, 31 Dec 2026 05:18:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DF7C606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GqhWivm3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GO69BqZG
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV26FEX1649333
	for <iommu@lists.linux.dev>; Thu, 31 Dec 2026 05:18:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	FLhJZv/NPDamPRdL3edKDo+voRfxSKKBmZMxvJe7Tjg=; b=GqhWivm3r3P3EmWX
	PeN0XYZrga6hthDiE/65joJO3YbCJzlyzL8Hk910fNEgZ5g4jC3seozn1D4ixBup
	AVer4lKyeBcRPPx0GH3iY/F3WRPLMx38J9MxUrFLtvgbStURnIH3EGFfuUpgzwMQ
	nmY+faduNIyUv4KVoDQRQFdJ7BqCjpnbu1rmrr6dpauq2aaPCzd5x+dg86vrYNn7
	+wS74wHSacIrIBgDAdJrsYk7UC4GEWUDi3ctk+5Xa7aUf69UzNUG0J/M/ihFiUAE
	FyekD1HbQMnbMLpFWEpz1rCG+04fcOoci4mk5aCA38KYUknyLfy43dgGGgGfJy+8
	n4sCLw==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwcjqrh3s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Thu, 31 Dec 2026 05:18:38 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3bce91d3800so1607623a91.2
        for <iommu@lists.linux.dev>; Wed, 30 Dec 2026 21:18:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798694318; x=1799299118; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FLhJZv/NPDamPRdL3edKDo+voRfxSKKBmZMxvJe7Tjg=;
        b=GO69BqZG7eWrMz6muMtN1IQ8rieOskvb97AO44WrPlySOxF3g0YQMsv4/HIoMbhVDz
         TsFntVnOvjk+CXzoWANn++s98SVLMioe4GKB488lTsTfYRONTlnrMpIFHqyJ4LDexF6+
         FWNrglXmEM5e3IV7OJQqDDYeAI9IokZah/3DfdA3kqQqs4azsK9X+yXmj2hWU4WcLmnR
         0EWPCn6gaGQ42RdehbeLu6D7c2aWRmNUzxehWtRy4RVKkH0j66PBHxxvCHXkdlbRjVLO
         Tgocw1FgvrC8+mFx5mawYSovIMKsXwj85JfY7L4eWc+sSIKCTuglCzZC9nYy1tRaTPGB
         Qa6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798694318; x=1799299118;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FLhJZv/NPDamPRdL3edKDo+voRfxSKKBmZMxvJe7Tjg=;
        b=aVdMuTg84DfpdbDAs9BRcRqRiFPhM9eVs3uZZUaR+WEOb0EWZ/5d0wxNgYrLSw2SVo
         2M8Qt1Rs7fxgOfdHvUYbf4ApIwfv2R1YHjzYCXqqIU3aMpo/KD8m1IjxQfQnRJEMuiXq
         azsFjo1stz/DRn+p6qO+qSTG6ruuSUHls7sFRKc6TDy5uIcsh7vMZ/34loE9SFdiK+xs
         z1pbe5E3UHduxeNxdEG6VWU/VskxRz8sqd0itWtHq3H/paKOHJNL6hnB4FJvnPqpnAK1
         FKjwbi1gIjG2RJPw4OSKfv9I3yz6d8Far2HdBXTi68c26BzDYr3/fw+UM6PJkcCgprnh
         AwaQ==
X-Forwarded-Encrypted: i=1; AL+hErESUCwWbugdrihC/wxWaAeI1sVYWZYBipaL7l+Og13N+KQzuWC+JpRt3Oevct9Cd4EWoKdflA==@lists.linux.dev
X-Gm-Message-State: AB4q+uFmLLVBzNZYqILQUnXFkVVCS+F0ieEAQ5rgVobpAnQ2u4sNfjxV
	FZvlfKL7gCRG/nAntNNcFHg3bzv6qilF0BzoN/cgNHULKTtS9OU1WEwRVLyCaFbbX71yF86knId
	YGbfM7bX6gAXGu0kJk2kflbjZ7BFlIuHBBcSykeTrR+UWqMbYTsSL/lL8wA==
X-Gm-Gg: AZFdTZdfM5VovwMNoZX05VmARXf4+7hRivDINmOUQf+CiSwKl3xM+HdgWxadIps0fbr
	pD0oLEJmbppwO/IM10g8sWJGLVktt2H+6pJYT4nOdvSiGvOHm3dx70z7N19ARK1cHN8sghK0kvS
	mlzzKhd+TtpzqMpZ0zL5n1O2rpc2CJwEjSXlNyqcC2ax6GSMMjYKIz2Th5p4KuloAxvtF3eNxoI
	i9TWzGoFVXS4tFEP8h0hjgMYLD2lJv/3NLsRRmebyHZFMZbdG7rfKmAYwuxffXTmWkauAaOt/GK
	FntZijWqVzxZ9FMjnG+meo0922eO1krcigX9TgOOm3rIzXWjp74XMff5aiw2Ih6ij6t/OXCz0+9
	KirsGpFP512xVcC5jyN8vh7rXsTLa/KDHuxk2Lk4+ui9yVXfV3Tulevk3W8a7UkgLqAF2e1P31K
	A2YlhFil93dKZM6hZ0rJsmiGVb8zs=
X-Received: by 2002:a17:90a:e70d:b0:3b9:4926:7df2 with SMTP id 98e67ed59e1d1-3bbbb6b57ccmr25834943a91.31.1798694318256;
        Wed, 30 Dec 2026 21:18:38 -0800 (PST)
X-Received: by 2002:a17:90a:e70d:b0:3b9:4926:7df2 with SMTP id 98e67ed59e1d1-3bbbb6b57ccmr25834919a91.31.1798694317756;
        Wed, 30 Dec 2026 21:18:37 -0800 (PST)
Received: from [192.168.43.245] ([49.42.48.88])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcbda8ac21sm6874371a91.1.2026.12.30.21.18.31
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 21:18:37 -0800 (PST)
Message-ID: <0f405033-614a-4d17-80da-76f270165080@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 10:48:28 +0530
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
Subject: Re: [PATCH] iommu/dma: Only restore the scatterlist entries that were
 prepared
To: Leon Romanovsky <leon@kernel.org>
Cc: robin.murphy@arm.com, joro@8bytes.org, will@kernel.org,
        Sibi Sankar <sibi.sankar@oss.qualcomm.com>, logang@deltatee.com,
        krzysztof.karas@intel.com, sebastian.brzezinka@intel.com,
        joerg.roedel@amd.com, iommu@lists.linux.dev, stable@vger.kernel.org
References: <20261224064103.3521954-1-gopikrishna.garmidi@oss.qualcomm.com>
 <20261228162338.GA20225@unreal>
Content-Language: en-US
From: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
In-Reply-To: <20261228162338.GA20225@unreal>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: yoorY6kf9Wv21B47Cvzvp2qY3kmhE7nV
X-Proofpoint-ORIG-GUID: yoorY6kf9Wv21B47Cvzvp2qY3kmhE7nV
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAyMCBTYWx0ZWRfX3HG4vbku4u7w
 aDWTDUdlR6ccHfhld+1GsYnlvRqRXf8mWOA80bgEfpdI2qWoady3zhw+OkVHC0/7Ni6x62J9vJn
 IdHdET0nLnlimrElIzanjiMjt51KudI=
X-Authority-Analysis: v=2.4 cv=QanzLcbv c=1 sm=1 tr=0 ts=6b35e5af cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=BUIeSPa7+PbLi0adTp+T6g==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=iDdGaAKOy-2pGSrsxcUA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAyMCBTYWx0ZWRfX0VcyJsYQJZXK
 9nCURKxbOaBxn7eZf09cmNkQw0NrMvchc2eC4b2fJ++fWe6d9hxYaxkNsrB3/PCn0S1pntRFCOx
 UDlNKTbl7jDDWYa/SQ4nkRLn53WPNI8SMIen9M/A1vnzJajIenSmed035727mtonNx3e8cgtG7z
 B03SRtLYhgH5WaHwsoiXpVzLhCIeOQswzs6fV+5Z38bu8xJrh3EDbBwHtZlm3uT/Z7Myu/nfSaR
 KmvkorTyFvtvV5LPrU+smh2fW8rRP+Cd0kk9+7EA9B2PY6qWKcfxCGftQRAljn5DDazc0yYrc33
 TVeEvpI3oL90gPXOH5oA0EfnlfgZjShXYeqjlyL7LJQP4TE/G/wcvQQgBtYWp6S1/hg7X2u5txq
 QothlxWjwtQgkJoPKrW6yztjZypLJkZkwYVAh1PeOm5WlB0if+pXWMGhrxgd/FttEefwDv3ELkO
 UFLz+Sqo/H+IILhjG1g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_01,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 malwarescore=0 lowpriorityscore=0 impostorscore=0 suspectscore=0
 bulkscore=0 adultscore=0 clxscore=1015 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310020



On 12/28/2026 9:53 PM, Leon Romanovsky wrote:
> On Wed, Dec 23, 2026 at 10:41:03PM -0800, Gopikrishna Garmidi wrote:
>> iommu_dma_map_sg() stashes the IOVA offset and length of each entry in
>> its DMA fields and adjusts offset and length in a first pass. When that
>> pass fails part way (P2PDMA not supported, or a length overflow),
>> __invalidate_sg() is still run over all nents entries, and it adds
>> sg_dma_address() back to s->offset and replaces s->length with
>> sg_dma_len() for every one of them.
>>
>> Entries the pass never reached still hold whatever the caller left in
>> their DMA fields. For a list that was mapped and unmapped before, that
>> is the old IOVA and length, so the caller gets back a list with
>> corrupted offsets and lengths.
>>
>> Restore only the entries that were modified.
>>
>> Fixes: 30280eee2db1 ("iommu/dma: support PCI P2PDMA pages in dma-iommu map_sg")
>> Fixes: 1c8f6308e557 ("iommu/dma: Catch scatterlist length overflows")
>> Cc: stable@vger.kernel.org
>> Signed-off-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
>> ---
>> Found by reading the code with the help of an LLM.
> 
> It is overly optimistic to expect some entries to remain valid after mapping
> part of an SG fails. iommu_dma_map_sg() is called by dma_map_sg_attrs(),
> which returns 0 for nents, the number of valid entries. Callers can no
> longer do anything with this SG.
> 

Thanks for the review.

Agreed that the SG can't be used for DMA after a failure. The concern
here is the CPU view (page, offset, length). The caller still owns the
list, and some drivers, sh_mmcif for example, fall back to PIO on it
when dma_map_sg() returns 0. For entries the first pass never reached,
__invalidate_sg() can rewrite offset and length from stale DMA fields.

This was found by reading the code; I have no reproducer and don't know
of an in-tree caller that hits it. If you think it is worth changing, v2
restores only the prepared entries and still invalidates the DMA fields
of all nents entries.

Thanks,
Gopikrishna

