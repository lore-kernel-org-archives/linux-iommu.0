Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798455646;
	b=2OcCQiCxRol2yx4Fbyf2gJ/p84HFafBEmUPEYv/2eqXi6SJD3Pb4TaWwz7FynoIENpgK
	 Fbk2V5B2iWYaC0lAlHctF5QYaz8/pWKIdxk5kenfgD//eypJs77FoMeW4J27V+djt8+NQ
	 8sZ36wB/3Lc0XxgxuuSoFLIZNG1rAYjYpWeoWfe1QKZKPu16IwYrpJ5ieD2rabICD2R87
	 DNMxzqWEcFBxVyQHTmYu7RjoTfTF3iTfkNwBZb+UqKJKvAq7OWAuFirKPLyeP6zUGvSP8
	 j1L3fj/O11VlcYenMKuqoOOcQbT6009g3YujpWTDQnmTth7iq6RNYyW6Y7LCLHvGJHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798455646;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=R1B03Abx8XYDFx703RaofyvqnxJg1HHxd/pIQ3oEKj4=;
	b=eqbumKRqkfsQRD/aE6/e1g7tV1O6bNww1aqvN78eua07sOjacYZfFk5W3oi0pbtbTG3+
	 k+aQbZfdcTJezjV8uqLQ1MYEv/2G8PRaBF2urCoHRJMuIUmYtaFP479zqvG8V1Av0PPDe
	 w08Kmtw6y7Dgu5f0gwkvlPWS0ZFO9w0WiRpGkhjxDxwig7wHQ/cwcosBmLz0v6HlVAeDS
	 6y3xmHLur5cJeWjBdS0kETvvEJuqRvgbsd1/PbCEu2WvvCXk4FnovTlBPDUU7beHU4G/6
	 lg255SSbRsOkm68sns4wVaJjGnRsyrWMeoZqXHrso3gEzFLcxBXSMToG3Px8to4+inw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cbizKO7h;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=d0nAcRDA;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C93F9606A686
	for <iommu@lists.linux.dev>; Mon, 28 Dec 2026 11:00:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C93F9606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cbizKO7h;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=d0nAcRDA
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS7pXjY3243236
	for <iommu@lists.linux.dev>; Mon, 28 Dec 2026 11:00:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	R1B03Abx8XYDFx703RaofyvqnxJg1HHxd/pIQ3oEKj4=; b=cbizKO7hirOWb+2S
	wo1oc3r8e2aoHroo7oPs1E4nElpanl7+5zmxZMpVcYIs4YWC+kCMgwUgZnllDVfe
	k/vlkW6VFpAsaliTvRirlXew6aYaTKYDmq7IcbyZyi4Px3z2Uoaod2dgQa+V02Mo
	yFcAem8pA/fYLgNavwywzVIWt3lS40kqsO5XgEVgUBJ8xlbtehJj5RbR6DcZfUgO
	+oQCP9i2gnf0GQQcJifWFrmJvFyawXWryDeq3DSQ1vXXB9Rzo70xpl9eVYT46awg
	zNP5GdEkXXQ6jYffjLPTpOBDnFnOJkEsvLn1UouHIJTcKRkKPu6S0O30M7UiOkmb
	zJcF7Q==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt4hrn26s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Mon, 28 Dec 2026 11:00:45 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f7720c6979so71553705ad.3
        for <iommu@lists.linux.dev>; Mon, 28 Dec 2026 03:00:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798455645; x=1799060445; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R1B03Abx8XYDFx703RaofyvqnxJg1HHxd/pIQ3oEKj4=;
        b=d0nAcRDAME5Zit221r6FFpPWXnRl4s5kwmLYdZEnTKaNSbcLeKf8Q+3of4gzWAc0vP
         OxjinHgc0oHI05ghWJo4KGID1yOiggXXIA/D7dB1RoXORsZi+70tlcArMAtww9oJCH4q
         +KIYB3Vv2ag+vbLzlBtIR+bDvZ9P17gY5pFtbKct1+JyW6q/61cdnf2Iu79dGXC0pCaA
         TF1DduloSmMhVRymrektIcTkK3985bJTk83p+DjT3/jxSr7qMHYX3WLSS6Bdb4S8fz8Y
         uZiabyEnDRj9T+DZbuQz319V6TE6pwMI3XquiWSQeuxFALvl9de3KkVfeJO7JLqSmhpf
         D/9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798455645; x=1799060445;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R1B03Abx8XYDFx703RaofyvqnxJg1HHxd/pIQ3oEKj4=;
        b=uyUS5V9HHQNTl6nj6HKZPpb/LuiWrPFRLex50SNL4YxqqkRJFWzWq78O904UTfTrB6
         L8BDdYAFtaevWOWESE32DfZfBS/1qlAGPRQnOOCpS7OXK7PJQTZP+5+Wru8nHiexk9Cg
         MmUPWasbqb22spDhFOTiCpZsoVWSkU/lFtupBqMnAREVSZfEm/Mxx4/Y8nZktHcX20D5
         AWu4t9LSZ6mxE+6bAMS7yoA9lf2AFqQ5Gv+dVSElZy2hu1hlkF3jX4kvEybgsb0XgrBx
         pLQdi1TRRDleibFYF1/JrDbn5GZE1K08wFxS+RVHQYGM/nO06sSYX8XEbDF2KrhrCNmN
         SV8Q==
