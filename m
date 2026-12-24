Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798155093;
	b=FLd2YrRUrPnSo/6Q23ozUOT/zCQUCFx4PeLQQIrC2DIQkCq4BiZe7A5kjmgOufGwd19v
	 n63ywThJlDj+yzbXN7DSYZFST1tREgOgzdeEa0op+JRHjqOYTDxsNj3w0M77UWl98J9Hd
	 3hchhisBzZ71ZLloQQFb8qmBRSwiWgvtOb4ct3sYDVpIXw5rERYNGDHu0id8y+LbF0xZA
	 fJuRjflQL39UJatfFetN4K0MrClMxH3QTPGKkhguD4BuZyp3kjJB13AGCwKyWRF8BaRiQ
	 JVaJh3C7D7VKLgxeJVNM/tMfMs9SzvDMCPd8a+76BLEpgDVzAQFKMNen6mTaW9ppPeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798155093;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=sqsDOclykJ7cAxNeSBXnLY9K30ZCZt7Gk8LdPCZt3iA=;
	b=qrhqZZx9qSMxpkdeaORIB0qxb8FHRedt5T4c8iwf2eR+wgtLPU2FGAg6T4nYRdRaWHWX
	 xC56GzgDFuB/nnTJiR5aHGdgx+z8mn1OGmYIVvvCbKG2s0LH7txEcZDjJuyA6qTCwCHoA
	 dRsfxKRR/giuiTXKIq2qlUo9prgZvUIwwfMbK58/I/t+PyafqcGMi2vKnPJhRLCNBdIwQ
	 9CzA2anJE6f47rpoyTo9//0Fm0hsVRUPP57W+z6pWzFTBmbIy98Ibex+Gci/iNejuzb5w
	 xozRdJUFRTGxR3xlUyFo7UR4NuVLhuzR1A/Jrp+8r+keaNX/I29dPJgfHMogKwdwNjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B+XLQEYX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bAPYhu20;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD11A606A31A
	for <iommu@lists.linux.dev>; Thu, 24 Dec 2026 23:31:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD11A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B+XLQEYX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bAPYhu20
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BOKkaZh2795554
	for <iommu@lists.linux.dev>; Thu, 24 Dec 2026 23:31:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	sqsDOclykJ7cAxNeSBXnLY9K30ZCZt7Gk8LdPCZt3iA=; b=B+XLQEYXb6loRZAq
	dsfM74lgpKgFK+Y1btmDXXnOdibRsMkGhWgfYb5Uyi5Q01oRx3KMCGs/cdy9/oz0
	atdXwwf12xGvlkcK+MVymf0R0jWqySBA6vF8pn7wl0FgdEQR6DY6LyiIohKp114V
	VEdB+W9GuSyU/kE+qx5qMF+W4Fn/JQbXeL5wmA1ubpbYWzgvy7ZkPbvJXA6zqKqQ
	VVwdKvnG4DWbtSrLSmgQf1WADrAysD1Db0XsysETVSPrvR2NNM5dsiT+5jbD0/a1
	pSFvxnHdf/KKA96YKsMDaWR2iPZh7dV/asV+fIeka4/YA12DdMh0XFMPIdXKGu0M
	DFM7uw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js2789she-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Thu, 24 Dec 2026 23:31:31 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-95275a70b81so623570285a.0
        for <iommu@lists.linux.dev>; Thu, 24 Dec 2026 15:31:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798155091; x=1798759891; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sqsDOclykJ7cAxNeSBXnLY9K30ZCZt7Gk8LdPCZt3iA=;
        b=bAPYhu20ckERrXX+fx/NdVlNb4GYoi7IMRwSENakQiAAVbsvrdqb19ux1n15K/mgKh
         Jaa8fAiqSTRgsbRLYmSOlOQbVahIZ2zOP4C2NvVVDVIs/Js4kqWZo6jVZlIMT3j9F+mz
         JXvHsZ+1YoM3yucvPDUwafDdNDMxBrkIcF/c1oCvcbIhWelVDEDammuXXnJk+yN0y1PO
         NlBswkGFLK4Ha2M2NdBe1OeMandLMBrMc5Vnc5wzX6tS8xQwiBb34TJ8zxETt8oGgu1N
         tHU6/zwyzf8+uHSxmA8XyoFADpyCOO+j+o8MDjv6RotHHFXpaXPCXnS/fsabflHrEHqC
         9mcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798155091; x=1798759891;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sqsDOclykJ7cAxNeSBXnLY9K30ZCZt7Gk8LdPCZt3iA=;
        b=drU0GTBy/jQkwgYsWo4zM9BdUCbNyZtUigwb29uiYSdf6rvQespppprmnNWywUy28/
         t6ODfCWlw6u+4gR/Gc7O4OJYQTioTgq7LSorxKJ5kutaquc0txMEYEDvj+w6PJPsQA3n
         IPrzOtJ2qvRVpgXc5gzGYyARHFG3/0gIZ2JXWDNS9uDTqzBLrdMPolg9WvgI6splLxQX
         5wT8mErINVSN+2/F5BnXiwCGer+UAtYcsxmSqgkdtLlaz8xPTDo2I4JBrIp5vAWbqtB4
         rpP7yrRfVvyvYSZHMn0IbppbWsNWE9mK9564pCwytqezsjdLJCocCRgB/Sgq3TipLHDZ
         Aw2Q==
