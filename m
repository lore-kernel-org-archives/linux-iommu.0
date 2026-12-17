Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797536748;
	b=eW2dYzKzQrxwxaNH9c51dWKgDh9ew+3/uW9mEdYMUTMadfuqDsJUM6hdh4yzz6ZDbbbc
	 wg0CYp6RgTnVCzkR0SBzWXY71GOdDzm4wZM5fAabIKM1ATozuSEqMhhhvc+zBBCF5Tz8t
	 n3wCW3/gyFTWaC1AEgiWvVJFCP+5DLfSzL9A2SKD/uOwjoDI1bvz30i7R0/RFSylfhnXF
	 qtWSc6p+0CBYrTR5X8ehp1XbdyNMGsoV9e/b4ppGItvFNUY/ETh8ktikcmm38PPuZoLwn
	 j48uAjPAp8lHKUAPqmFguUVeGfdlwANFIYBRWGCi7vurSCwjEgjQRUT6a8wbWvv0y2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797536748;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=sSkhU5UBQ4igW+SzfZvlZjDj1eMFhca5bTd9t4BJM8I=;
	b=BhXXEaJB5v5zfoMsl0p4G8lwMBpOVKo2ya+ppoBYvNUedLmV+ywKQAR4uLu7V1/RMHPa
	 HCx7tGOJOBtZHkj32m+O9cS8wubaRb6uvzydRfyfi0+KQv1bVKBn9jb08O38w1qdV+sAq
	 YfL25EH4+MselSlv0ZCEcEVtbRsvbOLJFSDBSOD7cB+Q5xas3V5QlOq8PabaQuN3HmMwt
	 YAgsVSBoB6gfFAitiLjteG3GZ9ejrzLQkn+kR5DKayD72ENg0lRR7iaknrGFazVYnyoO2
	 QrJ6QorkXa6V/cByaQu3ksuS+tsxFsnncxyQ3F45AHEwOeBidTOnyTrB4W5CH31yNMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=D+9Y3bsF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LPKbFTDJ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F2F7606A32E
	for <iommu@lists.linux.dev>; Thu, 17 Dec 2026 19:45:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F2F7606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=D+9Y3bsF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LPKbFTDJ
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHJbDcV392428
	for <iommu@lists.linux.dev>; Thu, 17 Dec 2026 19:45:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	sSkhU5UBQ4igW+SzfZvlZjDj1eMFhca5bTd9t4BJM8I=; b=D+9Y3bsFAG3EPyrh
	T7K49tkGUAc7Ik4fwXPDbHtkmd0dyfPZmrLvqbC3FV0p8XpcFpBtxwoEQdELJBRi
	pmjtIaEa7Cdru/wTHSyc62xCeDqxlV+Zflj5znoTq8CZlzE8CWi+9oaBe7fYYLpd
	w/USPOgDrvxr5ldVlFNniZWXx9pV9+suzsQNZ0cGZ3lWPNsvYEjVTQXaNFtF0N3P
	nCcMiyV/GunxOeR1IJov8GDbChCpd+xDUySuDKI6xsbZypM6fL/lTF02z0Ymto0W
	DeWX1IqtXHEn+AesCqxqF6oSzpk/TfEdef0MBbrzpE/9Mcf5WPNnqxOFg/o6xHIw
	ceG7Dw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm7hgkwbf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Thu, 17 Dec 2026 19:45:46 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-949b0d322fbso173937685a.3
        for <iommu@lists.linux.dev>; Thu, 17 Dec 2026 11:45:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797536745; x=1798141545; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sSkhU5UBQ4igW+SzfZvlZjDj1eMFhca5bTd9t4BJM8I=;
        b=LPKbFTDJ2BZ3ROL7b4F7UTX2cVUcF29e/g69X/Uf0Kr7Uei3kmpHyH8ta7WNTTTat4
         fJEH6K+ihdiS315ZhTWVl/KzkccsM1r7bYL5i5znAHhuvSW/6pxggqXoP0hhiILXBx18
         q0zNq8NBIUNPSBaQDDUY5dGKK5kasqMBm4d+tsKkL9IXYHo4lvIgN6n/azRSote/bUWl
         KHHVDTGQAsAA4CElxkooeI4BiMgRxACYM2iW97yxsz7LoTiJESIZSqgjDnjIuuS88YKt
         LW2oZ+rUI7/5SQGoJ27AAR3G7Q+UzWT7D1wUBdoFMtFfPQjrU5AsB/GSf+ravLTk3GzU
         itYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797536745; x=1798141545;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sSkhU5UBQ4igW+SzfZvlZjDj1eMFhca5bTd9t4BJM8I=;
        b=aZoKH6ZKedrA+JFKBhqE4DNTR1hrvsDM60YAMGmkYPUk84sOPTkO0wmj4rwpWk3rDp
         HYs2sgvxaj9duANGt4G1hx21MoXoFC9efXOufyv6frbk8+45uP25SzEBc9uanFKPVLTi
         jE8w7vxGpwy9owOptx9VGeW+3RNJ/rUJQ3YwuEFBXIrhxyUBIlDS1mvQD2S13LekE57m
         7cPcHhH/W5e8Mxvy37Pmm3Iu38daGDxfU0H5uW6PwVW20rRhZrv8xDLv3T0dU2aXRQ76
         FzmTPrMgJ1qbDxqqQSWPll0TJKJqLwxCUHawjXSdmk8AY0hOHFzoaD4XTSLGnZvwZ9ex
         plFQ==
