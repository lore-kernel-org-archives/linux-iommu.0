Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985070;
	b=dt23DLOQCJt20QSjeHESa6JewliQyUjZGqtdHpShBQ4ZBi470J9kVeLYc35yAxTItkz2
	 52HRMfMpkJJPPzCDrvDm/rVybiPKik2nVGRCe1uq6dRJxEtrxzbraN1KlS6u0w0xrrbjN
	 0Nm5yW/XTGa/17eooW1NHaCEV6T3KmAQk58tfFDcTfdplPc4jtBU9F/jFH8IE3itZ0dKc
	 Mo1JkguhLS7pNg8w5WJXFVwDheXjhCSOE6Fq2fQshd0J0KBYqJmZ4JbRJTCMylPf3c6k+
	 mYTrqp4arQ72KgqsIzfYXvko/+HRlXdA9Dmw1+oQ0UqB4mkLH+PVI6Ml3hj9FfPlSkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985070;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=uX2qOEceYiMhbJkZqAoYPobXy+llgr3mDlWrdJ1kiiA=;
	b=Rss/dNXJUHWW1OIGDkC/Ll+F8YjUcT+EGilSp9KB5yyFbJ07dtodjNpgGTZvkJUr9P3Y
	 fm1CjrmFb4Q7nvwahgN6nMaE+vf7SenmId9SEGyUK0WVfPfDWqzh276ADmufX29IDuA1R
	 yTDkI0iz9eDXFycm029caaWIC8LAmLWlz216ycxuVfRPzuX4cEhsCiVupQqW9pw7C5j/N
	 Eqm4AeXCs4WBqM1NXlUS7q5i3s/YfCBWxGu9gWi/XiasloAdwyTswMP4ApDD2q67gl+t/
	 TWELAzCkLEsxLiI/+WvRWjf4BtGVOWBWOXs7NfdIZa1zfZNE5T8SNvpRwlgxkXa9IMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nG350PPz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=abJPzM4Z;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C825D606A337
	for <iommu@lists.linux.dev>; Wed, 23 Dec 2026 00:17:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C825D606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nG350PPz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=abJPzM4Z
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BN0DM872615153
	for <iommu@lists.linux.dev>; Wed, 23 Dec 2026 00:17:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	uX2qOEceYiMhbJkZqAoYPobXy+llgr3mDlWrdJ1kiiA=; b=nG350PPzhNcj9QkV
	LaSVIZwdkRDvN6U3eVIvbHOrgeWOSpGSFCY/29kBQpxVTvV6TmjgAT61BoO9VFsS
	lDXGPyJ3FtEON0RkqipQFZ4+ICzEe/7Eimb/Ui6eyTsgwdHyvPMC0SsLFlx38EM3
	b8NXaKrMRggmoHOMzAg954LKP5zyQT5db7BqRCpy+dC3dCXSUSJdeRoYWFYDCMct
	9o1Nwe1ArJZLxgKDbEv60uqRA6kOvnvbfDoFX1ePeNgyjrV8lHnTYbaPWkxRjLiO
	pD5SKyCODRDfYksjqRLciTQP3MSL5ZknQfQTILQ9fIa4ihO4+ZB68hjS6c3wXc2/
	qu+b9A==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jr3jp00f1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Wed, 23 Dec 2026 00:17:48 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9528b562a8eso264785685a.3
        for <iommu@lists.linux.dev>; Tue, 22 Dec 2026 16:17:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797985068; x=1798589868; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uX2qOEceYiMhbJkZqAoYPobXy+llgr3mDlWrdJ1kiiA=;
        b=abJPzM4ZXzJA1IT4gauARWfSDIqBz3Q9OPyKfXTTv7dXQKx/VOtcnLx11Be0HHdjnH
         haxwHPgRBYQvgtPFI2d110RnKKJi1hoN7ICzDehjIpNGeOZofxBS1N5MZzsoo7U++Oa2
         JoWLBpNOHBrWNBt31Eajlwvp6d/ecbUbCcvgO/ig584e9ANiDSg8ecup8YZlNa1Wlcgr
         eO0gpz4Ob1GkWv0PvMm3SjHdI0+CK759H5HmITlApnurmssSlQKmNObE4/4RbLAULj5Q
         dJRPZHKjCImciPVTUZfX7fBZMzXzsRLgoqzlotLy+OcKoC9P1Xs+VQDnZ4Q2hlxGzrrf
         muXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797985068; x=1798589868;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uX2qOEceYiMhbJkZqAoYPobXy+llgr3mDlWrdJ1kiiA=;
        b=mcREI5H4+DUzxvsXg2RAFB6uLIQJ5CWWAj5CvKtvcVvAavB2KDrEXbLKd5OfwhNc1f
         VnwHlInZ54zxrha6GhccqskdiWuYJHezjYyElGOXKA3MyNh5RyZSVxsEUa6ah5prUTqp
         a9Gymfmz4iPfAuZEWiK4aRV6cV8b4eOmx0+GqxBMSiH5JfY8lNdhMp3S8Vj8AOYE/1/S
         quOqLA7e1ByiK6QkAwVkwsIxhGKP1mBg5lt4OKjS1xff5eV3FlsPWoxfcmSpMuRXiXPq
         ycXhiPtQihEaHZzKvN/bxhQCZHOhqV9G9pMaGFsfHioMOf1i9oatXZprD2CFVEs8ScCy
         PcYg==