X-Gm-Message-State: AB4q+uGbkZ3Ge6a1TbC3l/yKrqpeC3UW76/Sqgale2cad+1mArBEScBN
	aiBinIZ5dIQDbRP8iAa2f4VvLPZX1DTj0dA92JKqwaf6U4OwSR3zqjYy9Puim8F60rTGZ1xY81S
	9/Ld7PmIE4+iSWc8kqtuCWMfwThFKAA4zEwnnT/J6xhdq5GGDko1mvi/oLw==
X-Gm-Gg: AZFdTZfB6D9c8kDk+IAkyLUpTicNjFNEo33uiCw9MyhSpqOjcE4wQ2kPYIFc86QDGWy
	QrbBkjcmyfH5oPvgLpCvtNmsbr6SwgNWHgbynZq622HHdXzPLh3DanL3ZffZjrpRCQx+7IH0Olz
	UVzVEBXky28tC4ctxAip6AUekSFYzI/5J82KM/BwRNM3afFdLJ0qipwpvTRug2WTRgEaJwZC5/H
	vAGOMAmDH40cU6iWnk11KxU1WlRRYyLzH8XSvUVXG25eAn+WWBK9KBukdI1LA5jBMqkXRXXl7g/
	ZPZsPTXvrYsrkCl6TB/GY0VWpaAAVsKc4r4qlGw0gsO4UTIm/h5QwAyUOm6x/XJXLK8iy73eQTo
	AMV3Sg75rUqJQi6XZkt32CjW8hDmwWeFRIK7eZFRa4erYdo8sde6IV1V3iTl/jXGlgCrp1cwnZa
	yB+sPaf1/FzluXdeZsGG/eLuWTGTla7SyuYQS59QjgJUvx/E2wTVFSrP09DgDEairzVilnkrXr
X-Received: by 2002:a05:620a:f11:b0:94a:68ac:6232 with SMTP id af79cd13be357-9559e423cd1mr1998113085a.1.1798155090937;
        Thu, 24 Dec 2026 15:31:30 -0800 (PST)
X-Received: by 2002:a05:620a:f11:b0:94a:68ac:6232 with SMTP id af79cd13be357-9559e423cd1mr1998108685a.1.1798155090504;
        Thu, 24 Dec 2026 15:31:30 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57e9b8663sm3256097e87.17.2026.12.24.15.31.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 15:31:21 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 25 Dec 2026 01:31:04 +0200
