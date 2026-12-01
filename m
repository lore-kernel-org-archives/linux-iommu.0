Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796117900;
	b=fuz2QYVk4G9+azTfQ7VfcREsS/wWss9yNGrZZIu6bPpoMyngvCcHDjyUcTNnbHc/RRGl
	 rGlesAYvgU9SCCLsUBu7BD2zPiNp7MLMU5aJQZWLrEAjY+v/Bj2kBzdSEnq8Gsd7W8DAe
	 RS7Xd303J3abkvHX+BaPjVSTkf16I/yflQCAKqlATHBnU0RzZ7OEkXwXHaOPxYSnPXZTt
	 tShK57z7ugW1ceAxbbIsK6gvwy2Pw9ux9Agiz4QlnX2tyhQDKB9Lzd4ZPcPUOj4tUngRN
	 4KeGsVlaDEA0HTI/+sCzackO7acCCr835idSkONNEYZcBADnw5xoI5xagmy75IgAyVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796117900;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kxbgaat70hPuqDFMx7YXYMOCjpoTMBga+BNhgoo86iE=;
	b=miw5ZftRR7cYd/Olj0r2pSjAEDNRSo/zv8JQvRx1OZhe7ENzcxHVG/9XvWKHMb+JF7wD
	 zylSlErZ8lGv1krzjcibMraWcN8+EgyqDd0s4ows7IXdBAW4Y6n6v+iCu2DvlYZ//c5K7
	 +C6+Kk2Lu6FB6Um8qoRJeMaeUaCAbTzfZSXFkbJcHqSdYv31RwHhboUcWRYlzi5NFDkxd
	 7iaeXEvYpfY8pwGiEC70Y2soxSJIZKD6QQRoWZOMudQeC7KHYl6K0CJjNczE2LePFLtrr
	 IuXjBOFLbmcLJcmaFF5R7qxLMGoBokpnCAKy1mheJfnhomTAjLP/U6WczRi1XJbBUEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CkwVKZz4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ET0eDp5L;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30D01606A332
	for <iommu@lists.linux.dev>; Tue,  1 Dec 2026 09:38:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30D01606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CkwVKZz4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ET0eDp5L
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B17uuiU2693555
	for <iommu@lists.linux.dev>; Tue, 1 Dec 2026 09:38:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	kxbgaat70hPuqDFMx7YXYMOCjpoTMBga+BNhgoo86iE=; b=CkwVKZz4+iSLr1jP
	t77zjiHEjlQwIw09U+2UG/PQTw2PSZSDG5IOlep2hgxBjWzT8+EGKS0JlRhz4i2U
	/7nTGMUwhae+ni68kqF7OVEytcbHs3xZNg8jTiIkBAQ/TpCo9VJifKxFjWdJYKD6
	1b1DpOzwK+G9CxTYQR2HvzKSfkbFuDg6XeCUwLnExqkm8BhCGBnNqgt68QqezOPM
	g8gVrwUUD4fajQSMg2DrXIUWmdaCjoL3K0L0YZ0VhOO3V5SZfh2yKBwOCI7VDiL/
	ecg2ZGeh0CM5CkDJZf5VApavsPwUbABRQXMU+Z0bWis7+aU0Nb05rQyNuW99ubTG
	CGCzCw==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ta1ge4j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Tue, 01 Dec 2026 09:38:19 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b539019e1aso3596827a91.0
        for <iommu@lists.linux.dev>; Tue, 01 Dec 2026 01:38:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796117898; x=1796722698; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kxbgaat70hPuqDFMx7YXYMOCjpoTMBga+BNhgoo86iE=;
        b=ET0eDp5Lq/eZt/CrwEkeFOk9UtzyXb6oodLK2XYb6vZyXyH0dZa0lMRclc8fVjen2g
         XFCsFMhczEvhalkMpmdFu/WuHaQWZjvlOKEkCs31cBwkhbxUJh00VtGLyTwES19htlZJ
         J6pvENQWl6m2+l884Qe1UKCy9kEHD8Qm3lDskfw+eDqoZgFnOuCOENqMW0qqsDcxIdYi
         S8so4rpTKEYgt1NeoQLHFImBCtCeXfJ0B51ikNIiJcRL3xf+4VvdhSM5NIhjmR/PRIzz
         XMiD6PSW6KeHJWp4efrA9/aDeGjpbrHisTwltDao1UY6EUp6MuhHGLCYgk7ykVop2Ekv
         hoGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796117898; x=1796722698;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kxbgaat70hPuqDFMx7YXYMOCjpoTMBga+BNhgoo86iE=;
        b=DDdGVdfQKBdy3gtwkZk8grvc+SWAJhTAuhqUkklFOEh3VB4DodxpWzoJWd/geAEaqj
         NvD4b0EUFUxOqL9WzTCmQ504LtFH/HYm9kTi0VBW21KoFhmY8B2MQj+4hVpNS3VSGpxk
         UJljgCTay65vf6xZ8byLBBx9jl755ppW6RAAHAzeDbtUCR5TRgz1MQMYiN95jFsHAmcf
         iSCAlkzc3lnBlDKYKSC4Mu47rk3HbEjeaRyay/UUzi+dm9TQHu9+s/p8W4rfAgjXYyok
         YOBWP7BcXj76ZCRJEqIcXn/nTBdQ1qXzaqZGRccolKH8jcQm63QUxjGoxYKGebvUab2L
         AVug==