X-Gm-Message-State: AB4q+uEHXwaLk/71tr/+kQW4N7YtjR1iCT4DXYVjTaR4NVWE87/QXDiP
	ZULEp8SFnZQvFG7gnm1oBGOACODKoxX5tfY3VzgrGQg6bO+7meu1dECKtYFMiUAtJomvt+l7Tfg
	9mrvxgroG3RgPgq4+zemyOKLTPzgcUS+RpyQCVMtZvr727qHcXbD5nP1GQw==
X-Gm-Gg: AZFdTZdf7T5On2IkECfkWQIdRlwoqtNrZV3tnaummxzTxxvSurDvKs4GjZZL2Pief+p
	/1jszlsZjTi9IlLdJCDZnohuOF2p9QHi3UeR5qXvfbQLugsAl14iEoPPVRYJylrcowcruTX/dY1
	JRwKwvM9CWhTkq4+lk2+TB8UT9uJpu6T9SZ3jugsIKogea8+cKtPcdJJgBqg9Kr6svdV9mVgHJ6
	OEmLBMy+scUKH2PbQ0FAx7Q+OY9b1pOfibL7c4ZCaCNuyeJLiI/RE+MHBsFtGF2fn4dIwNckhpd
	5S+huV+8WAMWnWI1s3onZvlSNxXMaWkin70Kk+LnEOkCJJqcwQ4TSFR/h5wLswnjfG/XsK7QtoD
	yoQuDeGHjG+X9xRvJ0F5DnsT71SbJ5m9JZFNoFhPMY3+vm9ndxCtO1N2PfPPXY0Hun26Dgev7tA
	/dLL9C1POT6jkVRO7C
X-Received: by 2002:a17:902:e943:b0:2ed:15af:d38c with SMTP id d9443c01a7336-2f771d4a9f2mr164923225ad.4.1798455644573;
        Mon, 28 Dec 2026 03:00:44 -0800 (PST)
X-Received: by 2002:a17:902:e943:b0:2ed:15af:d38c with SMTP id d9443c01a7336-2f771d4a9f2mr164921935ad.4.1798455643139;
        Mon, 28 Dec 2026 03:00:43 -0800 (PST)
Received: from [10.204.100.88] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7457db1b6sm150473055ad.74.2026.12.28.03.00.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 03:00:42 -0800 (PST)
Message-ID: <9b15c52b-d8cc-4717-ab7b-a8dbb2d91784@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 16:30:31 +0530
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
Subject: Re: [PATCH v8 0/4] of_iommu: add support for "iommu-ranges"
To: "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Vasant Hegde <vasant.hegde@amd.com>,
        Suravee Suthikulpanit <suravee.suthikulpanit@amd.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        David Woodhouse <dwmw2@infradead.org>,
        Lu Baolu <baolu.lu@linux.intel.com>,
        Jean-Philippe Brucker <jpb@kernel.org>, Rob Herring <robh@kernel.org>,
        Saravana Kannan <saravanak@kernel.org>,
        Tomasz Nowicki <tomasz.nowicki@caviumnetworks.com>,
        Eric Auger <eric.auger@redhat.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Joerg Roedel
 <jroedel@suse.de>,
        Srinath Mannam <srinath.mannam@broadcom.com>,
        Oza Pawandeep <quic_poza@quicinc.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Bjorn Helgaas <bhelgaas@google.com>,
        Alex Williamson <alex@shazbot.org>
