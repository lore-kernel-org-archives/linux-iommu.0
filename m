Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797680955;
	b=D5K6PkQkatuZvGSwX4UkwSBkxKzaKyoJcaoMLQ72mwaw4ZW0pxdN1KT+2nh/1oL4vuPj
	 Hh68jrahkVHL8mkRdGe8mb9oCSfZ4aeSCMkMnc4w0ZD2p7NtFuo8eiBQ5eEy66yijfGv4
	 A8ai1J8I0JRiz0T/nEm1fIKT5AqrmDyxDsq4TbNPd26Jy5df158nZ9JHpuZx80yGP3hhz
	 rb764AEtK6/+DJbb/L/g20wEQpeoOp+0DfMQc46hwvQDc+2XQITiz7KpA/dd/lvW2WIvz
	 FwSiXERzNzHcFcqkwYNdklgLk4t0cj2HgE+l7cfW+n3c5qvBBe9oEWwzHOT9PwuwH9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797680955;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Pc0kGlYZn0/lQojLwunClhrOsGvncM4Pd+e0JP4Mv2M=;
	b=g/HQTyVweaSWbbnQV0pZJgSgd/8GVPxAxdPPqgjiBFjtrUnLDn/+uEJQM92xJt6P6Vbr
	 6+JVH7/uGTfbZgIypRmw6Av2fXBwK8osCYLfv4yJ8oNac8+K1HtTwqJAi4d3KUAwQMANH
	 q7EWwcrLNhQwSHaJXyvlQopUJWs0kiLgLt1VdpMNIfaSmRCqc2ZPgQg4AEeUz4t7OCtxh
	 zlfkQd2DGyu9E1O6ez0r+bj7kNrlDi0dddSv5iCAGvaEPmlMGfT3HaMKOUMSacKr44J+y
	 TCiftqjDpAvDpWf+yK93PLWkujbU+HcVdpHrasWaH2dHmbYVDndbFYu9nndOko6sExg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ukbv0AOb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FoMAwYeU;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49E3D606A332
	for <iommu@lists.linux.dev>; Sat, 19 Dec 2026 11:49:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49E3D606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ukbv0AOb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FoMAwYeU
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6uB5I3005434
	for <iommu@lists.linux.dev>; Sat, 19 Dec 2026 11:49:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Pc0kGlYZn0/lQojLwunClhrOsGvncM4Pd+e0JP4Mv2M=; b=Ukbv0AOb1evVbPAo
	Xw9HFpkgXknnwb7c/C25OYso834QZ5BOfpeTVVwnxkmbqePgOl5PmT0eFSPHOjgc
	4i/a11IvFukgYZelKEsMhA5U4oeaz9XuChhZYc0fLEiKp3ybTJPZgZJejjLzHp48
	LoLMsY1p5aYKFf2HYfAjo6u1UMNH4CeucCW2zcyXP8wPrtJ/irzgHNr7/yvIalKd
	5Z9SJarPkMt7KDemv5oxmAnAQ3uTy3AG84y2FDxKnEngKlib8pAFgL9APBjfgRRU
	nTkg9Tji/4/AFEn8pCP7lWVD8/26ZQz0HvnV8nHQt8t6WAqzKIfcylnHVu6cKZPP
	GpUgcg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnk79rm3a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Sat, 19 Dec 2026 11:49:14 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94b0b5cdadfso419595685a.1
        for <iommu@lists.linux.dev>; Sat, 19 Dec 2026 03:49:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797680954; x=1798285754; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pc0kGlYZn0/lQojLwunClhrOsGvncM4Pd+e0JP4Mv2M=;
        b=FoMAwYeUW8OPN0sGuXD+MrKuDGczubypF1236S2e6gx2qZK+2xGt9uk+4x8R+fX9zg
         ySXBmqBYRbVh1sRmu0AG9qsZwPOXbUfjN8U5SMGnPJram388MyJK3dX8tYUcZEY6BU3l
         GJ+bfpdFgLPHbcmv0PYIWivt5YbvlCVWxV79CJjigSe3xSluDqEIyoDiTU4Dn/1NjFbg
         Tsdz/Tj8uMkstqBhQATm7z+wT31Pftk9UwYAJ6KXaAkl9/zcQT5l/prvfKD5m9QQIKLL
         0W2dCK+djHVeON+xskY4HkEe15ok2zjEIGRMkBHWaYFVNDz+Hxp6bZBrV0FTWfSn4yf4
         OPBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797680954; x=1798285754;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Pc0kGlYZn0/lQojLwunClhrOsGvncM4Pd+e0JP4Mv2M=;
        b=WoLGU5B37CtJb7hj7/1WIiaf2B8QnNAVezGvvLW13iC6030qOhngEVF6XruMGAda1E
         5tuE8GKat/KMC4NsoN2tkBh3e7F+dETnb9ZZEtQa/nlUYApl1asxFqWmGpq1zlLs6hcW
         3y9b2GvrTW1E9uLwIdHBp9+h+57nlRjA0DskAI0ThGFU3deMGVRil9hDEu9rJh1h4q1l
         Ww7I2IVkuYUGSEJnY8j4hZcuB0MAaOiJ9rWLUc8FIDVYdNt37vlDWdklSLaUcbCyClt+
         QhjOrpLIaGWc7rtJT2j2QPNgnpNOUf4a1UVCL24KJtYHYt7So7lApkiuwycgJwDSUPaC
         JKYA==
