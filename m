Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798611425;
	b=QqWb7bzk2K4T2yPxEh6P27K6/lLzucqhOI0qFoxnxPx8tqRurEYDF3+9QLLFWFu7SfLJ
	 ZWnzUzaw6blVGTqWHmgeKnrXcGJ73CI6PqB0qbQNMdb7w2oBjb4NFk3SAEZ+kOhq3v8OR
	 IuyRM+z++Ksvlh9gX4VEeP0/RECoBd+4IfRfuF2ES3s607veMKXfTRwsnTikgR2DxHkhd
	 h0hAwEyhSJyBa75B/5b9JAvD3UmD+lQqVypPCfCZs2B/VSaIQWCl9jTKvm+JZZpnwVDV7
	 jKImzFfmcgM+QCe4u3aEAi54+FIt1wENnsSWLm4e99Pcagh4i1zlVWy2R8MaQhuAKxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798611425;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=DhVCaS5iPsecNpRHYVuMBZsEtMewb6Mepq0eUbsc7+4=;
	b=mfqQzeDbHCHOUSaecpRnfG/R5lu00hYFCgD2rxKtr7KD3pYnR66PS7/Sf9SgPCEiMUwT
	 cAjuKq5rhVKfiIO3ilnpx2VolpAKfIK1CgnTG5O1Ie5wJUnC6zN6AUOyWf9ePPDN+FYia
	 ZBv4GOCYtGk7oNs8u4HdMg4VByhCWmQiVwHSI2/BMziACvDgN24qhyXcxButcNGS0pCEB
	 q8ABvQVMDFndIQg3ycZonZ1pVExMSAaFUG1fmui5K2FSLmhIiFcTRXJ6CCzNKjLJE4Bje
	 JIAR6vOmKI2j9SVotJbK6yu+aIBw6FIJ6PXUSJqSXMXGmMu1ZEWcdHIa2m/0EYMhFXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JmghmioR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bWBnuhZ9;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4866F606A683
	for <iommu@lists.linux.dev>; Wed, 30 Dec 2026 06:17:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4866F606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JmghmioR;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bWBnuhZ9
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTNbCkQ3608148
	for <iommu@lists.linux.dev>; Wed, 30 Dec 2026 06:17:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	DhVCaS5iPsecNpRHYVuMBZsEtMewb6Mepq0eUbsc7+4=; b=JmghmioRfKeVRKuH
	Rll/CQoIIFGZRtVOtpTk8vUYrXTh6FJXFlHI0PMbLYJmcgCk9GgFcVChE8MlSlgq
	+EKKF1l/uf58SPH/6C74tAHhRq62N8BVlnMRhxqaweyex3f7DQdbEtd3cn0MgmC8
	52V5YNOvHA/v1Zkx05sXXkRPjK0UqnYU3gQP67/g/EttX3HC80yuw2lxZzfV2ux6
	I2jiKTBtwIIHGQ0l6MKqT9wCUNM38Lb8thM2P75EwWfuc6IxL2znllW45uF7wooJ
	cT1ilLKdOyoGqlpeyo4ej8g9uLl3cmpnHy2tL7WV4FX7foiTOSu/X4gDItdQLLA3
	p3N+bg==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjnp9n88-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Wed, 30 Dec 2026 06:17:04 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b57ee0749fso5565116a91.1
        for <iommu@lists.linux.dev>; Tue, 29 Dec 2026 22:17:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798611424; x=1799216224; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DhVCaS5iPsecNpRHYVuMBZsEtMewb6Mepq0eUbsc7+4=;
        b=bWBnuhZ9NtjN2z+hPh0k+o8p3Te8QL8yqINMFiaQEWM+euT29gDjhTMeqT3OUi8M/D
         6RS9WoRXcKaGw72tyinPkVHrNqfzZK1mMpKWSyhIvR21TIN8G63PPe2RSRVcZPhocgbq
         YWjevcdKdbofS3Fs+sIdpM4pm35oXkeUVugLZ4gDqMZmujtexm/zS0GaKXfaBqzkDZnU
         AzqH1eCex7JMhd7229VywDCuhtmDF6iRd8S1PJ++7S4UI7clAmDuKGGJKniaRODfnAVn
         ShV0KP8+okkpEOs3dfnArPvJP7uiTSRg2ieGJaiJxu24NHh2L2dlP68qwbkQj+8K3UR+
         YB+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798611424; x=1799216224;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DhVCaS5iPsecNpRHYVuMBZsEtMewb6Mepq0eUbsc7+4=;
        b=Ul6+BO5L57a4qNQZYW7yOvGrbatPV7emVwaiM/e6+xV0y90YFqQ5rJ/blolPfYhZd+
         tN06ePbjg0vkYx2R7rlM9nZ4eAWXHGqfsefpEUd3XTDiB/I3vpApDbzbKXQaaVwLjyS1
         SZ7I0Qpi2n/YGvK9XzVpwYq3asnxDHmcGuBTvOYTbEQ9AwiHhIkSXAxCl9vU50pxi3IC
         5Vo5eVK5cCvaI3fji6nKRhzzGq8rWaoyySFj8zQqz6TCIDqjA5RY9Wd5WOc+mqqjmpYk
         vnmWj575v+npmKD9vwlfBz2mYN8muoJHWrENlgvtQ7Jiz8+IbdKzfF99itOI/Iw/fj0o
         5tvA==