X-Gm-Message-State: AB4q+uEaS8hBm1Pgo54plTUGjm0B4Iy+pG0BSVnxp/eupGuPEZz9W1bC
	6fUkCnHb3LkZdR+YB4ip5TBoRoiE5Iqi6JB14WXdynUYCSm50Ri1J75RJI+Lq2wS2DqEpFQMIEX
	RgTAh9wB6G49Idnd+RI9dfNGok2U5/VigyjFpw0rIzzXG6atdEEy6AnWDGQ==
X-Gm-Gg: AZFdTZfO0zGbfzD0Xb30fRXsorHZNfLML7LSjXNBZ1uJgXxjsZlq4MRv0bq0b/caiTm
	Uzr30/tZlL3ECyitLjS+HJlx3xY9AX3egSvjAhi0l6iCJZk1r7MHXDGYpXLMUiXr6DGIQi/Gg3T
	qpnFrgCZnGhALvyXLc5S7++uOxHEpEDEjLNPEaGsS4742wY6gZPH5lTp45xzEbJmM0zMLqkbMbn
	tA1xfMufm7ArCsPdQdd33I0r/aGwOYbTOoYucw/vBY56ewr7gJa3gyoleSO2NSgQza8DBiciBZR
	0v3P7Zr7vwCZOTnPLibi02ZWvTQfoxB9vx7PiY8TEcqIhDd2oaKvJfu+MXFC+i/UJeiKZRPZv8K
	ttH1lZEkizLMCGK+1DWVPuRIXsEnA5NLIWL1Ou+p0FvPHCmq/GdKPr6qSt+/nh5KGyi6WNxVdd9
	RZRiK5qC7Nr2qmplycabXyFmN57iVVjaz7aEwHTqsB8w5JyszMsI0hJ6aAsMT+rK4peMm1mioQ
X-Received: by 2002:a05:620a:318b:b0:949:8d02:38aa with SMTP id af79cd13be357-9562c9bdab4mr682830285a.51.1797985068005;
        Tue, 22 Dec 2026 16:17:48 -0800 (PST)
X-Received: by 2002:a05:620a:318b:b0:949:8d02:38aa with SMTP id af79cd13be357-9562c9bdab4mr682824885a.51.1797985067431;
        Tue, 22 Dec 2026 16:17:47 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b65e1bdsm28488521fa.22.2026.12.22.16.17.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:17:45 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 02:17:01 +0200