X-Gm-Message-State: AB4q+uHrvb5V30S+hzafraet2qi3LU77qPi84a15QESitA8QO5/cHexz
	vt89cVffJp1MXcUTfJznbZ2gFKmuQNJoaTvheLJh1ENnLJuyYDVXYepGhxyHm1oeyEpM488E8PK
	TlT2NlD44ZzDMFj94F0LoVfoRUx0ADmD1EzZJwR3v8nnU7ENEu89+c94C/A==
X-Gm-Gg: AZFdTZcMAanwvqXuAK/4RZfO/BF/TAk4WovL8dQsaCfb6AhfZC8lMGMTtSYIGM3hb7p
	xdxdS77VuMZ3Q0LdJB22wraID4n5IHelsBQXqlOWgg8fvqJZG17E40UZjjv0vvWRA4Xk4yNRzTo
	YvAEATfDTuYdYX1Yy1bEHRsjcYHQ4790D63b2RB9IY4uR6RQQle6augREq2r1RuWFENb4Ws3R8P
	qChU0nCGaoe5xmvzW6ayQfC9LpfXM/Kpw5YgH7HpE2yVTFpi2vfH32zw4Mim6mU1Nju+DaSy45n
	axCi1WOYPKNleRQhTMMRTOiyiYn5aiHcUyxafSsZV5Zf2a9efncUfHi+2jGWOloFyTCI5lKZ6hd
	9sdY5dMJYNOYgumPE3tpNG1ugpjsGNPstgTuFQaUvizqOq5paJjEUQUWPjhW9cHWJoDIKlfowxo
	8+gtXWNkrwBhVqLd4ZAGxKq4ssZdcxgh5dUXv9SRa1W2ikJGOT/VFzSLiQvRlm7OIEnr4jFTcc
X-Received: by 2002:a05:620a:688c:b0:94a:cd97:52d5 with SMTP id af79cd13be357-9515c439b6emr452767185a.21.1797680953750;
        Sat, 19 Dec 2026 03:49:13 -0800 (PST)
X-Received: by 2002:a05:620a:688c:b0:94a:cd97:52d5 with SMTP id af79cd13be357-9515c439b6emr452764185a.21.1797680953268;
        Sat, 19 Dec 2026 03:49:13 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4ada20a5sm4242891fa.7.2026.12.19.03.49.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:49:12 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:48:50 +0200
