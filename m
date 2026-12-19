Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797680976;
	b=jQ+SBZ1WE0lDH0ABCPHCj2wpegJ3ZAr2dwYmK2o2Z22SHyDxlmWNueBcuPPWbXj1TeX3
	 UBUQqoKfln2Koa/WU8zDqdT2QRFYoLGlZAZW7cQgd/KYQu10kspXID52TAXp3DjyC05Gl
	 WBd+QfsbKkU+f1OqwA3Ts0CVndDPffPWxHYZcc08JzoqIFSBBjmZiDirhr/8yFL+IobHF
	 2Fk0hVpqaB1UqivD+MKkxo3hOlooXiKMRA+BCrHMa15LsE4O5Be+7hAIpRbPXL0DxTXM9
	 8qCpbuOHUfs10VtZr7L1mkm9LRgD//JXkRW1XVI84GdNX5EFsRwqeGcHy4Ev98e0UGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797680976;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=qY5hIlrHIL/qR1t0KK47FZ2khETrAv5wfGrkS1X9zEg=;
	b=vYQHsCHeQDAcBX+j9BbXwHweGlvGTwCMsKPwpa/pboJB4AC4QU9iKdH8gLbB4MHI8beL
	 rKm1gHcWTOr+K+ImCezqWCb6PxMsXqdisNBkZUzFTAICPg6gGWffZknq9FU6LYsrb1owY
	 m96n7U7xk80qBzOU9UyBxOfKK89R8nP3MLt2KbbtKOLJEEYc9bpPZTmVc4Sl3BxncFm+w
	 OU/xjRP7aY22ajI9BMa32LKYE9NGlMud8D53rOiBCdbtY1sc985/UPd/Ou+qEvH7z0l5u
	 wBv0Y5V67U1a1zQNoO8QGKRpvZTfHgHRjbgQ9Q4Siam0ybwmD8ILe2jtE8DEOh/N+tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Wnuz8nht;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LmQJZPUE;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02F8F606A33C
	for <iommu@lists.linux.dev>; Sat, 19 Dec 2026 11:49:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02F8F606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Wnuz8nht;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LmQJZPUE
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6uSVl430326
	for <iommu@lists.linux.dev>; Sat, 19 Dec 2026 11:49:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qY5hIlrHIL/qR1t0KK47FZ2khETrAv5wfGrkS1X9zEg=; b=Wnuz8nhtYoLApEeB
	tQN7sDFRNX9fSTg2j2kV1Ti+MsXhri5CS0SyxTCF1hY7av6xbngwBLpenNPAt3os
	ZyeDzJjLh/H/zNefTRZXcfUpQb5pmpVh8N7fe6LahKQld2trYFFk6CAHGJ/6fFMw
	PsxC4a4qSZ/dEP/Vw1am8bTyg9v8Yhhx0xnKdqS2pxNGF8ZY7wiPVFrJdiVDrFkw
	xxz5b20GVePKmMUi+XKaI0aR0gVAeazOG7/TZmR9XuU7A3FF1YmS2yZ7JTrfOFZ2
	NF3x7PUzcRkYcSK5Ory8ic6eFa2js4kJE60f34GV8ioT6Xoxa8qswrabLLY0q0fn
	JUGo2Q==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jngvrs0xj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Sat, 19 Dec 2026 11:49:35 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f37c94ceeso287586285a.1
        for <iommu@lists.linux.dev>; Sat, 19 Dec 2026 03:49:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797680974; x=1798285774; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qY5hIlrHIL/qR1t0KK47FZ2khETrAv5wfGrkS1X9zEg=;
        b=LmQJZPUEapeVZ/TjaKr/UTdHZDPsbF+kU7nTVx6ayg2H73yWXOLxOrEXBNOEdj+PT/
         TC89uFwYKFJOEUaEVO76Pq4f5Yus4DhO2MGXclB+buHA0pnPP4XkLn/knBJffj9K43YH
         R2RximEfH2XlGoO+2kUe5wLuuNhBDyfui9vOoDiivytSpoPToNbWi3XK1UUxkQr184yt
         ZhQkF/M6/OF+pT+zz4fnTuqz1YXCdcIELcDXtVwaoeKRf69sfdJLENVULh8AGkHctw4s
         suI/caJYWH8ffMpxgr972Rf6qPXVGvO2Jq/k17siw9OR7hU2ONylHVgy/78HSI5Wvsqn
         H3Hg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797680974; x=1798285774;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qY5hIlrHIL/qR1t0KK47FZ2khETrAv5wfGrkS1X9zEg=;
        b=HTG1aCTZzvQawCxUyeUfMIri4Dd4adpWgfbq11DVUgCHqpvOBCXOjdwUbfOhLl17Cq
         VCoQ+plzenJiT4ycnSro4EVRkpja92EQFbHItLjumVrrmTxi/9KViRQ1c6Z7jlABSsjs
         JII8V1eNLYYKyDXXu5c1UXiWfV+DmlC4VOK//TlRKV5XAsi1i0fPxw+IavKbz7mXNdeq
         nsKmUyV7vuwYzBErRwYssfraFWIZH/iNItRx2547i8ljPJUWfxFxEoMBIvm9KGnxKOLc
         QCpaxtD2AiWijSSBDYqANDandde8PVZUIBRGKdgK1qpfJnXNBubeh0g17eqdDAG+HsfU
         3bqw==
