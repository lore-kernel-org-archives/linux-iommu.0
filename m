Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796198136;
	b=y7HUmiDvhM25YyE+Ul3lplbMphJ7/P6XWAYUFxR99jTxBNVH/kMhKD2ZtNrORHaNKJSZ
	 Yv6MWKsQXIi3GmLwQkl7LF1eXqauOlv/FhEjftFvZTEwAML//5/Ex8LAlA8vf2Nsh2VNE
	 2CtG9XuN+PpT0sBByfwjnyhD3l56WUfvPGzu2OjhmP43TJxifzuSDVubojKKeow2pxT3e
	 5/KI0VFX/eItoE4r4wrNhWklkdOXFuEMGlvUkr7cgtDdz8mcb1FTj1fhO77t5//QyMGYk
	 AIiY+qRV3jVNbejyQFlbHU0eNVuWG7grFNYvNHiTXu2OW0zdHSSNBrYeJSXTE2bMzxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796198136;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding:
	 X-Proofpoint-Reinject:X-QCInternal:X-QCInternal:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ufKoELyG5OJVjqqU3c/Qvt/pb5qRk+F+TxVqt+FkFmg=;
	b=hJH5M3vU78fqaCqxAhRGMAh23ON2py2OC0tr1k1beaj7Eva7gwvL46ivmyaR8Ea6BtB8
	 UE75Op4w3PtbAgAosVMcY9WST/yd1VHjk/ZTY1BA9C1wXd18Hr4c/8KxJaJHT/xy5YPWh
	 GxPhk/S/IXhjo2MJ8wPRZ2ID8naDFbHZ4QXwejcrGbnjmwlCDgrkmHm+dnfealdrz7JMD
	 tk9Q9HxP2Wm7eO4KEFj/+JkLsFYfqoH/hV8HZcEI3RJChZ9G+pba44j47xowaWxwHKoEx
	 06erNCwtP9CHQuR9QWGH/bokC2aXkPyFcnpnYapMkM4sMue9icph3Ux9bxOd3Hwm5hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TLx+gzLj;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 307E8606A322
	for <iommu@lists.linux.dev>; Wed,  2 Dec 2026 07:55:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 307E8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TLx+gzLj
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p2xW3576119;
	Wed, 2 Dec 2026 07:55:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=ufKoELyG5OJ
	VjqqU3c/Qvt/pb5qRk+F+TxVqt+FkFmg=; b=TLx+gzLjyQckCLbWEb/coyUjbEi
	tusWbTZtV7zobDQ5y9K6yj68kPcW1tFIAFddKfbYmHAdosQNSfI15qBWOQ9fq/nh
	IuwRnvrzOLN2pb87pe7YGBtrX8hf5GI+RX+XkNQSD2nIWhqlffk/8z3+tUaSE0hF
	7dJpysXCj/m3K1Yxf5BJ7BEnpaIDUV8UpaLWVjkFyIwMLNfaakC+sMauIJVjPQYx
	uLeGEbHKZEilIYTyKXj9rbzD0zvv9s8d2AYxvhCkDSi5KnvMBe9ZwPjaQvXKVg1x
	JbHRkSJqgLUpGLcCuiBOpvITKFbD6fndxgs6vXa8HgsowYC4+pwuab/Bojg==
Received: from apblrppmta01.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com [103.229.18.19])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja3aj2sxc-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 07:55:16 +0000 (GMT)
Received: from pps.filterd (apblrppmta01.qualcomm.com [127.0.0.1])
	by APBLRPPMTA01.qualcomm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B27tDwD1879015;
	Wed, 2 Dec 2026 07:55:13 GMT
Received: from hu-devc-hyd-u22-c.qualcomm.com (hu-mohis-hyd.qualcomm.com [10.147.253.64])
	by APBLRPPMTA01.qualcomm.com (PPS) with ESMTPS id 6B27tDOf1878997
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 02 Dec 2026 07:55:13 +0000 (GMT)
Received: by hu-devc-hyd-u22-c.qualcomm.com (Postfix, from userid 4840500)
	id 838876AC; Wed,  2 Dec 2026 13:25:12 +0530 (+0530)
