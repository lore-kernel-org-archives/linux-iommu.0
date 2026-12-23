Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985081;
	b=nmXk+i8bTmJOGl0JTXDETLYm23lLiwfmkwveJO+SkZ6abK3H0UzL+G5yMX4YZNjtd+fg
	 DOURSmhTu5HOGNXVEnBPQKf56nCg+AI3c1+pZbSgHMVmCPd0H54Fuf6Bc8X3yYCz1JyQf
	 C3KvAqmplsV+y3h4c3C2agjJpqhVLfn6M8kKVV2hf/UxGplXxGrftgfDk5bHlQ7vJ9EgP
	 sAZj33XJ49WSWIK7W3+bWvBOLytjHa7/eIx1kLbY+odb6iHib/0tTGX42jF9mDB0nxM05
	 e/9O6U3c1MaHJIfb6BB+mCPjP7slvW3F3tQYH5rbSLsjbNqsyc8pC/b+OSPw5Pt/lEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985081;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=2NrZouT3ubjlhCQkJQLmkJok6J+shz1HsVMln9DShjQ=;
	b=wTyyxOgmL8tfG3j0zkJbnlS0/wzQrXHVdy2W7prFWIlBkq9l/VNwsSiOKpe5ilfOjQjy
	 jOtDSA9R+RO1kLV3D5VBn0QdvDzbttnNzL300lpcHCISlgCvMie7fZnhdyDYkfEUDWxjZ
	 AvbO8pqDWWOaNJB7eF4Veua4qLo8wCUZM6E6PWxdyUbe+p/kZfWUxwhTk+zS6qDS54myU
	 M32GHVevYd6RHYoXoGDcexjcpyWBBuy9uHGrUXr5b92iFUOA7XJRttbKRqttr7eIzqnvZ
	 2jVcNncCRmZJ7gyBWBbLfsJITbksfQnPoO1Z/f0yKpFA9vBvqyNUeqeMpPbotxtX8HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BMGq9cQ9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="bSwnFfQ/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4523606A31A
	for <iommu@lists.linux.dev>; Wed, 23 Dec 2026 00:18:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4523606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BMGq9cQ9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bSwnFfQ/
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMKa0ps3566364
	for <iommu@lists.linux.dev>; Wed, 23 Dec 2026 00:17:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2NrZouT3ubjlhCQkJQLmkJok6J+shz1HsVMln9DShjQ=; b=BMGq9cQ9ZehKb9Jm
	ttlA0dHre3jnFH/sl1OPZ1ITFLvw946p6RvlsJrOjDQh0dowHd03OslaDMG7TdcI
	ce6XsT6IvCt/0Lx+a/yOIIIK2I7918jypi7oG+8PUG7s9HfzHTZZFQYTNYK8YXT6
	TWkVnsEE5CC/unzA7sU+7FupK4KjXbUViN3j1piCNd80x+h00SXS3amCy7uU032j
	AlN/8tgqMR6LmKM8sERznGERmf7bEjJHnLS2uRWfIte5BZJK7H0CoPqGBAtK+pKq
	rgBsen3dSKKsNT5sPfTC5IfcJd3EguYUAzX/Ayad1yyIxhwkdpc5eZziFhVQPG1c
	VEE0Mw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqujj1s0a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Wed, 23 Dec 2026 00:17:59 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-94b075c37beso318245785a.1
        for <iommu@lists.linux.dev>; Tue, 22 Dec 2026 16:17:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797985079; x=1798589879; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2NrZouT3ubjlhCQkJQLmkJok6J+shz1HsVMln9DShjQ=;
        b=bSwnFfQ/r/U/75g3M+1ZRrHxBP5O7fheSGqQ1D16OkOvfa6Wa3Rn3PQWXQ+d4RP595
         Kgm81USc4XP/SFYQ9pv6oqudomIgnL4fgRRViQtI5T6ABSGhNsFeRjnTuS3SdpyV1I1p
         IsnQmq1fo8VI1Gut2qzWuP3EZoZ1dTs1R56NpKcJxc14wN7mlWjK/5id7uN7AmoJ4VZF
         OAGv8lkarpjTnJK9EjFUR5qpDnKTyjHsCXgBiM+dfoRNpUsquNSeudebj0pCpMyr/zAu
         E14AO89XzOysCZi61u5cmi5xAGHGpDldxo7GICwUIKWrLgT1A9ikRj/wVBQKvNKzeEoX
         87bA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797985079; x=1798589879;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2NrZouT3ubjlhCQkJQLmkJok6J+shz1HsVMln9DShjQ=;
        b=bxc4oNurk33VeZ5P/UQn7+Rw7nokWhpC0sYouFQKVsRjEAN0uwY55lu6XUlP44Nc96
         yFRX607KQ3aacakiYMacftLQJ2kt7MCQp1J0qg3tH5oY2HoQdH69+lRnP+AIYpHd3Jb4
         XSDALNP42XnEEshIwfOj/R8SXtCno/ppJAytGkl71sE5LiYn4dcs0G43A+A70xVqJseN
         L51egmGfoE0CxKb8Ly7Mbf/VAXGYUaavCSH5ZvPPGDEX5nynTBu1aHVYV5ZQy/0IccZ8
         pNYPsUGMJqMeCf54PRKXRWP0/wfnHtPCgA2VjN3zyXPqJrMC50jRKaF/9DD9Aq5JIcCb
         lf2Q==
