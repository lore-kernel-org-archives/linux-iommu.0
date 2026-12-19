Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797680973;
	b=xUyXl6RKz4seYsDRYg4cVPkRd1m+vnQ0NhVRursWMtkWrKXYd/TXAVtNKfIcVcUuROCl
	 bAL9W7qamV9liq3YCGICiZ+PmBHDa9W3bcTiX7NmAYzj85BEBdFckrNfIKKIeILxAv+54
	 tb3pf8aR4tAv2aYiyWM99nQ+LNI/brWGnrAPyTupLDZhk5BrvLom/3eCilL0z12lXKpbD
	 TMOJJMVbpFkc051FTrqy1ZvAXeN/kZj8177MfbCycZD4Q8Ty0Mi+f0R08dTW1BR7tGgAu
	 MK4E+bzBg37QmKIWA7/BtRDkBAlpH009oGLGDiEz/EALhIe7Qrk9Z776BQaINwMXduQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797680973;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=YuYRmN3A9mOcg3TFAFu19ZgStpLP0ANKhFL6iPZ+3Cw=;
	b=0JPtNHZLwCRCEyh2ExiQTXi1pa6zE2B9TyNVH87NJSg/IJIHy4FWNoQN4DB5TeSZH1HP
	 1IafHBlQ6yK4JpnN9Mu6Ag1zXfj2U0aKdi/eErlJjiTFeHc8/1nTqkA3Klr+JTUQH0LQ9
	 b7E01H58sP+q+3jdEJ+LY7oLpAjR95iIXAMYycp/Lr6X93sN2fXUTVY+MUSBgH25uq9fy
	 Ijb0AD2NtVZ0ppOLBgixYsCXhoBaPDyur+MC56VaPqzFdk+dYL1Djn0ixMW7O/E4Dccpu
	 5xRmDwC0yyT/uMI3pzeNUvrnyYBiPXcjuofIOe52LLIiAWNgR2B1ZuJWCFqZPMI9VXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RcMozB0M;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MaFpj+ML;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E551D606A339
	for <iommu@lists.linux.dev>; Sat, 19 Dec 2026 11:49:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E551D606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RcMozB0M;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MaFpj+ML
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6uPaO4065195
	for <iommu@lists.linux.dev>; Sat, 19 Dec 2026 11:49:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	YuYRmN3A9mOcg3TFAFu19ZgStpLP0ANKhFL6iPZ+3Cw=; b=RcMozB0MaN3THL1K
	pC3UZniVj21v+ZPrQG/dQrmPbxh3RcySQD+3sSZ/3X71WOuQKoNIIDBT5VATXiqp
	5qVajh0LA//57hKJM2wWbRX5BMHe3iCL6YlQe43h5Eu39ZIgg2BGPhcKShqNIIC4
	fA/eroAr0eStjEAVA4AD16yG1WxjAJOavP/nK3M0fM/CG6pG1lGPjn4vioX07AFA
	ZZsQtucskbc7RlwlsqGJp8hzOhRIPzaA6SuOXvM5UT4Zo4x8kQNkJJwLH9yuq7I/
	9hxdmxPQbkkDbCa0cHzNRoyrlO+rjH9yiUMHQCqo6I6Hz+6YfoJUxKMfXw7v2Lls
	HvumHA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnj540t2e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Sat, 19 Dec 2026 11:49:32 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-946038e22f5so686999885a.0
        for <iommu@lists.linux.dev>; Sat, 19 Dec 2026 03:49:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797680971; x=1798285771; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YuYRmN3A9mOcg3TFAFu19ZgStpLP0ANKhFL6iPZ+3Cw=;
        b=MaFpj+MLkI6V01Iq+K72jm95vvwmUNHwsXmsMPGJVKlhf1Se90viNO5DKdigM8/JsP
         VxlZZ91pbsYKS8XfhV5oraQ26tDfdWvEG9wDzfIYRvF+7Tyy3asEyD8xGntyu3QHV2lh
         npQBM+npZf77YpweRadKkTKpFd3gJssbznFVNZdEYHOASULkwvNPc5SMTj+cWbYf3s9W
         CaqNUBHPMNo6XESs+Qc9JoLBYJ1451iGLqm98im2Nuq+B88UKFr8mZKb+bbisZ7orvFM
         OvkjaMDagNueKxyNdspto+gNBlKzH8u3oeoRs04aPyzasoCiMEeZn1slJo3UVdQ13BTe
         8jQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797680971; x=1798285771;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YuYRmN3A9mOcg3TFAFu19ZgStpLP0ANKhFL6iPZ+3Cw=;
        b=uPwEDsqc3E8l1QWWkORZwhaPZjSQ8/a5ws5HbiUbfAsQ00+D8pNtQlxtVIHW7o5VYl
         oFHhHpE6IuThWHgkAcPzfRICFW+RiNzQ1LN6ziUndfTrxrkVpILe2ipooCmVmfDytdMJ
         Npy8N3mWBY90qZPgsiQ4EZj6GWYIaey7L/puQ1Z0KcrEAdTaLmMqtMpQ1BRTemycXDHr
         z9d4zx1Xn7k0YNHc+rC/TWtbpfEEgM33r2kbVdIHlJk8jl0I1Yrf1J3HhdpX1Dk83R1I
         CT6NMQ8SRq5xW5WJ0eRaaOewpkADkEiyP9TGKj+ZaorG7jJCjyicmb3aTVpKY6sB8tBt
         ho7w==
