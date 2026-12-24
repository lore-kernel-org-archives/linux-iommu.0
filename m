Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798155103;
	b=z31Ppjpv5Yq3oYzOH6hxO7XmSC849tqlzcpYJXkWchsklrcOwrhwAuiVhDK2Pvn/EMyb
	 txRY/AM1n7pZURuUgWwGGOTYpwj0Lzo7nGzlwSaAuZuZZMyqHht5yDRH5kKbGzYDJrVOO
	 e/0agIzbJ3T+SHPaXn0rLPiz/EXPeE/ImpNGW+NKhf4sZ893J1TTN0MB8lXkTLoZB9zkf
	 fqB/zsk2OngpuUuUlYTrNezYpjsriXhkiSeBMV+EwmWGoJEiIDRxp+47sTcdj7HWNW9oB
	 vcDNhvwQL4zs6JxgK456C5tzse/jnr0Eyj3li0JK+iDHu0AZ7Sded+scbYD8Jf0mq6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798155103;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=DL7JdjCTe1oEEhHOD/krEEmIb8r27KkUG5rr5P9DHyY=;
	b=zxdOwQMUF9cPWNbRnUiUtPa40pgmSKj70RbYbqQH4rjSBACTyakkHzccTp+1pKI4O/6r
	 xryrXdB6nuD6v6b1IQT7usiTuaocZZTy2wIYyS3AAyKCFls9FUdsSIUMbaSZnRwx5oLML
	 TKxiduboDvldtxV7h6kPhw4cbbTGU+wYMdDxyU9K+7v4XFMHz/JHX/tbQKwS3a2EDmtJp
	 E7NDfbqlXkaSCloh5Jwv6E/NkKqiwavUhNNvwDFC87MWhtPejyyI85IycrqrzOdNrM0pU
	 kZtgKMZ/4a7sz9foxOQmhaEwKCwRtbWEk5nng9WxZ7HUAgSzj3zDne0bmz745IF8EYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="IkCwig/N";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PUDs155q;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4A09606A334
	for <iommu@lists.linux.dev>; Thu, 24 Dec 2026 23:31:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4A09606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IkCwig/N;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PUDs155q
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BOKlmo22277887
	for <iommu@lists.linux.dev>; Thu, 24 Dec 2026 23:31:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	DL7JdjCTe1oEEhHOD/krEEmIb8r27KkUG5rr5P9DHyY=; b=IkCwig/N/IkkYWvF
	DLAXl/nHTc1KAtjYKOdDoH+z3aXNxokqS6nV9bAXpEk4xCca44YnQK2jwFi3wVY7
	PfMXBTmogoE/9dF5m63Rje4y50QvbnLPfLLUhJgNJeA9IFj5C/V8GHmNpn1J8R9f
	61QjtPxO+u3ZJXFtZ3KQFC6k3hf6DWgW9hwpfNWJMoV8T0oY5xoyaZgYQgbLd6en
	m8KxVYy60yHYPC7myUe85oSGLpHmKFXmFoCWRz+V7P5n1XV6TLH4dYHDHJT06WAn
	MUgPn4i+k4FmSSJdBBsFoXWP26++T7c5kuBU6TqL0rqikxLW5JcaNorxPlho1HVp
	0koJog==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js26w9py6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Thu, 24 Dec 2026 23:31:41 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-95370f75e01so446746885a.3
        for <iommu@lists.linux.dev>; Thu, 24 Dec 2026 15:31:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798155101; x=1798759901; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DL7JdjCTe1oEEhHOD/krEEmIb8r27KkUG5rr5P9DHyY=;
        b=PUDs155qXwCNzbDZrwi575D4+Pk4rsy345DVvymKS/0xLDLHe0pjkj8TRdfBItQ0PG
         YMBZA45Wq+nEPqaRqCip8PJCeA3NGdQbSkXYUML5eQabtZwWhs2bGTL/QvV+vGVE00E5
         xHyyiUD4NuHQLsnMS1KHU+nbq5GDR8EJe5PBHCxgkClNvC3NeSiyq1+8jTVcPFap/qm1
         6WhI7/2t+SOrAWJTd3oCqbclkMGkgYGdZJ4cUUn4C791YcWnoAkc3qCUcgBRIyFlYlRG
         H2scdcWBJkRpmI4ePa0lv0FVAC/b5W0J4UMhFjq5vaneE1vnxIgxY0H4VrRYCBLixDl5
         xw8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798155101; x=1798759901;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DL7JdjCTe1oEEhHOD/krEEmIb8r27KkUG5rr5P9DHyY=;
        b=bC/QrHiAAfWHaE8UZm3LoWaAwed43Ir0q3TO5GXblp+htT4EZXaEH2XX6QizpOfuqD
         cG8m2ATEKCLRee9AcZqGyXn7AbLNpS+3VrJZaMH/tuoGfUhBWUOgY7URd/1ZugbD15Em
         sgbc4y/6STncnbVMA7GKENk+ue6FoG1ltJ6yxEoAEaRqDV5+8S7KxXXEYoElc0KJGfpV
         8nlIB6ieEu9PjQkEM84Pqmbo1gUiWVSWlsa3MAsDGezRIMrlXWNndZyW6oIEgMDdxS4y
         PZK+u4lEUjYQH0zcOajUvvLLcoFsS+0Wk63pxB+AMp39D7DATs8RMl69uLgCjTTA+TjY
         ipPA==