X-Gm-Message-State: AB4q+uHhL6uOUhn5+ULbgJKQ43I5BNvw1krScxVpn48iQ0eVM72cPfT8
	AuzTKUejSfFdkqhZTXD+XXN+dvqZ6eu5sTVaclPOkJXfdk92uaoFPMm3gzsMrrsMZttDfn+Ux1m
	evVm4L1JM3uqfmjpia1RC8VFY+6/2X15RAej40XEN0IK2PknaDkzafBd0Sw==
X-Gm-Gg: AZFdTZczp8NZP7cBI/p36YcaiexamUqyQlfLbxbsr5U7OdaTU7AQL0Fu1mBTnqSEO4P
	hq7REZtHJYqEJ+k3qI0s9QNimezJv46ZAJbuFS6i+4x8WigDen7dKeUyI5eSuOdEF/Xx1eAVO+t
	OtY9ChAYCb5mKkLqJzGIxUwS+N3wz9ZOBsw9hxcHd8SDvurljAIv5Zl8uBZXMNPxlGHb2i6EC9E
	xRWJeGygNr08vttd13O6amhI4o7RYAqBX495bUq8q4BWHHklVdDqa4E8CmalR4rYnutY/GQ40gm
	gcff4r0295wEy31uvs+dp5JXZqXu+cbAl8zn/3M63DtqneB+p27WsdH1n0s0iTjnvnTVtUa1JPi
	9mHJf6xgY9jI0jd4FHGWKf2wQTZoe+EOl3Q5Jph4L0dfaR9OM4KsPcN+9jKvhpdvwKCPXR/MX6O
	cVlL5Gxiw/7XgOtA98kXrs7FD8WevDeARIx0wqsCd+iF9qjeL95bmOP5hU8LK/MzuqD3bIrZGC
X-Received: by 2002:a05:620a:f0f:b0:949:7da0:af86 with SMTP id af79cd13be357-9515be6f1b1mr508298485a.10.1797680974141;
        Sat, 19 Dec 2026 03:49:34 -0800 (PST)
X-Received: by 2002:a05:620a:f0f:b0:949:7da0:af86 with SMTP id af79cd13be357-9515be6f1b1mr508294485a.10.1797680973621;
        Sat, 19 Dec 2026 03:49:33 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4ada20a5sm4242891fa.7.2026.12.19.03.49.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:49:32 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:48:59 +0200