X-Gm-Message-State: AB4q+uElxYNEDnAKmiu4cbmlCOwshA03nVv2WU2bgspJnvO8djjc7n+E
	jh9IgDjcMpl7SEOuAYeZyveBxAaLkjEfdKRgAEgZm3p6k8CWc+r8dq9Lf07vlMVd+G/N353s7Rj
	TlX855zNyppLL50I2BGe4Bgr65FcCoPkSCC6roY1KKRlBLbhUZ79rtwQXYw==
X-Gm-Gg: AZFdTZcGMQUyCq5pU2CXxZ+7ioij6oYXKzFvRWfkJVkzMjDRhfQb7DehL5bLvuUUFs4
	qj3Zxw9g32QpDwsTdnR7iQRp/bkfZfycIN4ivKmBJW7rzA6IAGjNZHDYEYsJowCWmgOqW2lSDpO
	5vfK1Yi3BgYHjW0pY97wXzJxyIOscsrCWjrowzdSbvgS42MokyebLGCJzmFBWJ71ZEU3fyeWygq
	e/Xqe1M/EWtcI/hkFRqDobBq0wiSFR9hyEBEiETHPuot2JbbeWvOFZbFfx0yE1NloDKfHtiV+17
	Ol7WjpL6ZauQFdDqaGrHa16S+6potgLgygKUxi7xqp9j6M1C+Qa+2XwoY4qWat4+7PwocyaRyJt
	/txlS/FeI3OGqGMyDTSkHciPnFSksjbVKw/upRKKlz8Ou9sCrAuWTQ8UKE4jdT/UEjy3EviH/ha
	4KKW/9cqfVThXOlWuCqlBFEi+YD+YyqfKhu1nlg1JvQouvDmNgFfbOqaZCOdyJFqVqGoInBtdm
X-Received: by 2002:a05:620a:28cf:b0:94c:a6a7:6724 with SMTP id af79cd13be357-9520b8094a5mr174535985a.47.1797680971379;
        Sat, 19 Dec 2026 03:49:31 -0800 (PST)
X-Received: by 2002:a05:620a:28cf:b0:94c:a6a7:6724 with SMTP id af79cd13be357-9520b8094a5mr174532285a.47.1797680970899;
        Sat, 19 Dec 2026 03:49:30 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4ada20a5sm4242891fa.7.2026.12.19.03.49.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:49:29 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:48:58 +0200
Subject: [PATCH v2 11/18] iommu/qcom: restore context bank state after
 power collapse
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261219-msm8974-iommu-upstream-v2-11-12882002dc07@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2612;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=uDGmPPB+EKpLrDlFPuS7XHmtsDfIw8zp+LtnTngRMkg=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJm8sdwmQnBnd8VXkXSxVbwBf3fr6HAYWYMM/r
 l+JgZksJqCJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayZvLAAKCRCLPIo+Aiko
 1XgpB/0Qv8+g79J/rUNhbhYT9lQFYFa6d07Hato4QWjq76ftLTZAy3xD1XHYun2MOihtvZPgfE/
 IWLZ7adWZP5HbOnpNZjQBe093r17dRpv4pdk3YOKH8sI++WhK34Cb+XX1mkNmu1THoSt+gOYMT4
 SQHgvV4neP2ZfcsWYy4Si3ah4wrFb9lA32A3bq6F5ls2vNrOjw4EYbhT4drFFM/jAYXbZErRRE8
 hv/6copOo4zvAqJ6NhY/KHE4VcdiE+4S9iOxDQmMfZp/Ls8GhIryl9Gi768j2dggS7kEt5U65XC
 js30e+nLX6JaLCqYCyW/KaXsgFDfdyiTGmK4DfnMhrYRVqWI
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfXzUptH20YImxM
 JHCmj33eUUuYnk2CHRAegsGl4jnR84YqsUy/t8dh6lWG0BO6l6FwAfveRv9YQqK3JZ98h+s1zsP
 XDxkKCOVapB4wUIznovQxPGl8fJ3klm92kzXt7QlzeaC2VzmosluXvKSwnRdQ2mxzZoUYFOS7vb
 IEUCpG0cMkeB9i545A09FY8XtfFgWrSQxX09KLxRU8QZVDoRI2zZ0isNPHyeXNMSiQAS/6MoAuk
 g3Bu/OI4f17Mme+VqrNxCXSBQsr9gs+SoFa3bxirsUToUkaulKbbIDB+bX2aKoIqwlbyCoKW0A8
 356dSnnBrOhgMlEvsz2wOIDzQkaL/8ifLNOdieYNGCCHTHMdtADLXMcDaT8ZEI6zUpqqNUh6MOE
 R6bS0Rm5cJC2FaxTZlWovQCEt42Neb59FZGBtA3XNqosiOMvEJ+qovORNkWnKugbeVDjUWuO2op
 +rt/ntd+SaBz62eCnLg==