Subject: [PATCH v3 1/6] iommu/msm: look up the context master that belongs
 to the device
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
Message-Id: <20261225-fix-qcom-smmu-v3-1-66f5809aaf3d@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=5556;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=CZMwT/fJ1uw7abJRTt4SkBtwcKEnmz32ctKm2eHyeJ4=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7buaodPawXMPW0q8oKn/NDMZ1YvWjOneuKtxTduvIxbO
 ufVvOeOnYzGLAyMXAyyYoosPgUtU2M2JYd92DG1HmYQKxPIFAYuTgGYCPcv9n8mv13Kf9f8d9H8
 nnhV5GHOod7o7isPPazr/ELer+/I8+7ruhjf4rO5tL73t1cIS8yKP5c2XO6bEeI29cfzkOizgaZ
 hRZmbLE6yGS1PrFhTGeqwUazvkbPAg6qQbVFls2deVjhQcuHI9cw77w4X/brMdc/LOJExzrm6fe
 4m3Z4MptVrz20zOdL2I/DTZhdNwwU5my5fT98XfXPyg+0vVit/3B+b77lJ8+UrB+3r2nrL0thlj
 fikLL+xMT/K45DV/h2w07uo6mxBuaF18Von1VVyUTlWegy/XJdJV5qlckTkLvb9Zx7zulgquGrd
 2ptBNa8mueiF8vpkrQ5gCZnoVv1nXTqvW9CGDhnfbQG7AQ==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA5MyBTYWx0ZWRfXyMFmUkymSVV0
 cDi9DIncevYlDGaKGbkfKtXdIiZrKLnGdq2lTJ+OQdmfNysTtcBinzwMcsoJafB3iVWjaBBuXPb
 2mN8BhRDBjFljfHvutDSHCcW+f3+Pmg/8gt0qa5h6To/Bof8VdtJP5Fmr1wZTJ93TBmunTMF1Tw
 +7BhKO5oEpspttw3TwtAEsj9vrYYKSY6MDs9BhN4wVzlPe+rJRQL5K0UIDRbxyOSfgWOAuTbry7
 0jOldFY5IIZxNUXg/t8elTrdW7xz2kZT9oe4VKQJpWR6qRB5/U8rAA9YG2MncujbMWSs0YAPfr1
 0royS8dhar0VRpwJc9EFIqrd3eIfOAC9CgH96/FPlTrocOa8Im9oDqan+QVzRC0utJcYPYMK+Lw
 5B7Sb7q752YJBA9x0dUqg7DcrjGXEuxlEiW+H0Dsqz3Ulnt0oQv1gQFxA8/EbUstlVgo/dv/Ouh
 QLfiX1HwV7ZrKqPr7Lw==
X-Authority-Analysis: v=2.4 cv=FP6OVOos c=1 sm=1 tr=0 ts=6b2dab53 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=uOawWkO2UrFjr12J_lAA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA5MyBTYWx0ZWRfX2G7UABRV83oX
 l3/Q9jXxhWQnQVM2LIV6wJ7Dij0W/J8XX3nzML6annvMkzWKG7eEJLRIUx9fR3ZKPgj6JA4eYR+
 4GiaYgOtmGgHIYRLnKeUaGBSq/VipCY=
X-Proofpoint-ORIG-GUID: eLUvKxyJllKQJd66JKu6jOtD7ds74GMt
X-Proofpoint-GUID: eLUvKxyJllKQJd66JKu6jOtD7ds74GMt
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_06,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 bulkscore=0 adultscore=0
 suspectscore=0 impostorscore=0 phishscore=0 malwarescore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240093

