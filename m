Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797420502;
	b=KNJw6eqy+zyISnQBriMZgQbXXvD8tt73zZXkBeYi1xaggzvDrt3087gp7FhXOiM9y6RY
	 y+zyEZthXIa3J0kGwYEmTvMe0j7loMhHlbwCqjV4d3YSI3b0jQN5UXeIwRs+wtom4o1ls
	 lP5BctwidvcWwD3kffTLPkrNYvam//AqUaG+twBY6z364WdcJMairS9r/BScN5FXKvDms
	 92bVeczYHWh8PjRUh5B5pMIsHc7HDRJN95LNaKMcmc3LAls8A8sRnIb1H/2dmuf+Ul2eX
	 u4hDm0U2UmZ9jO+38ArhML+36GiMXLXe+AAodzWlfDIUtsvkAuYvmvaYu37E2lrg0BA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420502;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:MIME-Version:
	 References:In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=zUwYZNxvGPXe26r/iGW6gP7bYoCBQAzNSLJKSp2Mrgo=;
	b=rU+MaPoN20ZKdJQMtv+OInaJxV3UQLIzZiD0OTCVYo5/G3bI9MnnH3RTdZL+vT1Huba+
	 VBQWTdz3DtlaOeON4wONa+61JqIlwMOt3f/u8YCKmX+AsjAY/Aie4LliOdymHanm9olbO
	 HqmhQFQRvhXUQhdOZWYhUAnjcr6fydoT4AOJp/D2Dkb6p2zPInjU7kWm+b2tEfM3VUFmr
	 RZQRuk36bV9EE2PRvQz6IvVRwbWELVXZN99Awflbxm7xkWBg03C7+6c301+KuwPwIPbls
	 M36zqOAZKDQGr5d92vHg59igHVkbOnH3+n+x0zzs7L+xcSScERHTu0SvEpX5p0lqaPQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DWFRtfmx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WhxXcN0f;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BDD3606A320
	for <iommu@lists.linux.dev>; Wed, 16 Dec 2026 11:28:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BDD3606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DWFRtfmx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=WhxXcN0f
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8ZvSt2965134
	for <iommu@lists.linux.dev>; Wed, 16 Dec 2026 11:28:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=zUwYZNxvGPXe26r/iGW6gP7b
	YoCBQAzNSLJKSp2Mrgo=; b=DWFRtfmxwznkdseic+3OCy9puvNFaX4WhtcBOgHC
	TxEigF2Ca/IC88HDt09uGRGFUr68LTGeY98Cnlx6mU1f8YAJMAWbvJPK8GttPNRI
	7McM4hAaHCI+HM9Z1q1umL/XBXXE4jwl7tPM2lCJ6y7c8rHJG65HlAUZJvuNO0iS
	23yyLC2JNrerxdG28lQ0x2L4srrzV4Aoq57YTio/GlOD7Efnn5bVd33RE3K5JRPW
	0Xya0EObs6ayG7UCcRI4dCqR7waKC154FD4XedDsdRGedQKDWVIf0Qa79fDdcAMs
	ihLALpYzjxu9YoYkVzdGQTOirYPgw0Je0qalF2QnyDOS1Q==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkq9a8uhs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Wed, 16 Dec 2026 11:28:20 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f400b34631so25326915ad.2
        for <iommu@lists.linux.dev>; Wed, 16 Dec 2026 03:28:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797420500; cv=none;
        d=google.com; s=arc-20260327;
        b=MR/1ngWFEs4hUP2ZbYdA1Eg8EGxwWxoRgzCyXTiHX/1/aF7NH1ECNTtFDYxKuhNVW+
         iTMEShYOhbmW5TeD+zw9bZ/8b3J+mbRDe6jHB93sfmUYlHO9HvHaEZe5RLFBQ4Jd5rjQ
         ny6PnjaX3Jpma4M6J/Fyx/5KfVdMt98MGOV2Yk8X1hageD2FFnqhm4lGPeItxwmdmfM2
         KPUjZtMVpaPJbAeHPpmkwo32oQ/DroraiCW38V4wqqswtfG2yKd9Qg6RZZUP2v3lpy2W
         9vIUaTp6MmmQ0LTwopkwx4ZlIJrQlO1HkbD3aTdUkeJXTLGKWylu5m9kA0Uh2o0t1Teh
         Uudw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=zUwYZNxvGPXe26r/iGW6gP7bYoCBQAzNSLJKSp2Mrgo=;
        fh=UMKQdaVeZbGfKLZ13eWbEMb+dJ4BMWrYU1PclkAeVCE=;
        b=kmUHdcn1iwPYd1IEjtldMhcRLHEkqU0Oo44pHfzDTXHYwIqMhlByzyV6xUWzm2oqwt
         tO4s6M2a58bXKX+ikrfWjjxtinoDx6TSV5M3pUoAQZHxuQBxudvPWUilE3EBLL7jO1sc
         Aq3HZnI98xg3fETYJXRvQhAxAKlXi4pS5lERIJWI5tfuY8f8L2CViJTA9YbLTyN/ALLX
         oamrRCVDudKT4DKkjqLqBmZW789AFqgTrLeDpllm91W6+5Ox99JWXA3Ej55dkd2XzTWX
         QZZXpLgYDeNmRPZva0DLVImlW3g7AyVmScxWaHRD9XLL5ZRWtYbzSxVzTySyBYew4TyH
         TLTA==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797420500; x=1798025300; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zUwYZNxvGPXe26r/iGW6gP7bYoCBQAzNSLJKSp2Mrgo=;
        b=WhxXcN0f63BdTya20BQ27yYmgoZJJ4/wwXbbFPFhLuqNSmaz5gSiosj1Be7/07v9/J
         UFdtclHd8Hn1hAw/ag887vSl4lSf242JeJqR8soqHC4bOw75FNPdX/SelvlOzYblQEnV
         EohdP1WsjdYi7XX6e+PKXuTih0wQUEQB2hn5V9ZMQEbMwwgg4SrsrYoZwUYFZUL0Mjg7
         ovrqdDIxG1K7WVF/BYU7feac/vfBmyhyKGHA3V3/whIM0CKhq10Vh3rkGBnNfA0jYC5d
         L0WDMBVnp9eNol0CUjRaA7BFtrB+5kj14wydQpS3r/qO/Yy0DbeAryWuEb4h8x4FXaQI
         hF+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797420500; x=1798025300;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=zUwYZNxvGPXe26r/iGW6gP7bYoCBQAzNSLJKSp2Mrgo=;
        b=LteWQXNqvb4B0GEtO/hAkvk1FiFCuOrJqJjQFVVz536uaAyLlAZJY5aG52cfK1a+B2
         mP2hGeZibAlI0VGqXEJiKdJHfGOLtgCeqUN+LUnnHgNN5v0FjhThuR0msVLy2a59EdXQ
         qXI3mOd+HROMwSq6QU+I2+ldMmV2sN6tLf1yytanUupbZEY0myWgvf9r14e21m/Wz0gq
         M4WBYi6aLqon0Si/O+XOyjOcV2ptIbmx6ZRXgVYtMkwmraObbor9pzZzgkvKsxx78xz0
         hbX/Eu1WODKnBCekur9EbuWis/YxXC+xcncjjOuAHn85+Wn1/MgSprw0DwPdH98MdlM1
         KYgw==