X-Forwarded-Encrypted: i=1; AL+hErG9eIRXtFeVgAZP8/QYOFtJMvcI6g5+BNGNMbYpZDWd5Ha0au0R8FmXxOd2P0E3uHXPLFtUFQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z+EDN4qFsFRYtVXqvDHxinO3Gq2/pa1Ca95EtiyqBljdngmvLTs
	gPq6BHCu10C2/UWF90p+NUJZnwg3PYL+ND5eJA8o+1DA1X+n54CPJXDy7y6An9NC1sTc0sSfmLi
	2B4tiG3wbj1zGruCRSZHlTWdjPOZaSPJJ0fX2BBfZvd72GywO3CadMv/dXYIpzJKVmg==
X-Gm-Gg: AZFdTZcVBL75bi9OhBrLrV3rLJX3aPuEoyAHieMOjc2W75eTQApC8GDcu4b8ZxCbHWC
	wZQc+0hmeJZ1v+eO5jjd+u12EWUBvYUnaWuPz+uUA3VM96RojERToV+g+M99ed5hzOlWiBdBDeP
	Ri+B/neBUH5MEsF8GWBAxNDhrpFwlTU2weven/jSW4nwcVPRvsDBZWF+NqWecQ50f362zprJbs3
	TyMSs/wHf47F61LY+Gd05oAJOPHjPzAFsOdHAAQ1o9qvmhruLFV+vNqecvTm5TCXUrgMem4rn/7
	3D+9uqmIqPsvp2eGs6NIJn8tbmMsOWWgVcaOPyp+KbxbHgW5AchVOaXo1t1C2CAB9luNxActnxX
	e7eDDexBJev4QA2YdROwj5sHCE0zfuIv++dcYpxr2qIPaJhDBmkxU7n1OKWe7xHmtLwcWraBN5w
	V0rYqx7Yo=
X-Received: by 2002:a17:90b:1d03:b0:3ae:898e:a123 with SMTP id 98e67ed59e1d1-3b41c8ff729mr37621197a91.14.1796117897978;
        Tue, 01 Dec 2026 01:38:17 -0800 (PST)
X-Received: by 2002:a17:90b:1d03:b0:3ae:898e:a123 with SMTP id 98e67ed59e1d1-3b41c8ff729mr37621171a91.14.1796117897499;
        Tue, 01 Dec 2026 01:38:17 -0800 (PST)
