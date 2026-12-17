Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797536749;
	b=ypBfE7sQu3YNVgNrnyulCu7xc6gKVwxZVoNKf/ZJl0uAIjSa4yaESaV7SbOvaz21mkhK
	 viQREiMK965QGIFG0BmpSlYacCRLd6SwbypB0pddv66JELSj5He2Go+oPheyYQX1XfE58
	 FgiNKdINjxy/l4YbJdgB5TZc1LTBYnbftmNSB2vZsQcRU3Q69L3tyvhE6wkLXTzenAr86
	 pHNZH45fbTOtLQIauocdoG5eb9MfbuvWuVX7t6fEk7cN7OjD8+FXfJGwf8mfwQ/9uO+SQ
	 VuqEAA/XXhk1nJonpo/skyrpbI3ypJLCv800gVQIExWOJMFJtZRXQSGho/RN28SEj5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797536749;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=R7B3ARPhXtoyWaV0+QqeLvTHK2GyZRHZt/WGUhPlprE=;
	b=L/L7Amq2sR+NNMrjM2BcY4Sydnha0e4IO6P2D1c97E0QnPcxutGbI4n25WOfPyFQVPug
	 0DLBQ1rsh/0xOBwvT3CVi+2bGzN4mwaNJpgDWLeZEbVAGa6nYED+YcclSJ8DHK5WpujcR
	 bwhzhB3QEYg/qgibpiy+gNu7SJo9ElO7JoH1IgSnXqqHWoWyoukoeQ1ZNzrhqIJ11OQbR
	 nk6vTz/BmmIv/Fby/Qm7Jzch8lNzF/cKr/Rw+WhZpmcmjnvNDttjCRmYd8qCGuu3fkQCW
	 8/MR3FN3tTgZf8J+S7wUd6PXWaK8qyylFK4ywSzARTnUB3xnA1W2C+SKGVQvx05Yycw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LWLWj4dy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OS7aZxza;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBC13606A332
	for <iommu@lists.linux.dev>; Thu, 17 Dec 2026 19:45:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EBC13606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LWLWj4dy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OS7aZxza
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHJabFE1574540
	for <iommu@lists.linux.dev>; Thu, 17 Dec 2026 19:45:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	R7B3ARPhXtoyWaV0+QqeLvTHK2GyZRHZt/WGUhPlprE=; b=LWLWj4dyAIwx9XiF
	Jq7mflOhlxFqwEFAOE16fQHwunTc188ZYywFP/R3W2ftUPXF10cKFttDxVoxAaD0
	v7Da3QQJgosGEueBCxvN6asdmgWrvgbnnX9KwfvUXG0ip1pi8YgK0v3PN8SMYybM
	1hz/+bmuuxiFQTti+GuXWFJXDWXvV2BMTRVtlvIWO2LJyYi6LDZqsU09dFQLa+rn
	IxnRmU5GiEUUxB9BXbm5/5gr3GgkU9cJkOEP2NDbri25dPjSrno+AnvXc8kDkoKy
	hJY+i2Z+Dhc6lN7Wk1Vq9o+3KdkydCQ7I4Sao9oX3MxtX0cZyBm/1paAGLzHmPYW
	36R7RA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmm310krv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Thu, 17 Dec 2026 19:45:47 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f1f2fafeaso167222685a.2
        for <iommu@lists.linux.dev>; Thu, 17 Dec 2026 11:45:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797536747; x=1798141547; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R7B3ARPhXtoyWaV0+QqeLvTHK2GyZRHZt/WGUhPlprE=;
        b=OS7aZxzavvwdDAuii4hgPeHP9Auqhv70BFLV0XIWEe2DgKWybWoU10hesPFheixTFF
         iCtxcE6yZUPdY9jsewxEcdCrWNdXTb0baIJkuaWzg63fqq2lEX5jobT+UYkIcfJv4q+k
         txPW82C3S0TZZFv1LTa999Ttltqu4ISgMQn5eGZ3ULauVcSFvw7XUrJcisHu7izClGP0
         5tEczbLjf0yxOhwXuGMEs1B5bqI4btaRFw1oesBjJvx03cBmcl1Rtl4gCx+2S5wLjCQT
         JgTaD9DRS+ESdFeu9SynZwPI4pG8h8qsY75Y893k85jdEg4PbYYw8aDXHswdYZyH9ueX
         97Ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797536747; x=1798141547;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=R7B3ARPhXtoyWaV0+QqeLvTHK2GyZRHZt/WGUhPlprE=;
        b=RCKiD0W1HKTL2zzIebRoVwS8E7RHSkMwp77Ib7HXVwWpt+14ypvLq6RDbDINs3fXk6
         fquUPa745jGKbucmb2viGlYXY/xqPZ1b3+NpOAs+51K/BwvrvH6UNMUHLaTahNjlVQ6Q
         WUmOaH+Dua6gGHCPep57NpSdovYT7JjU+x7wZXY2eVxzsDyQmtGlFWWjnTYsYfokUPL0
         KpQDbP9SGO+J2gMRdkvmBHh0K2kqDTlmOEYIKw4iioSUgQkRwXF6K5g7DIokIbl1lBET
         47kOgODBr1PuSCcjjL+WYaxYasqcEatVUGPP5SyszDZC5NNIWuC6nRJm85uBNZoGjOiK
         5KWg==