X-Forwarded-Encrypted: i=1; AL+hErEEGhvzugpkKUW3NjUhWIToj0Y6AHoVhfpqpz3a2O6d6u2lNUZjfPts7uo9GqIIfZ8k1it19w==@lists.linux.dev
X-Gm-Message-State: AB4q+uEHqI8/SElmuFpP2lCJM8dqqjzzN2TVmablPLgEWhAbs0rwUdAT
	vR6KDR9n0TF/+QaRI3ek9sdNKyCy6zqiEg0mtfHQspVMpHy/uh3gSJ1Eb9/M9qMRK/77tmMqH/i
	/zmLUEGeZDm2f3txNVE/83HNdoAWyVQs7CWMyMxjYzjXAdh0WNygp2pWvG2ym8T9R+WD54I/Exa
	0vm/uNcSqw0CO/mXbQldznjwxRTYCrR9GZ
X-Gm-Gg: AZFdTZe4ZjPcPIoaGCMtwTSWfjAUw5/rwwbopg3z3RnXWDWk7pEM5QrDQ/UKyySXDAM
	QuABxkfH98qopxFD3TbiWtCMzFwiYPg4BNJdSsg3Zd8AruNkWGK1Iy+OKI5HEX3Uj++2F/FOvV0
	iwCWhefmYZqYku0P2uxyqZrLWpu9uHUD6ABjI1wrOtqVUJ3SSvaDtxTypYujQkrJp34GuwQSHcG
	oMAbv4HnA==
