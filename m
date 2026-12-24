Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798155107;
	b=HAgMYDj3bMVCKPzIbkk7opSxYOzHXcuCDmSx8/rYRkOlzDFpDR5A1wY8kMCqqGtSao+5
	 j51sPvJcOHPr1RnfW7v1w6I+R78qZASvrdZGYQE6KMaGkOW3JnFaSazMc1j43K2dxpa8Y
	 DcS6FSZhZ0rRbL2rC0a9hT2wG0DPSwgEud3UxzJkl+FLtNyQEPacV/YuhreJsURaT4P3b
	 ePRDXnOVcsyeBSGELfuhPEqAb82u8HcqhpMZDAJWQ/WigOHovyww00zPYMxZ/RuZgmRTo
	 0JzbYEmCioAHYjnEKpQ7gtH+0ej86IL3tC56jmvp5eSLwc5/SVOBvINuUpMVA5PAGGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798155107;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=wzg34gjfh4N2kBU7QWCLzlEy5pGkFwq5bb0FyMxlbyU=;
	b=IaYGlrvEb60FIi95bwBEoKMFA1ZlbRIxTcpbOz3f4Jqn390Jr4gt18FUoAxn/4gI/V7T
	 88zQwPkl57CReNOTnoCi8I0kz6l+p9yUxzcDZLNYtl7MAaoIpb9FGbGqvvXoB1zsgzRLB
	 kWxYzcCmOGRcp4kwsTLFm62qdnl9YFMn12t/4Ar0SkKHWj677819o4b3lg6PXywVLMQlm
	 Cr0jBbc7wsN7Sd2LxKx7d46/JZ51U74x0bQIkVeucpETGXcgcYFi4okOkL9FuDcSOXYEm
	 hrLhn46cyFyjEvQDqF/t8mDlxDK5pPbS00+LBxeBkKW4xBV9XEzX2KfdjHlmfuClz6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lgT6ulGI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EV0A2tZd;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00BAF606A324
	for <iommu@lists.linux.dev>; Thu, 24 Dec 2026 23:31:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00BAF606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lgT6ulGI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EV0A2tZd
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BOKkRtS2522959
	for <iommu@lists.linux.dev>; Thu, 24 Dec 2026 23:31:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	wzg34gjfh4N2kBU7QWCLzlEy5pGkFwq5bb0FyMxlbyU=; b=lgT6ulGI0N9m/VMz
	7S2R3Gp2IqwZtBCY/XDnZ+3Op2w1ZOm6SGYQawsryFN7X1RFpwSHGeqYwXVKWlAs
	cZMlw6Zc8uCEXeKqka6iScNyNkT4ubsBArnbORPctGFG4F7nIxL3ZVCGMBf6Oeen
	yC9dWB/fCdrXG4jE0z4tjC9i+yK17c2X8RIw5xwA5DJQ/MT8wwF9N9+QQQLPjYfN
	7xbdqQeRjFRRQlCuAaWboWZtAoK0MT4ok0kDakWjxoNQW7CnQDP7FuBWQQWUY0Ij
	UqlMtoluS4Tr8ZnDfpXTIcWkLGkIatLAXSQUhPCrxC249yWlvk4/eTvn7y9cxOaE
	wQkCmw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrmamv9js-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Thu, 24 Dec 2026 23:31:45 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-953c4593936so642921685a.0
        for <iommu@lists.linux.dev>; Thu, 24 Dec 2026 15:31:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798155105; x=1798759905; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wzg34gjfh4N2kBU7QWCLzlEy5pGkFwq5bb0FyMxlbyU=;
        b=EV0A2tZdPyi+a9vaBJ931l8tnHtzGPOLPawJnXXNknBkd9m+dWzjPWH+DJErsRuiTf
         Uh2MlS9TjEfGlulA+DPEwIYlxrQylyocA+jSvcS4blEHfQwDIlcpNWAIYSG5ZyGWRniE
         sev89+Vff+VSJg5CUhegGEmgqFz6oMb6ex8pFP5QP2bsP2+Br52E+iQf8/zYIh1QKRZd
         ovaYmQhIN4NNdz8McHVzcrST9XfqBJ4F4heVb1eXhsh75jZlmh8P8G/4w9htE3zFDtbH
         efscASJuRbys9MpiOqDKGTzyWCsF3miFB9yBBJ5lbpP8aJMS23TobBUwHgyO2ogqUXbH
         ydNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798155105; x=1798759905;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wzg34gjfh4N2kBU7QWCLzlEy5pGkFwq5bb0FyMxlbyU=;
        b=vkOdi2SKA3NX+LYUO/SjxxxcZ3mD+MNdVSBwPAPnviHGvibJLjjaVTOOacoszm86M5
         2rj3oaOrDfOUdlCqPUQcm5sIwRhfufAsX+uCNn+My4dUQYj2026Mmwgrff5SzS/GoUCc
         H/CCRJy7AO824NSClWQ7qW23CsJg1zxJFdERuxIk3yrMEtXlEGoqj2yDlSXZZPgKST2N
         XFMgnDeqART79GItjsQuiVtXqswH06wiJyyO5G/r8iG24ZWfaj0l4ISLkkqufFr//cBr
         GMjrz5VHPDkgBaBzAaArrU7OqtP6Gu4yTnXNIFCnH3OEZxZ2iLmUUS7iZvHCshkAhJVO
         vNbA==