From: Mohit Sharma <mohit.sharma@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Mark Brown <broonie@kernel.org>
Cc: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
        Liam Girdwood <lgirdwood@gmail.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        Joerg Roedel <joro@8bytes.org>, Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        iommu@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org,
        Mohit Sharma <mohit.sharma@oss.qualcomm.com>
Subject: [PATCH v2 2/4] iommu/arm-smmu-qcom: Use identity domain for Shikra q6apm DAI
Date: Wed,  2 Dec 2026 13:25:10 +0530
Message-Id: <20261202075512.3112173-3-mohit.sharma@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202075512.3112173-1-mohit.sharma@oss.qualcomm.com>
References: <20261202075512.3112173-1-mohit.sharma@oss.qualcomm.com>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Reinject: loops=2 maxloops=12
X-QCInternal: smtphost
X-QCInternal: smtphost
X-Authority-Analysis: v=2.4 cv=Y7xtIReN c=1 sm=1 tr=0 ts=6b0fcee4 cx=c_pps
 a=Ou0eQOY4+eZoSc0qltEV5Q==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8 a=v-17ujD_Twj6ygAmxgMA:9
X-Proofpoint-GUID: adldxXgM4bQU833iBOtRizTmDAqC8q3v
X-Proofpoint-ORIG-GUID: adldxXgM4bQU833iBOtRizTmDAqC8q3v
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzMSBTYWx0ZWRfX4O0Pc5kNMU4j
 0Awz5Kym1G6bD4aIe4KToUxtxApzPnA92x/UVRNXtOD5J0mi80lwDhST+lccIhl6mUVuy4tId8C
 HfhWofOZZxQS1rBxmUN0KOLgeM0YOpQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzMSBTYWx0ZWRfXzj0oWigbDP9Y
 QIpPTTvaxeV9IjBVdWtD1Grgx6SYvFItYzvfh/UlSbZfyrRKGJTZbp584NQBnWPyjoLLtAcbe6y
 Ossq5R9MeHHzmcG2MkxilX/bSBJrLbOJrcYzdx1uePzXvqk6vi14Uhlf+BC8YbvWGa2VwAX4lk4
 w2kJGaciKh9VZ/Q77VhCGV9HXy6FA7Ev7d18cAMJm6n/TKYxArxCu+N2OAl9LEoX5CZwg5KBiuR
 5ZNZwt52MZlX6rqXveLPo3DkoVB85K+cJkmfo21nVgliwVm9Zxgt2O5FHilVnuUqbojWeKs7Oyo
 dK2iJq8OGiQko/woo+IZ3lrg0Sn6wgZhvYq/rASEmlUg1FB8ipgJEp82a5hNxDUrzGsEm4TnyKN
 IXtKZriPkogO0RPsKdoHHB83hZpfLM+rL3MweA0VGRv6DAdqY8oajD42YHW29TYjOjL1hRUOW46
 WMcM+zvo5H1mVU8mfaQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 suspectscore=0 malwarescore=0 clxscore=1015 spamscore=0
 phishscore=0 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020031

Shikra's q6apm DAI is hosted on the modem DSP under SMMU stream ID
0x1cc.  Its firmware consumes the SID-tagged shared-memory addresses as
physical addresses, so a translating domain leaves those addresses
unmapped and causes context faults when Linux owns the SMMU under EL2.

Add the Shikra q6apm DAI compatible to the Qualcomm SMMU client match
table.  This selects an identity domain for this stream while retaining
an SMMU mapping scoped to its own stream ID.

Co-developed-by: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
Signed-off-by: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
Signed-off-by: Mohit Sharma <mohit.sharma@oss.qualcomm.com>
---
 drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
index 795e8ec7e8fa..09ea293052b2 100644
--- a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
+++ b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
@@ -420,6 +420,7 @@ static const struct of_device_id qcom_smmu_client_of_match[] __maybe_unused = {
 	{ .compatible = "qcom,sdm670-mdss" },
 	{ .compatible = "qcom,sdm845-mdss" },
 	{ .compatible = "qcom,sdm845-mss-pil" },
+	{ .compatible = "qcom,shikra-q6apm-dais" },
 	{ .compatible = "qcom,sm6115-mdss" },
 	{ .compatible = "qcom,sm6350-mdss" },
 	{ .compatible = "qcom,sm6375-mdss" },
-- 
2.34.1