X-Forwarded-Encrypted: i=1; AL+hErHWfCAaLsus0zFiy4qHrtqVnQ7bqOLRzZfhqX8/YJ6Lxc3kLeGMWonDivmXsNJk6DBz/FE0ww==@lists.linux.dev
X-Gm-Message-State: AB4q+uHZZRJwjc6iqOPtjrFjSqIVAN0nmfwN+JoO7etKR0poiP4JefLt
	+dip+Qzk8CY2SdK/vefACMa+m31GTzvWTZ1mB8E5YvrZjHRNNwvjwnnhXJW0dXEKLfc5uo3Ckaf
	u07pfEuOipCNaXfbNcP3LY/Eq4FFIlqSzb2xjQXxXLRfzNvyjYQVp1xt+fYivUo31Ng==
X-Gm-Gg: AZFdTZefKIIzyvayfDOer8i88d6q1160sIdt4/pidjSA263bhvYMpjYHWHk74nKu7hp
	Jy9l67DKgobIB0EPgp3ijVIQG2GeosdjRPWLqgbWp8XR7jILi1xYTiRriSRm+ssW36F+MzJ8ukD
	Bvk1WF8qOF3q4yP7mFDa4//J1foteRojQa8Bxkx1f5307+85INBWh7IxcKEHvTp8DUWfehIakwt
	iypsmJ3TshLY9Kwu7H7TGePPSg5RFnGkUs1m5NIIy9iL7xeRNMLhZYG17LK/x570e/QOdr+3wYZ
	ZqGpbqhfQYRAjWUWm39/PQxaVWL7CoVrCnFZZvitUN22xlKcAEPn+PmBJXFXKpq/R4lIM9TjD81
	FyJZ276Q6Xyrc8ieLJormCv7gK/qSr+aYuzGi7St1O0KOxhXUhEw8Z51oWbS0iKI8UQFJVd6PtP
	1xqoH4pu9XFsmgZHWez6k=
X-Received: by 2002:a17:90b:48c7:b0:3bc:8d0a:ff74 with SMTP id 98e67ed59e1d1-3bc8d0b0203mr5959844a91.1.1798611423861;
        Tue, 29 Dec 2026 22:17:03 -0800 (PST)
X-Received: by 2002:a17:90b:48c7:b0:3bc:8d0a:ff74 with SMTP id 98e67ed59e1d1-3bc8d0b0203mr5959818a91.1.1798611423356;
        Tue, 29 Dec 2026 22:17:03 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm53063060a91.8.2026.12.29.22.16.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 22:17:03 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 11:42:57 +0530