X-Gm-Message-State: AB4q+uHXJTx5KvkcF1gtiF9OPy+/FMaMt8W1wRuVFhXE/jLOmARaEAAh
	d/s0LgL1b5R09HyGsXjW7ao3lFG9XHV1ijw2wdzzk/HOBMNVRepYLuKPD2aNr5ITIBsJiNeWcPG
	md5pZf9XDR3Bu6LRw8GUmADKQBP+AOp/COUmBe+htoMolpowETxnxgOr38w==
X-Gm-Gg: AZFdTZc061q5lKpb4w/KXavqS+/K2lq9NtPO3Def+Ij+CyI6fLpnn64PJgVcHqw8//9
	q7Pdo5QinWR+IIp1pntylDaOrNpskQIhh8SpYyLpW3lIhI9/wAVOpItVV8sKt91w8uHCwGcbwb6
	bT0z0NFiRwIY6kNS0Erm9kWbObk2lETtTHVAcdYo8jlV+erhexNE7W1IdyLRgfG2CGHNtiyE0+7
	EFntroetgtwBFn8osO2lo0rqeSM+Qf7oNJhEvJ19zZfMpnoW4wDDsTxReDyyh/qFNz2tEUg3S0M
	fpbFN+gII4XHaI0eN3C2M4E36pBiEKX+5QH51ZOrK3sacZfRdf0zdxNToAEGS+V7c/vMY4w4ztj
	wrEj3iBipPE/THu73dJc2mLazr1ttFAUKcZx/vmyFl2/ohJSbvTRMwrCzAE1SqJRImtWeW4Oh+/
	bohTHtqHynmJMfe7RpNlb6gged5iWasToSpFx/aVZRlOiwGJDYrLzisWq7MFQIzZKf5q38je/I
X-Received: by 2002:a05:620a:2981:b0:953:de73:4557 with SMTP id af79cd13be357-9562b2684c1mr1881224885a.18.1798155105244;
        Thu, 24 Dec 2026 15:31:45 -0800 (PST)
X-Received: by 2002:a05:620a:2981:b0:953:de73:4557 with SMTP id af79cd13be357-9562b2684c1mr1881220285a.18.1798155104671;
        Thu, 24 Dec 2026 15:31:44 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b8663sm3256097e87.17.2026.12.24.15.31.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 15:31:42 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 25 Dec 2026 01:31:09 +0200
Subject: [PATCH v3 6/6] iommu/msm: enable the clocks while probe programs
 the IOMMU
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
Message-Id: <20261225-fix-qcom-smmu-v3-6-66f5809aaf3d@oss.qualcomm.com>
References: <20261225-fix-qcom-smmu-v3-0-66f5809aaf3d@oss.qualcomm.com>
In-Reply-To: <20261225-fix-qcom-smmu-v3-0-66f5809aaf3d@oss.qualcomm.com>
To: Robin Murphy <robin.murphy@arm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
        Joerg Roedel <jroedel@suse.de>,
        Sricharan Ramabadhran <quic_srichara@quicinc.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Heiko Stuebner <heiko@sntech.de>