X-Gm-Message-State: AB4q+uH96jp5IFs2kT3KgM+njkyu9BfTCNNm9bawnvkzZ3d+qYMfEq9m
	jB8VpZmjtZoZjwsYnnCf+Lw8KD+s9tjZ7g8sUg1pX3UVT5vu10+Iay9zNLQdWLihfaMWG29/1q0
	Nl3GnLbA2frtxRVR+2zAqQVSn97tS1OvWBt6jBYy3H8StuPo8YRiZm2MIcA==
X-Gm-Gg: AZFdTZeSvrgzUzcejXJi7rk41itWXWEqk9h6NPAZnaLwpgbWVrue6x+h5fGFBBehQw5
	sybHO/mh8s2en6yS0GYT54NmreBrrqRV0l+nj1cahNQrEKtQcrEa9XwpFzmljW4Qhflk3fwHgqF
	p31vF5NRBrhCq1MgPqJr3eHuDLmvu54nNtUNYoRmU/jJSlYoB1PKLVBkFq+hclN+M0XsSxGju01
	c1IZn1szAUVm4bJBI0l9ar59+H2g4QRw+c97H+z4MnVWdLwbPk+c3TUI//qJXLM137Fou5RyZm8
	rzxyo1FDkX+keezGrGPT+Yi5+u3twQIm5YDhkZyVtEGNRKnNJpImhl9pTZPQCZbLJDQlFQfmZAe
	BghvnXsToOkibWT307T98z92wHHRa6+BStC7qJE2VuY0dQXKfan721XwBTk7JYayJRgq/9rQ48J
	X7fDYzZu+ux90oC5JHcse7Er6MK7ZdUY1QUpJ9SzMrTxMb6OZ9iJEukRJACAaBVbZ+qbpdm6yz
X-Received: by 2002:a05:620a:1988:b0:94c:ace0:b64c with SMTP id af79cd13be357-9562c7c8557mr752178885a.40.1797985079074;
        Tue, 22 Dec 2026 16:17:59 -0800 (PST)
X-Received: by 2002:a05:620a:1988:b0:94c:ace0:b64c with SMTP id af79cd13be357-9562c7c8557mr752174085a.40.1797985078578;
        Tue, 22 Dec 2026 16:17:58 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b65e1bdsm28488521fa.22.2026.12.22.16.17.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:17:55 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 02:17:04 +0200