Subject: [PATCH v2 03/18] iommu/qcom: disable the programmed context banks
 if domain init fails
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
Message-Id: <20261219-msm8974-iommu-upstream-v2-3-12882002dc07@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1761;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=x2+ca7aiWuYf7YCm/fbRb+Nl0eS3axxs6sXvmgy2qJc=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJm8o3d+EgMSlJsXHFH2CY4woqeiBpczSz+0Lx
 7AJY5ELaRqJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayZvKAAKCRCLPIo+Aiko
 1bJRB/9/XGdvEINyZOx3MXZ9QhJalpFgS4rXO59SrBpPSuB5i50r3Po4FY+aWTVcpn/kXLmiJc2
 OwU8HmCSm1vOcInEhtVvUzpCur+6DNddi6KciQUMXxLs71qjR0KspvtIJsJDzJ679Sp03lcOj/x
 DacfOgxyBto3PgG+ivpfQe/WHAUTHeoDB+KT+IisArlzoc7dYh9HaF1VLAcAMSh/EpCsPxkbu3p
 BV7P7BQHgmQp/Fo7AmEr7BD53d/yIChAyzVHZEqSalIROZ9IzAwN+29nAt+jEfgqZbZ3itA2f4p
 g7oPwrpgMMqr6vmZlEzd9FDH17jm2X4ll10gNVMS7yrMfacK
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfXxA6smVndnzZZ
 GC85JcouZhquKJt3q4eKiJgZeE0NArCVtCZv7WwQd4JvbRHVwGpChmbfe7TYa2BW3pOw+t6Ju25
 0qQfC9Hhu9Iqmgb9ZiuicONAceL2qyY=
X-Proofpoint-GUID: 7iJKTfq1NBJxfgFjjVgfDO_sIx2KMXKi
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfX2Bo/41Qd4Uq/
 b8BVvsBUwXzsqm6+EchI1qskZfTZZHIh+XW7f/TSDX4Sjvflrnd9eCEaVraoD5ffdo3ykLEuB60
 a/RMnUVHYHLorT0DjBO/6EB+UYHNKtaH4Ut9xOi01BkdZm1Cj6zlO86MYC+RJEqC9voBxfMAfAq
 voKXotwlYyjASfDbyFFWGUgbJk2aDnFCQHWj7Ztz+kFxrONVjUgbCYOzkSAakj9noHxE/5LZBVj
 SgX9+WzQZiERBQkIEeUC6FQG+oGq4cobY0sfe5V/sp0+4Ps9GUMZmxQ5wMYVlkLyVTSozBEfHRR
 q9XFu5LHoor4eCMVca0OqJVz21dUm4iHmEla9cen0gDNHiyGyRL+3gsr3r/NHekyKn+yGUIlOvy
 hHcrZHbLKccQWBctKVII5x0vINJxrSOX+HD7DvHoLq0ZaDsPmT6V96WWq1soxO10zlF7WZNiVYk
 VeG2VSp2p+nyABclT/g==
X-Authority-Analysis: v=2.4 cv=ULJIjyfy c=1 sm=1 tr=0 ts=6b266f3a cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=X2gUxwXE-2zO49gu0tgA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: 7iJKTfq1NBJxfgFjjVgfDO_sIx2KMXKi
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 bulkscore=0 suspectscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190046

If qcom_scm_restore_sec_cfg() fails for one of the context banks of a
device, qcom_iommu_init_domain() frees the page tables, but the context
banks programmed by the earlier loop iterations are left enabled,
translating through the freed tables, with ctx->domain pointing at a
domain which the core is about to free. A fault on such a context bank
then passes the stale domain to report_iommu_fault().

Disable the already programmed context banks and clear their domain
pointer on the error path.

Fixes: 0ae349a0f33f ("iommu/qcom: Add qcom_iommu")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index 7ecbf659c626..8e602732d9f1 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -258,7 +258,7 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
 			ret = qcom_scm_restore_sec_cfg(qcom_iommu->sec_id, ctx->asid);
 			if (ret) {
 				dev_err(qcom_iommu->dev, "secure init failed: %d\n", ret);
-				goto out_clear_iommu;
+				goto out_disable_ctx;
 			}
 			ctx->secure_init = true;
 		}
@@ -314,6 +314,14 @@ static int qcom_iommu_init_domain(struct iommu_domain *domain,
 	mutex_unlock(&qcom_domain->init_mutex);
 
 	return 0;
+out_disable_ctx:
+	while (i--) {
+		struct qcom_iommu_ctx *ctx = to_ctx(qcom_domain, fwspec->ids[i]);
+
+		if (!ctx->secured_ctx)
+			iommu_writel(ctx, ARM_SMMU_CB_SCTLR, 0);
+		ctx->domain = NULL;
+	}
 out_clear_iommu:
 	free_io_pgtable_ops(pgtbl_ops);
 	qcom_domain->iommu = NULL;

-- 
2.47.3