Subject: [PATCH v5 23/25] drm/msm: Support KMS backends without a display
 IRQ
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
Message-Id: <20261230-jshekhar-dcp-v4-v5-23-a036104d5bbf@oss.qualcomm.com>
References: <20261230-jshekhar-dcp-v4-v5-0-a036104d5bbf@oss.qualcomm.com>
In-Reply-To: <20261230-jshekhar-dcp-v4-v5-0-a036104d5bbf@oss.qualcomm.com>
To: "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>,
        =?utf-8?q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>,
        Xuan Zhuo <xuanzhuo@linux.alibaba.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Jean-Philippe Brucker <jpb@kernel.org>,
        Sumit Semwal <sumits@kernel.org>,
        =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
        Philipp Stanner <phasta@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        Saravana Kannan <saravanak@kernel.org>,
        Marek Szyprowski <m.szyprowski@samsung.com>
Cc: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>,
        virtualization@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
        iommu@lists.linux.dev,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798611161; l=1173;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=4zvsbHzDiOvU3xR50sPnnab9GszVtSZiEsDSit3TX/8=;
 b=nw6OrUFbSdF1En56O5Ew+fTtAfNC0SrCCdHFgqwO6SL3tezH+luJg5BOkib4sP5akoTy2+vdv
 bz+1VduIMyLBcDJ6ag9kNY3GUHOsClX8No8zL4Yeb70LHV57CsGumDk
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfXwbovMoH7FrJd
 XmsecIHeqPQMfxQy2ULDlkZ7o+P0dfUml3f/Prqm0QZ+WmdIMuzAQx4GYERKupXr5TDfbl3bzn9
 6RN6WURowIaz+buyZwvKlXmDBM8zGj4=
X-Proofpoint-ORIG-GUID: jVrN8u-HyJPXisZR8z4Wdcsg_GW7XVEJ
X-Authority-Analysis: v=2.4 cv=a/SlZkSF c=1 sm=1 tr=0 ts=6b34a1e0 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=g9RcmOnx5enkyd0xrYgA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfXxU0FfF5OST1G
 ykpQx0UmyU8sq+iiBc2tvpGWmr6FhVN8KI6X73fw5sKlzhGZkzlSX84SMGg+3PDNe0rR2k/2jgM
 mKGhk5vB/chuSY6BahleMovvMS6prwhPLB7gjnhEq33YFClLL57XZOnfTDzaYgejj7IfVY7XeKx
 3V3Y04ho8qM+hqkJzqIHH9ViG1ik6x/smxHdFWezNOxXwY9cT2UmnxdyUeDdRxvDvMtDIwme+VR
 pxMZTDI/+zmJKwnSr/PTiixb9SIQXPmU19PpwWWLA4fQgn6JeDi2xabQmeupMc7shztuC6pOo1M
 M7KyucQwoU32e5gJWFS4UpgLUOe6wyNflp5eBVfFWj1KATuuHePzXITw+K0nkY/xRX/LeCa9YPF
 pL7sqpyXSJHCq56DJ7otZXLVCM6+GTaeVFXxrLDvhdOP1cD6L8kaWmhV6/dKjYPPvtlMj1+9PDa
 4M1j/APXxaKwZFGi/mA==
X-Proofpoint-GUID: jVrN8u-HyJPXisZR8z4Wdcsg_GW7XVEJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_06,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 impostorscore=0 phishscore=0 spamscore=0
 priorityscore=1501 lowpriorityscore=0 malwarescore=0 clxscore=1015
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612300024

The DCP (Display Co-Processor) KMS backend receives display events
through firmware over VirtIO and therefore has no host-visible display
interrupt. Rejecting it during common KMS initialization prevents it
from using the MSM DRM framework.

Allow KMS backends to use IRQ_NOTCONNECTED. DCP receives VSYNC and
frame-scan completion as asynchronous HFI events over VirtIO; its IPCC
interrupt is reserved for power-notify acknowledgments. Existing
IRQ-backed KMS implementations retain their current request and
teardown flow.

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/msm_kms.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/msm/msm_kms.c b/drivers/gpu/drm/msm/msm_kms.c
index 9fa770db7a48..5b57f2ec77a8 100644
--- a/drivers/gpu/drm/msm/msm_kms.c
+++ b/drivers/gpu/drm/msm/msm_kms.c
@@ -72,7 +72,7 @@ static int msm_irq_install(struct drm_device *dev, unsigned int irq)
 	int ret;
 
 	if (irq == IRQ_NOTCONNECTED)
-		return -ENOTCONN;
+		return 0;
 
 	msm_irq_preinstall(dev);
 

-- 
2.43.0