Cc: iommu@lists.linux.dev, linux-kernel@vger.kernel.org,
        virtualization@lists.linux.dev, devicetree@vger.kernel.org,
        kvm@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-media@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>,
        stable@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
References: <20261120-add_iommu_ranges-v8-0-d90486973b73@oss.qualcomm.com>
Content-Language: en-US
From: Vikash Garodia <vikash.garodia@oss.qualcomm.com>
In-Reply-To: <20261120-add_iommu_ranges-v8-0-d90486973b73@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=OfoNnRTY c=1 sm=1 tr=0 ts=6b32415d cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=0P34rZEz5xlu6CPbOlUA:9 a=QEXdDO2ut3YA:10 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-GUID: K1TFoHeHLIwxEhLBfqexTI1aOnZGOx_b
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA0MiBTYWx0ZWRfX8aGV/jF/26ze
 QTSb7cKNB1FQXLfcSb6XUKIErdUY6Wrog+iXF2Qsar4sS2s2vOFFQCT9kScIJTUfkin1Ndo//5b
 Ny779tpeZRINJAnDs+n87fNEXVhzt5g=
X-Proofpoint-ORIG-GUID: K1TFoHeHLIwxEhLBfqexTI1aOnZGOx_b
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA0MiBTYWx0ZWRfXyhea6csRJ+VA
 sWs7UyI3yFs3PiH2plgUNJe+53ARp7pT3wmficPuSPV97+eRSzLFw2hBpGR9HPkhYHE5bvYWaLi
 uVIlhXNCjhiL5DvokFMgalnf/DFITz9iJfB8rH2e4wgnBKK90Na4fWKw4fPlU/XC7USMglI54Eq
 xyV3elZyKG7+tT7ZEP3WDuttnvU4zx/GQQ1OU9UaXpwa6nJzgDBibGmRKTbhbWnYInia4j4ur6z
 B6vybFfvuqFdvEcCAxMZJng39bGObGeYTvUr43wKR62I42xp/IWMrdNjO96KPFXsWnE6katampc
 10+AFYe/YI6+0Y9rXetz0MTqRq2uDpyKun1Le9v5zexUURLf9ebih8YB4sFXBEIAXv4Z1NucFR3
 Yts48qodiFydPXHJleuuOixMKPeY3O+PgbY8WNrRfnZcHkcFS7nhugW4uIOSKouLVasUsZ+YgJB
 hpMXIKF3Vd64TJmfReQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 impostorscore=0 spamscore=0 adultscore=0
 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280042

Hello Will,

On 11/20/2026 4:05 PM, Vikash Garodia wrote:
> Vikash Garodia (4):
>        iommu/dma: Keep reserved regions below the IOVA rbtree anchor
>        iommu: Use resource_size_t for reserved region length
>        iommu/of: Make OF_IOMMU depend on OF_ADDRESS
>        iommu/of: Add support for "iommu-ranges" on a device node
> 
>   drivers/iommu/Kconfig           |   2 +-
>   drivers/iommu/amd/iommu.c       |   2 +-
>   drivers/iommu/dma-iommu.c       |  32 ++++++-----
>   drivers/iommu/intel/iommu.c     |   2 +-
>   drivers/iommu/iommu.c           |   2 +-
>   drivers/iommu/of_iommu.c        | 115 ++++++++++++++++++++++++++++++++++++++--
>   drivers/iommu/virtio-iommu.c    |   2 +-
>   drivers/of/address.c            |   2 +-
>   drivers/vfio/vfio_iommu_type1.c |   2 +-
>   include/linux/iommu.h           |   4 +-
>   include/linux/of_address.h      |   2 +-
>   11 files changed, 140 insertions(+), 27 deletions(-)

I have addressed your review comments from v8 and posted v9. Could you 
please review and provide your comment/RB tag if good to go.

There are multiple media patch series which are waiting/blocked on this, 
and this has been there for a while now.

Regards,
Vikash