Subject: [PATCH v2 12/18] iommu/qcom: halt the micro-MMU while programming
 context banks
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
Message-Id: <20261219-msm8974-iommu-upstream-v2-12-12882002dc07@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=4754;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=OBVqUBwoSGWvif9G/N98BY9PDfJgxbg1psqOdocJQH4=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJm8tDWyP0diKV9TljwVaRpxs7qy7eTqvBf1E9
 pouTbd/y+2JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayZvLQAKCRCLPIo+Aiko
 1Vx2B/wL7f+vluFY72zWG5u5xP6K+fwgatMNglH7VUGrRIFz1NXQ+4i7u5cfAkoYlejuwsPlfI5
 awwrJJMOnGJep5zwC4kWmHtDR7oz2plCa/xfURRqQzmNa++ul2aTlbUdHiJkqOzzRcvsofMjAqn
 efUSYzGeh/8C5kcUVOka7jH7Z9hUrpWhvBH7jTdj4gnL9GbK2ZPpVqtcGeb957odSu8PS0EJoDB
 aUyMtDtZMc+mEW/9fW9PG6lVD3oRKEKvC9aIMi8fiUYNQZAn5oCmnw87UCx+kyZtuM7KqgKEAEU
 H+WVSIMyodp3poBp1bfst75ROvGbHfA/p7h3aSmuRiOwF/QO
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfX+lVgh48tCjgM
 cjYAFf+11TamSAtZhEBsMP/khZR2R13dzgAJPeLyGJCGorJFvlCG6PLpe5qhtRsfQ9MEmYjoD0Y
 76EMMeS8O9iVV6X2QqwoyMBnWnJ0+zTKllIU99fLX95VRAPzhF0/tPLAoWUMkoPFddjerUJ8hu1
 Au+/GwFIaOvs4TAC67grOja/bTEpUpke2W1opUvzU1J+FK59HOWigq2FIjQm/fNnGrHqSWGoa0W
 Ydhga/9FJw0AqmpAfgXCqfTN7n5hZQVx8F4ulCKLtL8YLHcIM8Lu/xXBJ8DHwyroPS7NA4gTDuY
 mz8qcDFHqsIO8YfFFsOriQ02zyJK1HnEPrXstxtKAsDYHaXGWpFNC5k7d/ZX76M7DDB596ivXJu
 ftLbhLJ2Ob14OGYzFKabRLryeHeWwmGsndRhDzHiSX3fFC9wVbKqBjiWnu+6hI1njBLDFJRqEyv
 c2FuWpchb4uT4IeRfTw==
X-Proofpoint-GUID: MP9U_-Y0nIVGxE5UGAtLmyQBwY0-lVLD
X-Proofpoint-ORIG-GUID: MP9U_-Y0nIVGxE5UGAtLmyQBwY0-lVLD
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NiBTYWx0ZWRfXwjGwjLQIRj3C
 c06I6pCC7E/B6209gkPoYiBtAVC4A/XQH8Pd5vrtT11A9j2RH5XxkGHAW2HLV1i1LS9D5E80PSh
 0kjZ+qQPTtfFycKu/3iS2yw5jhcBCWU=
X-Authority-Analysis: v=2.4 cv=FM2OVOos c=1 sm=1 tr=0 ts=6b266f4f cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=pGLkceISAAAA:8
 a=EUspDBNiAAAA:8 a=3K1L26fHcIV91VHLagoA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 priorityscore=1501 lowpriorityscore=0 spamscore=0
 impostorscore=0 phishscore=0 malwarescore=0 clxscore=1015 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190046

The context bank registers are reprogrammed underneath a live translation
front-end. This happens at attach time, and again on every runtime resume
for instances that have to replay their context bank state after power
collapse. Rewriting SCTLR, TTBR0, TCR and the MAIRs while the micro-MMU
keeps accepting client transactions races the in-flight traffic against
the new configuration.

The hardware provides a handshake for exactly this: setting HALT_REQ in
MICRO_MMU_CTRL, at the start of the implementation-defined register
space, stops new transactions from being accepted and reports IDLE once
the outstanding ones have retired. Downstream drives it through a
qcom,iommu-enable-halt property.

Add the handshake, under a per-instance flag as the handshake is not
wanted on every instance, and bound the wait rather than spinning
forever, so that an unresponsive front-end degrades to a diagnostic
instead of a hang. MICRO_MMU_CTRL is shared by all context banks of the
instance, so serialise the context bank programming around it.

Tested-by: Michał Szczepaniak <m.szczepaniak.000@gmail.com> # Motorola Moto X 2014 (MSM8974PRO-AC)
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/qcom_iommu.c | 54 +++++++++++++++++++++++++++++++++
 1 file changed, 54 insertions(+)

diff --git a/drivers/iommu/arm/arm-smmu/qcom_iommu.c b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
index 2e4c48028c74..2b0c53d73d8b 100644
--- a/drivers/iommu/arm/arm-smmu/qcom_iommu.c
+++ b/drivers/iommu/arm/arm-smmu/qcom_iommu.c
@@ -35,6 +35,14 @@
 
 #define SMMU_INTR_SEL_NS     0x2000
 