X-Forwarded-Encrypted: i=1; AL+hErFX/6EekggUCUViZE/w8LE36XytqyM/FbzGmZIa4pFpn+5QZD9ri7xp07rYj5ZscPV+7HFfdQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uFWdU7ldLbqpXJNdZCJ6T7PmQnf5gfG3+xd4b8o1perk8wF87k8
	Mtzedojgo7ZCFswFtwll77SDsHVs56bV8SNQQRYgpY1RY631AaKJIJjgHp+BTxJB9kwrZacpIAa
	XIS7xv+fWNiRyIuPCwq8U1dnnJ1o3bBWoQCDLRZMmH6Fullv+lZHLv5dZDQ==
X-Gm-Gg: AZFdTZcUoOy1f6QZ2VQ3+XMqFDda6MliFxr/10l6j/CLIijc52sL39CxFixpavnXwEx
	XdPRFVzZHZFK+MPhe9u7CiVbmmeOKqoQQKH9YKv8WegMS+QC11C5JBWTe1+fNXJa0/ytWtJjyrq
	aKGip8PjMAxJaCUqOaOzT8sOwKOUdvk6ogUeJg9ZVBBxDI0+hJGb22JJyRGlhjw6uhMpH1+i106
	eb/o2SncJYLNnNskYoNg3KEkuDBHjO6J/xfHMNNHWpzk7S5XVQSjLNPs4qH0FhImIfQh4uGvT09
	fTYYFYWNTG9w4RpK+uLyqdCk8ypXyALm9Riu2DHnsjTJtmulrEESFrgPn1WSHuX7PMBMBHinBlX
	igHsYbexdBFHmci7vvGtGW4cWOU5+2WaLZYCiAbXoFV1JYpW1UtQphg7c6sN2hpKTcr5m6xCAwt
	+K9tdtHz8E9KRjxQGbwmI+QS87XbXKqNroceV6kWHyxbBNJ+FlVYcgsWDcGhOsIeK9uFo1WmN+
X-Received: by 2002:a05:620a:2313:20b0:94c:9c51:c9ce with SMTP id af79cd13be357-94f125d1a92mr384163885a.55.1797536747177;
        Thu, 17 Dec 2026 11:45:47 -0800 (PST)
X-Received: by 2002:a05:620a:2313:20b0:94c:9c51:c9ce with SMTP id af79cd13be357-94f125d1a92mr384159285a.55.1797536746691;
        Thu, 17 Dec 2026 11:45:46 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c56720cfebsm190620e87.11.2026.12.17.11.45.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:45:45 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 21:45:32 +0200
Subject: [PATCH v2 4/5] arm64: dts: qcom: sc8180x: Add the SLPI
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
Message-Id: <20261217-sdm845-slpi-v2-4-f1c3ef227739@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2568;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=/ejVvuN3RT129WTBkqPPzidciSp2MtOINzQNf18jC3s=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJDvfbHHfyCLWo+oIzRLB6wA5uZjDjeAOlJAdE
 2BivWoK3IKJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayQ73wAKCRCLPIo+Aiko
 1byYB/sHmMJg1tYxP8mrIlpk0M5Jfrav0RBfYBK94SVducz6vMpm/BkmOr+56E6/654UrYvdE+C
 XBgC9tTlyN65jKRIV3Aln7wVGnGlCKC8SIwJesjSOv8EsAhWUzwtsIBbSUKIAUD7taYtmI6V+7Y
 smrCpD2w1nfs3eOJ1oqXgBZrzvOy/iIl+ie4K/n5rw1Twm9rb5GIf8wU1HXbDs3g2pKYkOU+K9h
 Rn/jiRoh04N5zkWvrFFoTxfj32xQOpLH2kDOufUI4w6SngVQNAabIZDcpMvAXYnFrxUs9mzG+rd
 tl4p4jorjAFT6pUnurYPeAkRajgsxgcUlo/AQyyhMjnJZBrt
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3OCBTYWx0ZWRfX7u68Ik/ae2aP
 jA6wLxNxRJvlt4IqZZiAW8Umt+Wk/Im0BQEXaxYOQUDHO2GUzv/mt32XXuNGAtRPFpXCoje38Dw
 HMqJf4iyHnxhev6om+fmXtag6ni+Blc=