X-Received: by 2002:a17:902:f545:b0:2e9:cb4:b345 with SMTP id d9443c01a7336-2f5212bd83bmr24269875ad.55.1797420500011;
        Wed, 16 Dec 2026 03:28:20 -0800 (PST)
X-Received: by 2002:a17:902:f545:b0:2e9:cb4:b345 with SMTP id
 d9443c01a7336-2f5212bd83bmr24269425ad.55.1797420499440; Wed, 16 Dec 2026
 03:28:19 -0800 (PST)
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20260809-msm8974-iommu-upstream-v1-0-87f5cd492560@oss.qualcomm.com>
 <20260809-msm8974-iommu-upstream-v1-6-87f5cd492560@oss.qualcomm.com>
 <08bc7c0c-4e15-4e76-8ed0-34dbee36a6ce@oss.qualcomm.com> <a2fy6smhao73nr4od6wo443622ym5exlj6qp4nb6wdfzgx7nkb@35a3nyftkhur>
 <zxkhd3uytuswubndlqs6racplzss42ri22schi43moeyhi5y74@mlgaoepn54sl> <38d22867-839e-4f51-969b-9a208d0dcc63@oss.qualcomm.com>
In-Reply-To: <38d22867-839e-4f51-969b-9a208d0dcc63@oss.qualcomm.com>
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 13:28:07 +0200
X-Gm-Features: Aa3M54ogYn3a35TRI-vE6F6Zsw7pjWwlj0g6YR82fJqWYnirTXD5IdzKk21lv6A
Message-ID: <CAO9ioeV9V1h=Lb0=C+5aHa2w8ZzuLvX8z66Qjg=-aJxS2N6qRQ@mail.gmail.com>
Subject: Re: [PATCH 06/12] iommu: qcom_iommu: support non-TZ-managed instances
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Luca Weiss <luca.weiss@fairphone.com>, linux-arm-msm@vger.kernel.org,
        iommu@lists.linux.dev, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
Content-Type: text/plain; charset="UTF-8"
X-Authority-Analysis: v=2.4 cv=CIi/zhrD c=1 sm=1 tr=0 ts=6b2275d4 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8 a=0zv2oiG6yNYiaeWpi80A:9
 a=QEXdDO2ut3YA:10 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-ORIG-GUID: gjeE9ezb3wNL-y8QwjCJjKC-T1EPDHbd
X-Proofpoint-GUID: gjeE9ezb3wNL-y8QwjCJjKC-T1EPDHbd
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NSBTYWx0ZWRfX4fUbKGT9gCP6
 yFNsOmMSuOT+j4oOCpjrdxR2u1nCUsUzogFsNwpzUXUYjLaIDE9tNdcxisULOn9z8G59W17ildU
 R4MZUqYvD6kenHxUlkM3g/Yp2fHYIS4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NSBTYWx0ZWRfX+xXUb2mGoN1w
 Ve8JkAMwFGriEICsx9e5hmu095UlOz41oFcEBRcxrCpvjpYma/C7ZsqQq4z59fQGNpcMk0m4EuP
 0UTJx/Ot1agirvYvGxQcjbYoH/p1FdYKhOBPGCBR+zNWGzBsc9dakxk9y5ERivg28K4673SsecL
 S+iU+Bi6fWXDk2UMIoyBNThyGyIiTYkoYwjf4lgCrBxfKLAztiFF3K4mDcfQEXpSUWCA1QGee0m
 ibRR1NxDRfrB8QO2AZ5UDCWLTWrX0p/khmE8XEHakQbzaG0ORqHWXahVfpFnaxNV4diiCyqvlQ4
 38IyXOK16KmgX7xM8/8CgNi+vntnrrFIaghBZt8GClgq3fWFrs3IcJG5c0VdHQjC/VdjvARYuUC
 edG8aUQdbsjC0jlc6cq55Og2mk5vZ0ihm5vgOxZCXL4n57ln4CeNHEtuKih5Tcp748BxThIBWGr
 pIfHSOahJbtb3aEVWFQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 clxscore=1015 bulkscore=0 phishscore=0
 suspectscore=0 malwarescore=0 adultscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160045