+/* The implementation-defined space sits two 4K pages above GR0 */
+#define QCOM_IOMMU_IMPL_DEF		0x2000
+
+/* Micro-MMU control, at the start of the implementation-defined space */
+#define QCOM_IOMMU_MICRO_MMU_CTRL	(QCOM_IOMMU_IMPL_DEF + 0x000)
+#define MICRO_MMU_CTRL_HALT_REQ		BIT(2)
+#define MICRO_MMU_CTRL_IDLE		BIT(3)
+
 enum qcom_iommu_clk {
 	CLK_IFACE,
 	CLK_BUS,
@@ -51,6 +59,8 @@ struct qcom_iommu_cfg {
 	bool				 no_afe;
 	/* context banks lose their state over GDSC power collapse */
 	bool				 ctx_restore;
+	/* the micro-MMU must be halted while its registers are programmed */
+	bool				 halt;
 };
 
 struct qcom_iommu_dev {
@@ -62,6 +72,8 @@ struct qcom_iommu_dev {
 	void __iomem		*local_base;
 	void __iomem		*global_base;
 	u32			 sec_id;
+	/* serialises the micro-MMU halt around context bank programming */
+	struct mutex		 halt_lock;
 	u8			 max_asid;
 	struct qcom_iommu_ctx	*ctxs[];   /* indexed by asid */
 };
@@ -248,9 +260,44 @@ static irqreturn_t qcom_iommu_fault(int irq, void *dev)
 	return ret;
 }
 
+/*
+ * Halting the micro-MMU quiesces the translation front-end: it stops new
+ * client transactions being accepted and waits for the outstanding ones to
+ * retire, so that the context bank registers can be reprogrammed without
+ * in-flight traffic racing the change.
+ */
+static void qcom_iommu_halt(struct qcom_iommu_dev *qcom_iommu)
+{
+	void __iomem *reg = qcom_iommu->global_base + QCOM_IOMMU_MICRO_MMU_CTRL;
+	u32 val;
+
+	if (!qcom_iommu->cfg || !qcom_iommu->cfg->halt)
+		return;
+
+	lockdep_assert_held(&qcom_iommu->halt_lock);
+
+	writel_relaxed(readl_relaxed(reg) | MICRO_MMU_CTRL_HALT_REQ, reg);
+
+	if (readl_poll_timeout(reg, val, val & MICRO_MMU_CTRL_IDLE, 10, 100000))
+		dev_err(qcom_iommu->dev, "timeout waiting for micro-MMU halt\n");
+}
+
+static void qcom_iommu_unhalt(struct qcom_iommu_dev *qcom_iommu)
+{
+	void __iomem *reg = qcom_iommu->global_base + QCOM_IOMMU_MICRO_MMU_CTRL;
+
+	if (!qcom_iommu->cfg || !qcom_iommu->cfg->halt)
+		return;
+
+	writel_relaxed(readl_relaxed(reg) & ~MICRO_MMU_CTRL_HALT_REQ, reg);
+}
+
 static void qcom_iommu_program_ctx(struct qcom_iommu_dev *qcom_iommu,
 				   struct qcom_iommu_ctx *ctx)
 {
+	mutex_lock(&qcom_iommu->halt_lock);
+	qcom_iommu_halt(qcom_iommu);
+
 	/* Disable context bank before programming */
 	iommu_writel(ctx, ARM_SMMU_CB_SCTLR, 0);
 
@@ -275,6 +322,9 @@ static void qcom_iommu_program_ctx(struct qcom_iommu_dev *qcom_iommu,
 
 	/* SCTLR */
 	iommu_writel(ctx, ARM_SMMU_CB_SCTLR, ctx->sctlr);
+
+	qcom_iommu_unhalt(qcom_iommu);
+	mutex_unlock(&qcom_iommu->halt_lock);
 }
 
 static int qcom_iommu_init_domain(struct iommu_domain *domain,
@@ -890,6 +940,10 @@ static int qcom_iommu_device_probe(struct platform_device *pdev)
 	qcom_iommu->dev = dev;
 	qcom_iommu->cfg = of_device_get_match_data(dev);
 
+	ret = devm_mutex_init(dev, &qcom_iommu->halt_lock);
+	if (ret)
+		return ret;
+
 	res = platform_get_resource(pdev, IORESOURCE_MEM, 0);
 	if (res) {
 		if (qcom_iommu->cfg) {

-- 
2.47.3

