Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797680961;
	b=yAY6brkVKlCh9SKruafIALxqWEN3bPMHSkk2gb+BtgsR8bWj4qzarSo67Q8TE3EW+YIs
	 9QH5sIBl+UwXHQg+tkXReTpemOOuKFaRIw2Y8WioN3Z0pW1n7QeMpp4KwZwhyyffLM/V0
	 hBkhwaG7gJbFEquPVr3E/msr4ejJfWnXX3vYp91/9a65Mx7Q8IaOPoCjXLxc7J4zJG99l
	 53z7fUg1u+ZjyFEQPGeltDTTvB0zTKL7WjrcbRwqzx+Jn1Xw35Fzg0tXgsUV6eGYUzibz
	 BxRIXev++WQm6nMFkp5WpxMOlCdgeXDSrJkwRbLFp+jtFWf3jSqHGBqqC2fupeegbVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797680961;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xDuDFy4YvpTnO557nanrWNArkzBVOR+gEMUtZFBehxY=;
	b=CFhtYUe4llOW9bE09pW0lBEnmh1nZKSi76sdJXs9GvbiC7s2xv+oqLcJBC5xU1GneC6z
	 KSxm9XXpS7LkSKlEb9nERlzafKxMuMH15RlZCTcKva9GRYzCZgttRmg6LwX52nbUIp2L1
	 A7kj6bPi66QpmcYKw7Hug6U7TJyCgwnHM470RFoaYXDx5SPRjteRpH1h/T3cQPyCn+TDl
	 wsHuCH+RK8oGB2dKZ/UCBGgx6Dn4CW4GpQ1MxPkjVTtXfhZmrawq2U3IzQD/N54GvfVSD
	 HBjujXJ2JXdcICxsU0omA4GxrXSKqWUGWzN7KwXG7X4hbQYgIxjhHXULp/yqdeztRow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BfThjf7F;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="QOS/Rkp8";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C162606A336
	for <iommu@lists.linux.dev>; Sat, 19 Dec 2026 11:49:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C162606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BfThjf7F;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QOS/Rkp8
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6uSRG3008051
	for <iommu@lists.linux.dev>; Sat, 19 Dec 2026 11:49:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xDuDFy4YvpTnO557nanrWNArkzBVOR+gEMUtZFBehxY=; b=BfThjf7FKAwGp8lH
	M9NRx90QGu+Gg8veOKjYYvYkI+J+ED2cdFLd//dVKevMGfXtC9scjxp7+5YvyiSX
	62scc4IbcqaCDANDY33PO9PNaV/Wm4lSqh7mLRd/71V6OaVTebMvvhX7PaLFfyid
	MmIftrSCyWVrh3IsaB5XWc+nA2iYSvndrwJJlvAoNBjO/nGp6iXanYUJyvQbwxbD
	BZVn4vF+u2VhMUqHiQv2tuJyBrVaqmO997PheiYVdOPP1nDjKnFR47y2hXPcN16j
	47Xb9NIK0nwGZTUs7T13UPcGLUx5wK7+pgneZoph3KPbX/em7ChBsFBCELNd2P3J
	0/q9lQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnk79rm3s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Sat, 19 Dec 2026 11:49:20 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-95266775625so31455585a.2
        for <iommu@lists.linux.dev>; Sat, 19 Dec 2026 03:49:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797680960; x=1798285760; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xDuDFy4YvpTnO557nanrWNArkzBVOR+gEMUtZFBehxY=;
        b=QOS/Rkp8k8SQ+jJuWorG4x70c9qn8AH8O0t+slHvC0lSGOintI565O4/OVyfYM3FgQ
         nuAozoXLUHE7KpWJJwXhxev+CTY3GzptVH1vukfJn9WnOUU+aLmSQmGhvwlpKOL34CTP
         I8F57ELPACt1LJwCyOYQjUY44qXqKp/w4AZC/nyRAabPeEpIC5OsMlj5r4Z8Xn4fKREt
         ZMW7dSh8o9p+UrvytEEr23haUyeGp5D085YJjr4ZqG8qJUCk096Ym8loLVqS0TKZKbxv
         +spAhAQXE5mrJPRnLuPMdY3zVODv0h3WPmNNtrjZ+whUqjgT8h62abZx6XgdVzpANyvS
         x9Bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797680960; x=1798285760;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xDuDFy4YvpTnO557nanrWNArkzBVOR+gEMUtZFBehxY=;
        b=YBfb/xe4EuN2b3xD4qRTQ0i8nBJ4pf4dTpgWSoKBBr5U2vlYX8aN5ZL85HgALeAt9T
         Kj2rVp5xOP4k2qSXSWnhvpK0t6VH3DG/+v7hxfg3+88K1Y65WV5bOSDu5bhUhkRyiutC
         om7z5CJQsmpHCrSQHSSdz0+PDgFVh0mz5TB4Z71DvBlL3kPoldwsAccxlj7Hv6XlmHiq
         gEjUuZsdXOVkcthYFmPbH7/iyjj4bQ6xk9QBtz5sb+Klji0SbOsHorxbh8Mb1U3MroEN
         Trb47Z0phSnJlOFGjW00rxuWkT0NFjwbeSvr+nJt0ympy7sFNz4/0c52urJzodtwUtg9
         TZXg==