X-Gm-Message-State: AB4q+uGqA+vsiRG/iLHGAK9SuMCc9VT4IDpmN/INzzkzV+X8GYROt7RT
	hP6CIF1sizirc/KXeDYubOpX6U5IPxkXX8MP12bjYYbCiseP1+l2mT7Q7dvyIp3gcWCmkhomyeZ
	Jvo5knn5SiCfE3gvcE8RF1QrxSvbVYhWpzblIwTEJQnkCUVBXNnhkgz/RjQ==
X-Gm-Gg: AZFdTZehZh7bplpAikEJ3j74o7bczs3+wl+gDIMEL/lFKWN4UP/jBNUgELKKyftY4SM
	qoU5xJRnhYlBjlypMAiIzuKDXbQJAWNrfTY9XdvyJPDgj480cpsfJ+9lomZiUm5Ow0FHub6+OVq
	l46zZyrfLlQuAbs9AIeejeMO30sR9gysZPe+kFflvC3VZd52ckD2LCQa/7jwAHy5xxwcFiF34tD
	in0J2P6Noe5VbmIwpP2+MRtJxc7iyXSUMBHQKP+S9woBOQTRQVYYkY1ltZ179C4xtLoldWMQiqP
	IC/9XhD+6wTWs4etRDvmJbt2QRW36KraYwnDkLbSu2mSwIT9l6rCJ5kC1NX1l639UnNW8nOt8Tb
	2XWJEj9vdo9NqZaczPqsdngxjXE0qd5B61OInuMP9AdcgLmdl3/aWTpd7BjKds2ZZd1Q6nssQT3
	MS+D04iyMdHLdYi8frI0OjlMh/Rf2qL/bhP/LyyJuIFJqsnZYq13vNo0lbBVzZKaenvPFu8v8E
X-Received: by 2002:a05:620a:4610:b0:953:ed3c:5479 with SMTP id af79cd13be357-95629a30f61mr2018652685a.5.1798155100797;
        Thu, 24 Dec 2026 15:31:40 -0800 (PST)
X-Received: by 2002:a05:620a:4610:b0:953:ed3c:5479 with SMTP id af79cd13be357-95629a30f61mr2018649185a.5.1798155100345;
        Thu, 24 Dec 2026 15:31:40 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b8663sm3256097e87.17.2026.12.24.15.31.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 15:31:38 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 25 Dec 2026 01:31:07 +0200
Subject: [PATCH v3 4/6] iommu/msm: tie the page table lifetime to the
 domain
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
Message-Id: <20261225-fix-qcom-smmu-v3-4-66f5809aaf3d@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2973;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=ihF2plhr26lkSAQ+EhNSu6kELoeSrk8sidzjN3eFg20=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrLatEsT4hXiwatEgCpq5GIrItVEtErBoEbjThf
 S5zc3qTt2OJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCay2rRAAKCRCLPIo+Aiko
 1UcjB/4gV28TicSIu09sqm7dHJVEy3bN7+wkic7M7DhTMxLrfSQd81zCIkCNmNC1iPT698MzGHg
 jrG4zuvCLHcqDEKFeTmM0SZ64Pfyk24ZQ8iTaWlAKWi1GQJSG0Nu4LF8Zs5HdcOyGMAwNToqfXx
 Jy4LOXnbwahMHgG1XdNk2le73lXZ1ZNC/cdI+mELbM30gt3gclb+TnYkgSsr+itU/2/3X8ySBZF
 8DtXI5mU21BoTCY7zEL3DSUrPZ8M78KBwH5j+5mL0dJ7ktS04QbeW8dnMx6lirLENnTZWPwhaO8
 bpIkJMDE5L11y+7CI6IdVGrcviKgowjc5NK2W0+cBEeewajN
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: UEyq6EDaPW5UtkcC5OG_NC20xFRCc9tw
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA5MyBTYWx0ZWRfX2Krer2mBc8QP
 JqCIB4cod8KYE2rzLfBHWn7WDWedqe3bXTiv44QrCEsLNKBldNo2miKevQ0DJwXST9zKBVjqfmD
 j7fGnvX3hzrFg6a5YWw8qPe+yUUa84I=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA5MyBTYWx0ZWRfX7q8aqsmLSzNr
 hI5RiBNK9lFFGMvvKTo4nl7fxAQT7iafMv416p5ak8Vi2OEr/kYUhgpxivZ3YW7yAssQcOvchTF
 5QehlPq4Jidbur5R3FY9UBZqUbjc82991tyHN55/gpYS8Q1QrIfZmchpTlo+YHb1mkGjUxLhFSC
 8wean4J9KMuSw81lmaUgQRWX+Rp2FOtSaAa7sFBsXBdTmXo2L8prmF9SAeyjfr39cWR6SY+BSOo
 MkL16RUhbUdx2fGWzeiB66HZ75kcbIt8XdsuiJMEu/R7DYjBNMXnCdsxtmLaA/uUfja2w0fNLDA
 Ufdk0XUajGBvTrsSw4b6cjJ4gXaCMqsmDKYOFSSlG31nLP0vVLtwApLygo5KDCD0Ewk0G4Xs+4D
 5ucCzKC4Sjt/H9iNJHpTtILh+JZIheFd7Ysv4XTEjyMMnvzNU3uAZqd4845xNseSrTKX4b+16n+
 Vtaustax7meYXJ16Qdw==