X-Forwarded-Encrypted: i=1; AL+hErG1AHBs6vhwAynzCLepx2VFaVcT+qyximKVqDProzqN7dsKgW4Oio9PZXFnJUlTdQaL3mRXLQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uG1NsT2rp4D/bAjbkDcJ4qIkRTydyAHEUkugUpGq7jaki2b8+Ed
	3TPpsJQDbxkmqBZCyHowPiHNAkkcQZXOZIlqYhlyS+DKdlhKxSxD4+mUYdXIgDegc6RhEx8Rqd1
	6TRICuWeqd2GMpeTQaqpXRzj4M/erkui+amwdv7wHe+p9B6UuLoYTGDaIGg==
X-Gm-Gg: AZFdTZeCY3uzhXmk9mWwlBkGNzJ6gMEVGOCcEG2f2pjVXJkvcWFgmj1F1ltyiMRIgW0
	uqFKUzUbQiI9GnpDIecp3upSaSJtrGgR2Z8Qt1Dr+F5D5M6mYr9EHiOTw6rxQHbtPo1rKb+bYxL
	QmiLEYmjYCxjPM6Os8dRHGAFAa7570zRXtHR9U06QkmfZt9jBUBrrKDlFgQ8ajKn1yMeOZWk7Un
	uxonudWnDLC6snQqYp/54Fub30O5nI/qBxCI83xvppz9l3/4rqvLZAuOO6xVhGYj6ryRUbKZKcf
	r/edrvmnh5zCQBsFQZFL1pI19NzoDDTCNAefM/2jHrDGFAlArCHpLkYNS4pRXoeCVJ70nsksklN
	FaVAhVsAx59UbSmdZiMvKXzEdUqdo1sCmlEINt78ZDAliud0pweDiMpmzDngGLtyv3zZkRHQx6x
	MMx/om1+zorSW1X4HIKdjm4kf67pubbvgzppbTv4CWnpasK+tNU6opTBlKn4dXsRJtperFkRsE
X-Received: by 2002:a05:620a:288b:b0:93c:c2d5:1ae5 with SMTP id af79cd13be357-94f0e97916cmr540615685a.7.1797536745430;
        Thu, 17 Dec 2026 11:45:45 -0800 (PST)
X-Received: by 2002:a05:620a:288b:b0:93c:c2d5:1ae5 with SMTP id af79cd13be357-94f0e97916cmr540608785a.7.1797536744837;
        Thu, 17 Dec 2026 11:45:44 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c56720cfebsm190620e87.11.2026.12.17.11.45.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:45:43 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 21:45:31 +0200