Subject: [PATCH v3 10/19] iommu/qcom: allow disabling the access flag check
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
Message-Id: <20261223-msm8974-iommu-upstream-v3-10-4a3c5e71e61f@oss.qualcomm.com>
References: <20261223-msm8974-iommu-upstream-v3-0-4a3c5e71e61f@oss.qualcomm.com>
In-Reply-To: <20261223-msm8974-iommu-upstream-v3-0-4a3c5e71e61f@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Alex Williamson <alex@shazbot.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Ulf Hansson <ulfh@kernel.org>, Luca Weiss <luca.weiss@fairphone.com>
Cc: iommu@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org,
        =?utf-8?q?Micha=C5=82_Szczepaniak?= <m.szczepaniak.000@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1704;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=8s9ObB8navRKQ3ITAkQpro/5ARLLT29mhgxcWP1fe30=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrKxMCLvDDrGJ/TR8Tvj3zteq1qIeXvidI1Au2S
 ooUhwLoPAOJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaysTAgAKCRCLPIo+Aiko
 1by9B/4hhICSN3/DwjYUXJrvQ1Oc7ImVbwJPmPYi6oD4ZWyRA6UnWQyQ9wW76VW4T9Gz+EGXa2c
 Pc6fRBEHy5G1jUpx2gSpwl4QaObQl7UXFWw6c+3boHB7lUdDxfr7f3GkjEESZc7fsoBacDJbh7V
 lA1rxNnGV6y8cO4fYkXEGxYggqmuY5gS6OYs+le+3PKKy1anuzVvY7vt+HwhlR6Wgzcr25OU3aw
 MstWjCOK7yVHNGnypd3utnDhsz6ekOQ4PKiMv3Zo5u7ywyMJNNfE/WL+zVAsTYNgyz/lH/gHegA
 wbdGiDPr6HRr5dAc0pRjyUaRHVB/U5N/LXp0ZY/Wm5Xp1mJh
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=O5OsLx9W c=1 sm=1 tr=0 ts=6b2b1337 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=N8QGO60PzOrCKgfNF1IA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: 1aEkp_31TlNJrGneBnahMD6s9kiYwW7w
X-Proofpoint-ORIG-GUID: 1aEkp_31TlNJrGneBnahMD6s9kiYwW7w
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX6ky/9jObELJO
 05x+G1MC5wJM9rr0rJNz8R3IDGvIvGIEUwspgWWsMolJCZC3sInOBoHBOcqLeEaIiMeiz5OsF+4
 vmeM88j97mHrwbSFJ6LNpSqq5PuABTE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfXwL6yjDrMFV+3
 nUOfdd+ETGSkbo6O+u8N9iM7PAGUpIRtC1C1uDf9OSKlwAbV2hv6juv0dmRHfmET6dU5Bzp3ja9
 /zwH/0Y6T1ZFzhRjkcCi8mYZ1KM1bJ27+ukeJWndnwYKxF7CM1PiFqHKESe9FeVbNf06Rf5DNtb
 QYMmJHiNxee+GQF9WCgE/F0x5txqUCmHlFSR54/7OGom2/nuyYTVt2k2POp6PYaW8YlIKALAzox
 HfXsVm+w03awOW0kI6gg1QIQFzYd7g8use7if5EBdnYUHHm1w3L9ER11Dbab7/4Y7ElYU8DUBdf
 LRy7E9koIcVDHpt5nY6KBMNGe3yqG1YNczMZ4nQcYzk/lG1zSwu0CNADT25BCyMuQPLqI2cGpPQ
 WaeVRKgkyfIFaqCjSIiOYon/fv8cIOceuyTQsobwodasop3wYTaszlwk2fQdykYo5FOIlJt31eG
 ipkg1bbuF4cQ7Zso0+g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_07,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 phishscore=0 lowpriorityscore=0 bulkscore=0
 suspectscore=0 spamscore=0 malwarescore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230000

The MSM8974-generation QSMMU table walker raises an access flag fault
on every access, even though the AF bit is set in the descriptors. With
the short-descriptor format the check can be turned off: clearing
SCTLR.AFE makes AP[0] a permission bit and removes the access flag.
With AFE set, both the display and the GPU instances fault on their
first fetch (FSR 0x4) on the APQ8074 DragonBoard.

Add a per-instance no_afe flag that keeps SCTLR.AFE clear, as the
downstream driver always does. Permission checks still work: with AFE
clear the full access permission model applies, and a write to a
read-only mapping still raises a permission fault.

No instance sets the flag yet.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index 0e71b8693919..89a2c2b26f02 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -47,6 +47,8 @@ struct qcom_iommu_ctx;
 /* Per-instance configuration, absent on msm8916-style instances */
 struct qcom_iommu_cfg {
 	enum io_pgtable_fmt		 fmt;
+	/* the walker faults on the AF bit despite it being set */
+	bool				 no_afe;
 };
 
 struct qcom_iommu_dev {
@@ -369,6 +371,9 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
 		if (IS_ENABLED(CONFIG_CPU_BIG_ENDIAN))
 			reg |= ARM_SMMU_SCTLR_E;
 
+		if (qcom_iommu->cfg && qcom_iommu->cfg->no_afe)
+			reg &= ~ARM_SMMU_SCTLR_AFE;
+
 		ctx->sctlr = reg;
 
 		qcom_iommu_program_ctx(qcom_iommu, ctx);

-- 
2.47.3