X-Proofpoint-ORIG-GUID: tGcy0RXmQ29NRf8or1jRwcQGblp3ANSd
X-Proofpoint-GUID: tGcy0RXmQ29NRf8or1jRwcQGblp3ANSd
X-Authority-Analysis: v=2.4 cv=SNXXx+vH c=1 sm=1 tr=0 ts=6b266f4c cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=pGLkceISAAAA:8
 a=EUspDBNiAAAA:8 a=DguvtcLGRnFhd48z200A:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfXzNsaeQwH/8k7
 LGoavm3DF2sIsdc4hcXqvQm7UGoEpwEzLrKlIumvggEK53P3okMQLRJmDLhv9V2lzjq/J+YSVv5
 Adh86tZTRNds6MqFy32YPXHO1GIcFlM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 adultscore=0 clxscore=1015 spamscore=0 priorityscore=1501
 phishscore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190046

The MSM8974 QSMMU instances sit in MMSS GDSCs: whenever the power
domain collapses, the SMMU loses the global and context bank state the
driver programmed, and the next master transaction faults or bypasses
translation.

Cache the computed context bank register values at attach time and
replay the context bank programming on runtime resume, for instances
that opt in through the new ctx_restore configuration flag.

Tested-by: Michał Szczepaniak <m.szczepaniak.000@gmail.com> # Motorola Moto X 2014 (MSM8974PRO-AC)
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 21 ++++++++++++++++++---
 1 file changed, 18 insertions(+), 3 deletions(-)

diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index 61e2695c96a1..2e4c48028c74 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -49,6 +49,8 @@ struct qcom_iommu_cfg {
 	enum io_pgtable_fmt		 fmt;
 	/* the walker faults on the AF bit despite it being set */
 	bool				 no_afe;
+	/* context banks lose their state over GDSC power collapse */
+	bool				 ctx_restore;
 };
 
 struct qcom_iommu_dev {
@@ -76,7 +78,7 @@ struct qcom_iommu_ctx {
 	bool			 secured_ctx;
 	u8			 asid;      /* asid and ctx bank # are 1:1 */
 	struct iommu_domain	*domain;
-	/* programmed context bank state */
+	/* CB state replayed after power collapse on OS-managed instances */
 	u64			 ttbr0;
 	u32			 tcr[2];
 	u32			 mair[2];
@@ -994,6 +996,7 @@ static void qcom_iommu_device_remove(struct platform_device *pdev)
 static int __maybe_unused qcom_iommu_resume(struct device *dev)
 {
 	struct qcom_iommu_dev *qcom_iommu = dev_get_drvdata(dev);
+	unsigned int i;
 	int ret;
 
 	ret = clk_bulk_prepare_enable(CLK_NUM, qcom_iommu->clks);
@@ -1002,11 +1005,23 @@ static int __maybe_unused qcom_iommu_resume(struct device *dev)
 
 	if (dev->pm_domain) {
 		ret = qcom_scm_restore_sec_cfg(qcom_iommu->sec_id, 0);
-		if (ret)
+		if (ret) {
 			clk_bulk_disable_unprepare(CLK_NUM, qcom_iommu->clks);
+			return ret;
+		}
 	}
 
-	return ret;
+	if (qcom_iommu->cfg && qcom_iommu->cfg->ctx_restore) {
+		/* Restore context banks lost over power collapse */
+		for (i = 0; i <= qcom_iommu->max_asid; i++) {
+			struct qcom_iommu_ctx *ctx = qcom_iommu->ctxs[i];
+
+			if (ctx && ctx->domain && !ctx->secured_ctx)
+				qcom_iommu_program_ctx(qcom_iommu, ctx);
+		}
+	}
+
+	return 0;
 }
 
 static int __maybe_unused qcom_iommu_suspend(struct device *dev)

-- 
2.47.3