Subject: [PATCH v2 3/5] dt-bindings: remoteproc: qcom,sm8150-pas: Add
 SM8150 fallback for SC8180X SLPI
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
Message-Id: <20261217-sdm845-slpi-v2-3-f1c3ef227739@oss.qualcomm.com>
References: <20261217-sdm845-slpi-v2-0-f1c3ef227739@oss.qualcomm.com>
In-Reply-To: <20261217-sdm845-slpi-v2-0-f1c3ef227739@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Bhupesh Sharma <bhupesh.sharma@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, iommu@lists.linux.dev,
        linux-arm-msm@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        devicetree@vger.kernel.org, linux-remoteproc@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1417;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=nuOxymRWzGBYWZN3eBrKVV3b7zBmPpu/4iwqWOiE03c=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJDve4pcB5n7hTD0hvfMdevcf3UxQZAqVX3/Ko
 3JdOui3FJWJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayQ73gAKCRCLPIo+Aiko
 1QfAB/4/bYmYYCFQQ6PhL+V1kHseuJeOqvB6R2xJz1j+skFC0/lG1XrdgO3l/z8pdCi5p8A/P6t
 oYNihViq5ur57gU2FEfctbgW3DQV+GP177SeE6N9TiR//CQW7c3veO3u1dAmfTF4TIIIZhclD8Q
 q0/6kdiNBd0XueOZQnkdyJH8cJbr/1UhhKTUpokfvZcyg8xSvdFN3LB+Ijw0T6MEdq6Fty4Hov2
 LzXFTtFqT8qxTP68P2H5XEKSErxGSNt7QXDZX3on8rdG2+gp4Fmry773igRLjcGWXk+oMX4q6Ix
 y83Y/nFzWWld1xgsFP8PDJiHc3U5+pB+j/CQs2KUGQ5V0JCu
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: EtbfjRQYFnNBSULqIvKrdYNnuD7_1DcC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3OCBTYWx0ZWRfX1HaMRZaUJhAl
 SoAEPtX7oWWxULc2VpzCAEV2/uPUGwf1U9vejq6zOs8/VwYVlhE026yQWc+UFmkU05f6gYaTF63
 3w+3cN2wIwjOsbYjIS0BUYM1sWfvfiL6/CC7hWuYpl6YTQOTmIoEIn5fsiKBKEZEBD/F9P9QSTh
 AtqGLy142Tq6EULXen5Rcsxf4UV338sBd/6knjoGsQVb/UKPG6wVwRv4OHjJdbnxrzrlq41jtKV
 KaJuLaK5DSwypx9eu2VuuSNgAo/kjK31QqWD/9HwLvJB2N6Vxg84VfLFMG9+HPZXfZBvngwKnAb
 It0yyhd9yFtkoQ2hkaf7iriFrisTFURbffDi6GsC530Qn+ntpVMuvhmZWL+5jUIsQeJe+cPCa/i
 rvqdxgBIln+o//H7uLQ3tdAj1iuU9gaSPJB3VDfZ+NTQ5vbgoK86m3pDRlCXyh+g89ZnetobLSW
 iIBLkO/tNzaliZgQwDA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3OCBTYWx0ZWRfX0Ahle9o+K4zF
 P6mnxxb6UD+dGQ4SNTxG3Wmli7nKzRkxKdeqOVu0aDi+gZIYBgCUEtLzb2l2Y3SfECjJNWEZYIQ
 +A2jyPDR2CUaEt2q4mnSNBOfYr9Ty58=
X-Authority-Analysis: v=2.4 cv=LdmpeTfi c=1 sm=1 tr=0 ts=6b243bea cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=9dXi-s5FyU_AJc8qIs8A:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: EtbfjRQYFnNBSULqIvKrdYNnuD7_1DcC
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 spamscore=0 bulkscore=0 malwarescore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170078

The SC8180X SLPI compatible is documented on its own, but nothing uses
it, and the SLPI has the same PAS interface as on SM8150: the same PAS
ID, power domains, interrupts and crash reason item. Make
qcom,sm8150-slpi-pas its fallback, so that the remoteproc driver doesn't
need a separate match entry. With no users of the standalone compatible,
this doesn't break the ABI.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/remoteproc/qcom,sm8150-pas.yaml | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/remoteproc/qcom,sm8150-pas.yaml b/Documentation/devicetree/bindings/remoteproc/qcom,sm8150-pas.yaml
index 5a7c5f8c92d1..e97059f52585 100644
--- a/Documentation/devicetree/bindings/remoteproc/qcom,sm8150-pas.yaml
+++ b/Documentation/devicetree/bindings/remoteproc/qcom,sm8150-pas.yaml
@@ -24,10 +24,13 @@ properties:
           - enum:
               - qcom,qcs615-cdsp-pas
           - const: qcom,sm8150-cdsp-pas
+      - items:
+          - enum:
+              - qcom,sc8180x-slpi-pas
+          - const: qcom,sm8150-slpi-pas
       - enum:
           - qcom,sc8180x-adsp-pas
           - qcom,sc8180x-cdsp-pas
-          - qcom,sc8180x-slpi-pas
           - qcom,sm8150-adsp-pas
           - qcom,sm8150-cdsp-pas
           - qcom,sm8150-mpss-pas

-- 
2.47.3