find_iommu_for_dev() and msm_iommu_attach_dev() locate the master
describing a device on an IOMMU by taking the first entry of that
IOMMU's ctx_list and comparing its of_node:

	list_for_each_entry(iommu, &qcom_iommu_devices, dev_node) {
		master = list_first_entry(&iommu->ctx_list,
					  struct msm_iommu_ctx_dev,
					  list);
		if (master->of_node == dev->of_node) {

Both loops visit every registered IOMMU, and an IOMMU whose ->of_xlate()
has not run yet carries an empty ctx_list. list_first_entry() on it
returns a pointer computed from the list head, so master->of_node is an
out-of-bounds read of whatever follows struct msm_iommu_dev. apq8064
describes ten IOMMU instances and only a few of them ever get a client,
so the very first probe_device() walks past the end of the others.

The first entry is also the only one ever considered, so an IOMMU that
serves more than one device can only match the master that happens to
sit at the head of its list. The attach path then compounds this: once
the head matches, it iterates the whole ctx_list and programs every
master on that IOMMU with the domain of the device being attached, and
the identity path resets every master's context bank when a single
device detaches.

Add find_master_for_dev(), which walks an IOMMU's ctx_list for the
master whose of_node matches, and use it in all three places. An IOMMU
with no master for the device is skipped instead of being probed through
a bogus pointer, and attach and detach touch only the context bank that
belongs to the device.

Fixes: 109bd48ea2e1 ("iommu/msm: Add DT adaptation")
Fixes: 42df43b36163 ("iommu/msm: Make use of iommu_device_register interface")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/msm_iommu.c | 91 +++++++++++++++++++++++++----------------------
 1 file changed, 48 insertions(+), 43 deletions(-)

diff --git a/drivers/iommu/msm_iommu.c b/drivers/iommu/msm_iommu.c
index 4e73e5d6c40d..3c5e3e4f738d 100644
--- a/drivers/iommu/msm_iommu.c
+++ b/drivers/iommu/msm_iommu.c
@@ -359,22 +359,28 @@ static int msm_iommu_domain_config(struct msm_priv *priv)
 }
 
 /* Must be called under msm_iommu_lock */
-static struct msm_iommu_dev *find_iommu_for_dev(struct device *dev)
+static struct msm_iommu_ctx_dev *find_master_for_dev(struct msm_iommu_dev *iommu,
+						     struct device *dev)
 {
-	struct msm_iommu_dev *iommu, *ret = NULL;
 	struct msm_iommu_ctx_dev *master;
 
-	list_for_each_entry(iommu, &qcom_iommu_devices, dev_node) {
-		master = list_first_entry(&iommu->ctx_list,
-					  struct msm_iommu_ctx_dev,
-					  list);
-		if (master->of_node == dev->of_node) {
-			ret = iommu;
-			break;
-		}
-	}
+	list_for_each_entry(master, &iommu->ctx_list, list)
+		if (master->of_node == dev->of_node)
+			return master;
 
-	return ret;
+	return NULL;
+}
+
+/* Must be called under msm_iommu_lock */
+static struct msm_iommu_dev *find_iommu_for_dev(struct device *dev)
+{
+	struct msm_iommu_dev *iommu;
+
+	list_for_each_entry(iommu, &qcom_iommu_devices, dev_node)
+		if (find_master_for_dev(iommu, dev))
+			return iommu;
+
+	return NULL;
 }
 
 static struct iommu_device *msm_iommu_probe_device(struct device *dev)
@@ -406,34 +412,31 @@ static int msm_iommu_attach_dev(struct iommu_domain *domain, struct device *dev,
 
 	spin_lock_irqsave(&msm_iommu_lock, flags);
 	list_for_each_entry(iommu, &qcom_iommu_devices, dev_node) {
-		master = list_first_entry(&iommu->ctx_list,
-					  struct msm_iommu_ctx_dev,
-					  list);
-		if (master->of_node == dev->of_node) {
-			ret = __enable_clocks(iommu);
-			if (ret)
-				goto fail;
-
-			list_for_each_entry(master, &iommu->ctx_list, list) {
-				if (master->num) {
-					dev_err(dev, "domain already attached");
-					ret = -EEXIST;
-					goto fail;
-				}
-				master->num =
-					msm_iommu_alloc_ctx(iommu->context_map,
-							    0, iommu->ncb);
-				if (IS_ERR_VALUE(master->num)) {
-					ret = -ENODEV;
-					goto fail;
-				}
-				config_mids(iommu, master);
-				__program_context(iommu->base, master->num,
-						  priv);
-			}
-			__disable_clocks(iommu);
-			list_add(&iommu->dom_node, &priv->list_attached);
+		master = find_master_for_dev(iommu, dev);
+		if (!master)
+			continue;
+
+		ret = __enable_clocks(iommu);
+		if (ret)
+			goto fail;
+
+		if (master->num) {
+			dev_err(dev, "domain already attached");
+			ret = -EEXIST;
+			goto fail;
 		}
+
+		master->num = msm_iommu_alloc_ctx(iommu->context_map,
+						  0, iommu->ncb);
+		if (IS_ERR_VALUE(master->num)) {
+			ret = -ENODEV;
+			goto fail;
+		}
+
+		config_mids(iommu, master);
+		__program_context(iommu->base, master->num, priv);
+		__disable_clocks(iommu);
+		list_add(&iommu->dom_node, &priv->list_attached);
 	}
 
 fail:
@@ -460,14 +463,16 @@ static int msm_iommu_identity_attach(struct iommu_domain *identity_domain,
 
 	spin_lock_irqsave(&msm_iommu_lock, flags);
 	list_for_each_entry(iommu, &priv->list_attached, dom_node) {
+		master = find_master_for_dev(iommu, dev);
+		if (!master)
+			continue;
+
 		ret = __enable_clocks(iommu);
 		if (ret)
 			goto fail;
 
-		list_for_each_entry(master, &iommu->ctx_list, list) {
-			msm_iommu_free_ctx(iommu->context_map, master->num);
-			__reset_context(iommu->base, master->num);
-		}
+		msm_iommu_free_ctx(iommu->context_map, master->num);
+		__reset_context(iommu->base, master->num);
 		__disable_clocks(iommu);
 	}
 fail:

-- 
2.47.3