X-Gm-Message-State: AB4q+uHRnMM7vXNTnKwkEsyzgSomkc2FpvnNDQEKxs7NolBpN75U2KJw
	WrBcZsMa2/DsFzA/+haTml/PznGc6uwebjng3u//U910y2yHh8ql+HGIoPq9DUotzExC86naOIc
	AK16ZSuw/STd8fwlj+wywGNift+bFWIG80cQqjnOMSfXjALjGZkdygOyPqw==
X-Gm-Gg: AZFdTZe+njyCIGKVL7UdhT+VdcJ1mVESCQ/LSqTSOSVArC3NbbwkpzgKM4ivVywRLZM
	BSQfdw3ltf8mE2hcEx7EMyZpMmiYaN+BbWPaVDH6Amiq25kyKpO1a7VHbZuZtlG1GMaesCO96S+
	ENn9hYm4b7Gcl59pvfhwQsj2VJoqY2rgaFKwp3SOFEyvjr+FK/6/M1/6Du4kAb/qj5/2hXkGXYz
	iNCUbn/lVL/f6hkWT9648Gy62cgW9iDaiHELSS+rYEVH3gUG81ElfhLffYIUKvTu36jeo6dCUmp
	iGLsFe9F6tNDJ9y5FV3v1hzUlaroqtaOri/XpjB3LO9QuBw2yIsJ/TK2+9j/cLUSjQn3jsgOcdT
	KOWQdJRJf0B/9BSKHFcVHLP7kZ8K3epEn/OF/660dm20+tlRj48VMbSORqBm+o50sfYeyIYdxte
	X38Zd4zAtbUQWMBrd4mhP0Xi2UGPMr/qPv939tIi2OL78GhkloS5AjNAt58tNP9CUJgRcBl25L
X-Received: by 2002:a05:620a:230b:20b0:949:caf1:48d2 with SMTP id af79cd13be357-951ddf94d30mr162816485a.45.1797680959572;
        Sat, 19 Dec 2026 03:49:19 -0800 (PST)
X-Received: by 2002:a05:620a:230b:20b0:949:caf1:48d2 with SMTP id af79cd13be357-951ddf94d30mr162814085a.45.1797680959128;
        Sat, 19 Dec 2026 03:49:19 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4ada20a5sm4242891fa.7.2026.12.19.03.49.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:49:17 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:48:53 +0200