X-Proofpoint-GUID: OAMpRUD6uWaWa90ngABf9kcwRc8DX6kB
X-Authority-Analysis: v=2.4 cv=AqR7T+9P c=1 sm=1 tr=0 ts=6b243beb cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=sO6z74UmM8PaZcTTbYUA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3OCBTYWx0ZWRfX1QrDjAIccSWV
 rnGJD3wsfb2vCpb3j/81GWDJaE8ng+i7Tz2V05Eu662D7FzbzX1Aer1aCglRfHJ5/QhnefJsju6
 FeZkB6ZYAFbuvY2t216iVGZe8bslvpXFbbjnVdVTJB5qKKIYD3uJYuU90LuAkK+9pVANeIqE9RU
 4lyRrMF21zVrgA54HvYyvSFAgeuOjiQ5LjXi2TFariKpd8JrilFIe9YasnxwZBF8Jyn4J1yfbg0
 gaDyK3Q6Nzkb+9Mi5UvdDFTbuPmmuuBJnFBJTBOlscymupyaqAmeE8BwK6xON8JICNWSKKbODgk
 oYJOJX025qH/MdGZSkiej/HMDgtchtoS6s8EkA/2FgnSFCHcIYZ/5hMelLKDapHaSd3CBq28okI
 vKOQ8tERvXRzTTUeXzyI4ZFcXWyYuhpb56SNM9xb8rMXpkFsbQPxdkFZItLc/LWXeo/YWi/4GLa
 K/IFIOoBaKyrBNONxng==
X-Proofpoint-ORIG-GUID: OAMpRUD6uWaWa90ngABf9kcwRc8DX6kB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 spamscore=0 phishscore=0 lowpriorityscore=0
 clxscore=1015 impostorscore=0 adultscore=0 malwarescore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170078

The SC8180X DT describes the ADSP, CDSP and modem, but not the SLPI,
which runs the sensors stack. Add its remoteproc node together with the
SMP2P, GLINK and fastrpc compute banks on streams 0x5a1-0x5a3.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sc8180x.dtsi | 64 +++++++++++++++++++++++++++++++++++
 1 file changed, 64 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sc8180x.dtsi b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
index a7485b62fe3d..fad99cc0bd8e 100644
--- a/arch/arm64/boot/dts/qcom/sc8180x.dtsi
+++ b/arch/arm64/boot/dts/qcom/sc8180x.dtsi
@@ -2525,6 +2525,70 @@ glink-edge {
 			};
 		};
 
+		remoteproc_slpi: remoteproc@5c00000 {
+			compatible = "qcom,sc8180x-slpi-pas", "qcom,sm8150-slpi-pas";
+			reg = <0x0 0x05c00000 0x0 0x4000>;
+
+			interrupts-extended = <&intc GIC_SPI 494 IRQ_TYPE_EDGE_RISING>,
+					      <&slpi_smp2p_in 0 IRQ_TYPE_EDGE_RISING>,
+					      <&slpi_smp2p_in 1 IRQ_TYPE_EDGE_RISING>,
+					      <&slpi_smp2p_in 2 IRQ_TYPE_EDGE_RISING>,
+					      <&slpi_smp2p_in 3 IRQ_TYPE_EDGE_RISING>;
+			interrupt-names = "wdog", "fatal", "ready",
+					  "handover", "stop-ack";
+
+			clocks = <&rpmhcc RPMH_CXO_CLK>;
+			clock-names = "xo";
+
+			power-domains = <&rpmhpd SC8180X_LCX>,
+					<&rpmhpd SC8180X_LMX>;
+			power-domain-names = "lcx", "lmx";
+
+			qcom,qmp = <&aoss_qmp>;
+
+			qcom,smem-states = <&slpi_smp2p_out 0>;
+			qcom,smem-state-names = "stop";
+
+			status = "disabled";
+
+			glink-edge {
+				interrupts = <GIC_SPI 170 IRQ_TYPE_EDGE_RISING>;
+				label = "dsps";
+				qcom,remote-pid = <3>;
+				mboxes = <&apss_shared 24>;
+
+				fastrpc {
+					compatible = "qcom,fastrpc";
+					qcom,glink-channels = "fastrpcglink-apps-dsp";
+					label = "sdsp";
+					qcom,non-secure-domain;
+					#address-cells = <1>;
+					#size-cells = <0>;
+
+					compute-cb@1 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <1>;
+						iommus = <&apps_smmu 0x5a1 0x0>;
+						dma-coherent;
+					};
+
+					compute-cb@2 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <2>;
+						iommus = <&apps_smmu 0x5a2 0x0>;
+						dma-coherent;
+					};
+
+					compute-cb@3 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <3>;
+						iommus = <&apps_smmu 0x5a3 0x0>;
+						dma-coherent;
+					};
+				};
+			};
+		};
+
 		remoteproc_cdsp: remoteproc@8300000 {
 			compatible = "qcom,sc8180x-cdsp-pas";
 			reg = <0x0 0x08300000 0x0 0x4040>;

-- 
2.47.3