Subject: [PATCH v3 07/19] iommu/qcom: detach the context banks when a
 device is released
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
Message-Id: <20261223-msm8974-iommu-upstream-v3-7-4a3c5e71e61f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1346;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=IX4tz/L5KF1QTOcRtQlTAZiNL28OdCn+rq3X7FhvTBw=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7a2MEPwI7HsstBJ9hOUMp9G6U+euv4kv0Aa+yMtK/3Tm
 cuO6i3pZDRmYWDkYpAVU2TxKWiZGrMpOezDjqn1MINYmUCmMHBxCsBE9sdwMKyOU2e5wh1WN0+u
 Ip35QnimQLWeN1vVDOVVSsyv42MffXXh6Ipe9k3YRNL+5uVDMwyeKbRoMOlGfuX/EHnav0pS1cV
 nYdpHpSe1iqHbnyVlCn33DF27YM0Sp50zJ06vN+N8y3Gtj83D8qSVbldmoLvDsunWSky1Gw6yec
 g3cZ/USmT0OnXj4Q7ja08/ffx23dnNYMr+b9qRrU4dwuXTZJ5KHax/2qXE94J/x3ElrXJpkb/yz
 +U2s4n5LNjcfX6SyyWXJ2qFQaFcl0xCmGcv+5VQevLGVqtmXeNYmxrnJg2xf07qXJ2vfzz//G56
 68vQjjdfPj5feHaRtM7bjcv+Fmqs/mTPVd382r76Y0ofAA==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=X5bHu2Te c=1 sm=1 tr=0 ts=6b2b132c cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=b63D7KaSshglDgVTj1IA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: Z6gGQtT49myCVxBCH2Sn6MBo1HEON8Ix
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX03StS888TPZX
 7qdtkDyIDaw2sKHYhq+j+zRGtLy9uHFLT9lgE/mz3MCuwb0hHg+krWesNKI+BF1mdB3nqYTF8d4
 SXg3irKUC5rttpJjdZ9sgaQj6juuZEc=
X-Proofpoint-ORIG-GUID: Z6gGQtT49myCVxBCH2Sn6MBo1HEON8Ix
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfXxAEmzO3RgzOH
 XB5zGM1vMkX9Ak+T0Wnw0+s+LshUWRO02PYd6hLIuA33rZZOjPMBOlTxQ4K50pUQKZg6pl8jljl
 abc4rtxYSUbmeQLa3Pkr7R57iW5akYlc6ZWINrctXdvltz9Q2cQQ2Tp1zbS61qOY+i/yfmQEf9Q
 NPNW1mCecK0EKTNiwC3pVCK6Km01S0DeuPZ0pRxC8/7Jl64cudFdziVGKwoKKPN8kLndSecLTm2
 K+T0QsYGmrOsJTLsLqTYOxlqnPQnPxNqsgITaaTyT64DMNXa3kiV6WhOUIB2YWN3JqHozUNLrqQ
 TrDFnhtgYbJ2/57LcRK/pQzYD0Cy5lqRS9Hmdz27bhBpoipXQJ5pEb8GU/kzyfoX/bxqC8Y5r9j
 mgDPeJfIaT4ZT/fWVgdUj3GHxN8JzNfn25xpO91gsFcH+uH3r2cv4JZ6dChJbu/2IQFL0HlL50z
 yIq1Pw4IymuzHbWYtEQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_07,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 clxscore=1015 priorityscore=1501
 lowpriorityscore=0 impostorscore=0 malwarescore=0 bulkscore=0 spamscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612230000

The driver provides neither ->release_domain nor ->release_device, so
nothing detaches the domain of a client device when the device is
released: its context banks stay enabled, translating through page
tables the core frees together with the domain, and ctx->domain is left
pointing at the freed domain for the fault handler to report faults to.

Use the identity domain as the release domain, so that the core attaches
it before releasing the device, disabling the context banks and clearing
their domain pointers.

Fixes: 0ae349a0f33f ("iommu/qcom: Add qcom_iommu")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index 26a8a94c64b0..841d09838c97 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -640,6 +640,7 @@ static int qcom_iommu_of_xlate(struct device *dev,
 
 static const struct iommu_ops qcom_iommu_ops = {
 	.identity_domain = &qcom_iommu_identity_domain,
+	.release_domain = &qcom_iommu_identity_domain,
 	.capable	= qcom_iommu_capable,
 	.domain_alloc_paging = qcom_iommu_domain_alloc_paging,
 	.probe_device	= qcom_iommu_probe_device,

-- 
2.47.3