Cc: iommu@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-arm-kernel@lists.infradead.org,
        linux-rockchip@lists.infradead.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1619;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=bbzb92wze6mkfru6hJk4IZtpzWGmX/Qt7eAU1Okq6N0=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrLatFSddqBgd83dqfsT2iqdaPmCwkFmxdPfVQs
 OSb0+FQyieJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCay2rRQAKCRCLPIo+Aiko
 1ahGCACMlfiHWrjZ42LLMv/75IkSl+tXwY1XUIrJUIrPonzpq5qV1wo7B9f/UVU5tJxlXH+q95R
 kjL5L07jV6O7MiNAQRoHcEFb5rxjFmPyuR9MNJ7WmHccc6Y6HDWVpSQsbINF45uAmNAA5kGjRMX
 sgsdPgPgSkEgniCQRcdYXPmIfE9PsR7STSC0yurZckdyxKHsFNdGq+DVoyrBnURmevWZ0UABJdO
 o8Kgq7dxAiwwRhEaPpPyLPa72tKdKPvpq1MMOpc2sv5rrYOVMT5kRZu9bKqzHbYw7WiwR+yPkrz
 jNcuFQZnj+nGhInX8By7UmlF+3bKVSwKqRWvVwcNgKuwZjzZ
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA5MyBTYWx0ZWRfX30cmIYcw1UUI
 CZBNEwZXO68CP5JNHvoBg1jvSdLn8AKJm/ftXqHGC6eSOr+f10eNgGN3GG5aVhmSNl+SRjX4OX7
 SN5qIfGuheOvip4NAOT/6h/3vVrphAY=
X-Authority-Analysis: v=2.4 cv=ULBIjyfy c=1 sm=1 tr=0 ts=6b2dab61 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=cNpOhEZtgC5T2ox3zB0A:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: XNyMDwBM130Uxc08HA_02SpGvPKh-zTH
X-Proofpoint-ORIG-GUID: XNyMDwBM130Uxc08HA_02SpGvPKh-zTH
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA5MyBTYWx0ZWRfXwhpsu40l0jTF
 Tjg6ii/ofMBQresyuUkwweLCT6QBEKi07T7pMYgpYnc4jZq4CqEfOUNGvayTX5sKp4SF90wedXJ
 TLSnNOzVyxbtocrZuZFH6GXqqazVFT8XXuv5vHFevSe4de975Qxje//AVtx6XEdQn7XpH83Ixoy
 ZJedBm70/7lB2ciJl48RG+n/jcv1NSLxDnQ6LEuL+gYxtQxe5pQ9VJ1OlwJXkq0FnvVPJ2nfdlW
 nYXmAJJ74iL6sGaR0TGLImc5+dTQI6qO3LdFB+pP/qoV5pP5PnYcpmavBWEi5gJTf+LEdRAAyh4
 EUIuU23GbbkvmFtCUJMSreWt6jFQhdJWf5zIKHIaYyAZLGcRtVDeIICUrGw/yUWYhw5hVzG8Uwe
 FDmLG/tVJLM4xWSOo2vkU7zu/he2D3AocPS91LM7fap9Ja0w7F8k/4TxbTUwTS3qGG4V3Gl7gCm
 We65OtxNnh/NzLQj2XQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_06,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 clxscore=1015 adultscore=0 lowpriorityscore=0
 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240093

msm_iommu_probe() resets every context bank and runs a test translation
through context 0 to read back the PAR register, but by then it has only
prepared the IOMMU clocks, never enabled them. The register accesses
work only as long as the bootloader or another consumer happens to have
left the clocks running; with them gated the accesses fault or read back
garbage, and the bogus PAR value fails the probe.

The clocks used to be enabled around this sequence until the switch to
DT probing dropped the clk_prepare_enable() calls. Enable them for the
duration of the register setup, the same way the attach and map paths
do.

Fixes: 109bd48ea2e1 ("iommu/msm: Add DT adaptation")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/msm_iommu.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/iommu/msm_iommu.c b/drivers/iommu/msm_iommu.c
index dce9aa5475a6..1c7c0c3ac70e 100644
--- a/drivers/iommu/msm_iommu.c
+++ b/drivers/iommu/msm_iommu.c
@@ -824,6 +824,10 @@ static int msm_iommu_probe(struct platform_device *pdev)
 	}
 	iommu->ncb = val;
 
+	ret = __enable_clocks(iommu);
+	if (ret)
+		return dev_err_probe(iommu->dev, ret, "could not enable clocks\n");
+
 	msm_iommu_reset(iommu->base, iommu->ncb);
 	SET_M(iommu->base, 0, 1);
 	SET_PAR(iommu->base, 0, 0);
@@ -833,6 +837,8 @@ static int msm_iommu_probe(struct platform_device *pdev)
 	SET_V2PCFG(iommu->base, 0, 0);
 	SET_M(iommu->base, 0, 0);
 
+	__disable_clocks(iommu);
+
 	if (!par) {
 		pr_err("Invalid PAR value detected\n");
 		return -ENODEV;

-- 
2.47.3