Received: from hu-vjitta-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b44b7c6513sm28361475a91.4.2026.12.01.01.38.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 01:38:17 -0800 (PST)
From: Vijayanand Jitta <vijayanand.jitta@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 15:07:13 +0530
Subject: [PATCH v6 3/3] iommu/arm-smmu-v3: Enable contiguous hints for LPAE
 page tables
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261201-iommu_contig_hint-v6-3-674811c372d5@oss.qualcomm.com>
References: <20261201-iommu_contig_hint-v6-0-674811c372d5@oss.qualcomm.com>
In-Reply-To: <20261201-iommu_contig_hint-v6-0-674811c372d5@oss.qualcomm.com>
To: Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>
Cc: linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        iommu@lists.linux.dev, linux-kernel@vger.kernel.org,
        Vijayanand Jitta <vijayanand.jitta@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796117884; l=1056;
 i=vijayanand.jitta@oss.qualcomm.com; s=20260301; h=from:subject:message-id;
 bh=swQyxh9Z1tLhZzHTiZ70b5IMu0koRMw/89ymn/Kr+10=;
 b=hzpB6uu4vKf8cqnkqE6AbcaWCch1VdduyhC2pKqiEBg0+dQcEK84GzLL3XQp9RZGfPvPWdEqY
 CIA60YByqTIBzOd9ynB4C0MH4sc8LSt06WVCvzqfvvnIrYY6+6GRQUF
X-Developer-Key: i=vijayanand.jitta@oss.qualcomm.com; a=ed25519;
 pk=Lpi7Cs3wHe8KZtqvyci7FTOLzsKpEHKGCaPNZw+1zRI=
X-Proofpoint-ORIG-GUID: e_qjVQ-cR4tlKlZYp4dSQ_A8Lcn_trdn
X-Authority-Analysis: v=2.4 cv=SpkFe/O0 c=1 sm=1 tr=0 ts=6b0e958b cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=683lo2W1wTzxAyp6ci4A:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAzOCBTYWx0ZWRfXw3zH9rP0rd65
 xWoTPZ74GyEsWdHKuu+d90/HKfj2dU/wVaxrDwZ5ft30+rmsYnGUxI7OePSm+tL2XfZ3Mr9mMFq
 prYJv2Gq3Rih006bQ5MaiFE+ft0bja8=
X-Proofpoint-GUID: e_qjVQ-cR4tlKlZYp4dSQ_A8Lcn_trdn
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAzOCBTYWx0ZWRfXwEEJRaq50aQ1
 vW+Xf3Ub/T+wUq3fSGXfBKSrI1R4RpnqcUxjJCRynlwFLAeyzrXEVnsTXpJCOu5+POGFiFSyPdh
 BtppTuDhMsnL0JGoW8bVgMhoUbJvk0k8/VWOP7IhDkPQDaXBvaAcS1Wn7ukfe64gSYPUkHtL+16
 hcaDOXK8gpyf2C6NN70NuQG0romV47a7kmLJM3Ghnw5Wpc23Ov3YUA3JopH2uNKm/cxmcg6H63c
 0jnhFDR0jxQXKLjpP+CYpZsMuU4Fv/ZwoPz+iTpbGTEU3JcDLK+ysWNKbxN7bLEfimtQ+zGUeZX
 9asP3aNINuB/4tY04q7SMW9X4FlrJZyS01GcAOH4zilYalQSrO2EvKBZekY2/7Iwq56Z3YZ7eE0
 AIAmiZhHnwAz7e5BQSvgat+PP+LorlBGENB145ahAovCNlxzpwuxLsddqTMDPzifbSsuKoVLIqf
 VTSWGubeRSWYOG0oOhQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 impostorscore=0 spamscore=0
 phishscore=0 adultscore=0 clxscore=1015 priorityscore=1501 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010038

Enable the ARM LPAE contiguous hint for SMMUv3 stage-1 and stage-2
page tables. The LPAE allocator derives the effective CONT mapping sizes
and publishes them in the domain page-size bitmap.

Dirty-tracking stage-1 domains also request the feature, but the LPAE
allocator gives ARM_HD precedence and disables contiguous hints there.

Signed-off-by: Vijayanand Jitta <vijayanand.jitta@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.c b/drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.c
index 5732f3ba0122d..2126e91244e8b 100644
--- a/drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.c
+++ b/drivers/iommu/arm/arm-smmu-v3/arm-smmu-v3.c
@@ -2928,6 +2928,8 @@ static int arm_smmu_domain_finalise(struct arm_smmu_domain *smmu_domain,
 		return -EINVAL;
 	}
 
+	pgtbl_cfg.quirks |= IO_PGTABLE_QUIRK_ARM_CONT_HINT;
+
 	pgtbl_ops = alloc_io_pgtable_ops(fmt, &pgtbl_cfg, smmu_domain);
 	if (!pgtbl_ops)
 		return -ENOMEM;

-- 
2.34.1