X-Authority-Analysis: v=2.4 cv=He6B3SE8 c=1 sm=1 tr=0 ts=6b2dab5d cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=AT4KFUPcHIxQAe9--scA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: UEyq6EDaPW5UtkcC5OG_NC20xFRCc9tw
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_06,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 priorityscore=1501 suspectscore=0 clxscore=1015
 impostorscore=0 lowpriorityscore=0 bulkscore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240093

The page tables are owned by the domain, but they are allocated and
released as if they belonged to an attachment: msm_iommu_attach_dev()
calls msm_iommu_domain_config() on every attach, the identity attach
frees the tables when a device detaches, and msm_iommu_domain_free()
frees the struct msm_priv without touching them.

Every path that does not run exactly one attach followed by exactly one
detach therefore misbehaves. A second device attached to the same domain
re-runs alloc_io_pgtable_ops() and overwrites priv->iop, leaking the
tables the first device is still translating through, and re-initialises
priv->pgtlock while map/unmap may be holding it. A domain that is freed
without having been detached, which is what happens when a device is
moved straight to another domain, leaks its tables outright. An attach
that fails after msm_iommu_domain_config() has succeeded returns without
unwinding it, and the tables stay allocated with the domain never
recording them as programmed anywhere.

Allocate the tables on the first attach only, and free them when the
domain itself is freed rather than when a device detaches. Detaching one
device now leaves the domain usable by the devices still attached to it,
and the failed-attach and never-detached cases are covered by the free
in msm_iommu_domain_free().

Fixes: c9220fbd7741 ("iommu/msm: use generic ARMV7S short descriptor pagetable ops")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/msm_iommu.c | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/drivers/iommu/msm_iommu.c b/drivers/iommu/msm_iommu.c
index ece7b2d4913e..31eae65abdbf 100644
--- a/drivers/iommu/msm_iommu.c
+++ b/drivers/iommu/msm_iommu.c
@@ -327,11 +327,12 @@ static struct iommu_domain *msm_iommu_domain_alloc_paging(struct device *dev)
 
 static void msm_iommu_domain_free(struct iommu_domain *domain)
 {
-	struct msm_priv *priv;
+	struct msm_priv *priv = to_msm_priv(domain);
 	unsigned long flags;
 
+	free_io_pgtable_ops(priv->iop);
+
 	spin_lock_irqsave(&msm_iommu_lock, flags);
-	priv = to_msm_priv(domain);
 	kfree(priv);
 	spin_unlock_irqrestore(&msm_iommu_lock, flags);
 }
@@ -413,9 +414,11 @@ static int msm_iommu_attach_dev(struct iommu_domain *domain, struct device *dev,
 	if (!iommu)
 		return -ENODEV;
 
-	ret = msm_iommu_domain_config(priv, iommu);
-	if (ret)
-		return ret;
+	if (!priv->iop) {
+		ret = msm_iommu_domain_config(priv, iommu);
+		if (ret)
+			return ret;
+	}
 
 	spin_lock_irqsave(&msm_iommu_lock, flags);
 	list_for_each_entry(iommu, &qcom_iommu_devices, dev_node) {
@@ -466,7 +469,6 @@ static int msm_iommu_identity_attach(struct iommu_domain *identity_domain,
 		return 0;
 
 	priv = to_msm_priv(old);
-	free_io_pgtable_ops(priv->iop);
 
 	spin_lock_irqsave(&msm_iommu_lock, flags);
 	list_for_each_entry(iommu, &priv->list_attached, dom_node) {

-- 
2.47.3