On Wed, 16 Dec 2026 at 13:26, Konrad Dybcio
<konrad.dybcio@oss.qualcomm.com> wrote:
>
> On 12/16/26 12:24 PM, Dmitry Baryshkov wrote:
> > On Tue, Sep 08, 2026 at 04:27:52PM +0300, Dmitry Baryshkov wrote:
> >> On Mon, Aug 17, 2026 at 01:40:43PM +0200, Konrad Dybcio wrote:
> >>> On 8/9/26 10:15 PM, Dmitry Baryshkov wrote:
> >>>> The GPU on MSM8974 has never been usable upstream because its IOMMU
> >>>> cannot be driven: unlike the MSM8916-style instances this driver
> >>>> supports, where the secure world owns the SMMU global register space
> >>>> and the OS programs just the context banks after a restore_sec_cfg SCM
> >>>> call, the MSM8974 GPU IOMMU is not managed by TZ at all. Nobody sets
> >>>> up its stream mapping, so attaching a domain leaves every transaction
> >>>> unmatched and the GPU faults on its first memory access. Verified on
> >>>> the APQ8074 dragonboard: restore_sec_cfg is only accepted for the
> >>>> secured instances, while the GPU instance exposes its ID registers to
> >>>> the OS (IDR0 0x78034404 / IDR1 0x10000003).
> >>>>
> >>>> Add a non-secure programming mode, derived from the downstream
> >>>> msm_iommu-v1.c driver. When qcom,iommu-secure-id is absent, reset and
> >>>> program the global space at runtime resume instead of calling into TZ:
> >>>> clear sACR/sCR2 and the global fault state, invalidate the TLB and all
> >>>> SMRs, install the per-instance stream mapping (SMR/S2CR/CBAR, with the
> >>>> downstream MEMATTR/NSCFG/VMID/IRPTNDX values) and enable the SMMU with
> >>>> fault reporting enabled and stalling disabled (sCR0.STALLD, matching
> >>>> the downstream terminate model). The stream ID map is per-instance
> >>>> configuration data since it is not discoverable from the hardware; the
> >>>> SMR index allocation keeps ASID == context bank index, which this
> >>>> hardware requires (downstream msm-3.10 commit 4d92ea10aac3 ("iommu:
> >>>> msm: Use CB index as ASID")). Also set CB_ACTLR to redirect cacheable
> >>>> requests to the L2 slave port, as the downstream driver does for every
> >>>> context on this IP generation - on MSM8916 TZ owns CB_ACTLR, so the
> >>>> driver never needed to touch it before.
> >>>
> >>> At this point, would it make more sense to retrofit this atop
> >>> arm-smmu-qcom.c given all of the differences vs 8916?
> >>
> >> I'll take a look.
> >
> > I gave it a try. The GPU SMMU works with the arm-smmu driver. The only
> > concern is the VFE IOMMU, which can be either OS-managed or TZ-managed
> > depending on the firmware. But, I guess, if we ever get to that point,
> > we can let the board select the "hardware" compat string.
>
> Can you share some more details on the "either" point? Does that
> depends on the SoC? Or maybe on revision?


+               if (qcom_scm_get_feat_version(QCOM_SCM_FEAT_SEC_CAMERA,
+                                             &version))
+                       version = 0;
+
+               /* Old TZ does not manage this instance despite the sec-id */
+               if (version < QCOM_IOMMU_SEC_CAMERA_MIN_VER)
+                       qcom_iommu->non_secure = true;


-- 
With best wishes
Dmitry