Subject: [PATCH v2 06/18] iommu/qcom: keep the driver data until the
 context banks are removed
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
Message-Id: <20261219-msm8974-iommu-upstream-v2-6-12882002dc07@oss.qualcomm.com>
References: <20261219-msm8974-iommu-upstream-v2-0-12882002dc07@oss.qualcomm.com>
In-Reply-To: <20261219-msm8974-iommu-upstream-v2-0-12882002dc07@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1276;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=ClZkZVe2/h12nUxMrKykHnBSd+hrXEctTd/VBeku4jc=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7ZavmZbscHhiYtCrjgKZTf35NytzX3a8W4d4/bqJwJb/
 H4Gv1rayWjMwsDIxSArpsjiU9AyNWZTctiHHVPrYQaxMoFMYeDiFICJhM9k/8OttVWoQrh183F5
 bwnOyQ4KQec2zw69KaGmWtjUe8s9bJPNtrmyL78/MmXg+m2+Zt5GX7GXm9JE31vYxH3bqNweZsf
 Rx+dftfPWTPM/2xVXJ2aahqVrTTHzfrphapqb7rPFhz2YdP+pvC/pWBPVNEPfimXq/qNWJ6Kmf5
 UuZeZ7WhW2oyq34khthfKTOFsh5aNFU3W99MWnl0tzL+5sEWTeYRtYE9T4yCw58Pw5242brGp2x
 3+1cjY+GPMip7u6q+RI9SUxmazV/ZXmn8svLXZ/1/XZ2mBKpxmv665adsW7B9eIpfid38ygJbNr
 6d1zh78IKvVfsn6ZyWJ5dtOTij3nTNaLXHz1KWjGY9V0AA==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfX+pToqfXqjOH3
 Yz488N3+NVI6r9dq5YV9N3ztdjAqKxoDRjYQm51vz06IEBHxmL8SVzjvAXdMm2zA/N+Bioo6AKa
 r8UypMqiPfUDZ4XR2uoDNzQW8DIwRvE=
X-Proofpoint-GUID: VaArHUUS796ACNB55rOurTYscoOg9QJX
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfXzpvYtvZ5cjrh
 gqXbEHkVoqWCy4u9mo0PXEQDaOoL0RuEunMpokv+/PvLjlSCarDmcM29JUnw144m3kJJwUKCJS5
 kNxxyzbZNyz1Xjz1+ieW1vVUXBRuLutmm3JR4TY5up18kQMZ0H7pqhKjEUuU9qIucmmAF8kARgL
 yAZzc1czefrnjcc3OegXGgYcPekP6U17Wx9fC9kuzuhv5BqxHHVHqj20rzhTdcOGNR80nrGe4E/
 sbHnug4PGN/CsbuO0fvMFQ8A8viREB5pJi2+mBIPQD7mT3ImOdkt9xbpzn/P6JQiNOG+cWDeNx6
 M/TIm0cGnObtrUJBSC90dVNY6c1SdWkH911gGLzZ1EGgV/tsELiVN+JDdyEmliZjJgzH0FQQyes
 +trRflqV9C/tFXtPqyy75oZfCmLmfj54gZPZLLDR7v7mTLeVaQDhwy8IP3YKRhf6A/vjWcowhDG
 b82Gejw/tkH8cda/xeA==
X-Authority-Analysis: v=2.4 cv=ULJIjyfy c=1 sm=1 tr=0 ts=6b266f40 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=6ZCeNK5MqKdK-BKm:21 a=xqWC_Br6kY4A:10
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=ikV5Ti71GcHY-YUSzksA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: VaArHUUS796ACNB55rOurTYscoOg9QJX
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 bulkscore=0 suspectscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190046

Unbinding the IOMMU oopses in qcom_iommu_ctx_remove(): the context bank
devices are children populated with devm_of_platform_populate(), so they
are only removed by devres after qcom_iommu_device_remove() has already
cleared the parent's driver data, and ctx_remove dereferences the NULL
it gets from dev_get_drvdata(pdev->dev.parent).

Drop the explicit platform_set_drvdata(pdev, NULL). The driver core
clears the driver data itself, after releasing the devres resources.

Fixes: 0ae349a0f33f ("iommu/qcom: Add qcom_iommu")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 1 -
 1 file changed, 1 deletion(-)

diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index 8a2f803dc075..745750856ae8 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -928,7 +928,6 @@ static void qcom_iommu_device_remove(struct platform_device *pdev)
 	struct qcom_iommu_dev *qcom_iommu = platform_get_drvdata(pdev);
 
 	pm_runtime_force_suspend(&pdev->dev);
-	platform_set_drvdata(pdev, NULL);
 	iommu_device_sysfs_remove(&qcom_iommu->iommu);
 	iommu_device_unregister(&qcom_iommu->iommu);
 }

-- 
2.47.3

