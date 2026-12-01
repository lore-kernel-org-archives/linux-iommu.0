Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796139255;
	b=oW/COwTkXz1L9jKhJgVDUFRX9DRiv/n00iiEOkmiQGt4Y2wIve3lF0UGuDvEAanNJqji
	 WNY6z/f+zOeEjQuFnxr5XepEds98bw/OpUZqYUMoC8C8fflQ42Wj9ZCGaSCpVIAzUkM1N
	 RzpXZqe1k30KuVA+cG8kKd7TOjr8xEWVTkZATCbLA5aNUMYr61qcUAOJatWsthu6zzm8T
	 NbX4RvJzPbIe1m2OO8KCHVe/GOLZ9DUoAasf2XY9fjGbevEoTFgwDoR/bVe0GD0inEjJR
	 VFU1lit4/hvDBfYXhgCUqzlsf9xOCOwg9JKE3rJhHG/WVAF1kPuU0zoR9lhDYgzdstw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139255;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=lI9+1b+v3tf+wimOVi/i++FR/CxHVITzT9y0XdAK8Tk=;
	b=fr9CZhLskuP1beBg12TwvJ/zJ/bAVsrKxN7CVikDt4CJ8KkNMawIiDuC+Pe+gfkqJTQT
	 30rlZlI3PjzkI5k5gZ3ftOe49HaI3/P3OQyeKLm12f9zPTvYslS/yOon5Pa1+oBDWTkuE
	 80+HooNqGNIXmIjV0Ni3w6TJvzzEY8hBqxo7ZKx3lJJEjwH33ZDBsk34Kd2SZa1gVk3e3
	 3fGfc3r0B19cNiNPY0QinLdf0SHEzewdHGMW9oIEwXKueXiQepYtanK+eWzsZS8GXdDuy
	 sqjB5Y8EO/nMPHJhEoPqePivh4e5bJ2Ud3QZyF7zrjdGiVwqFuw5OIDZ58GIPoNzLdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hKQxqdGf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="geS/zcvV";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A229606A32D
	for <iommu@lists.linux.dev>; Tue,  1 Dec 2026 15:34:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A229606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hKQxqdGf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=geS/zcvV
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F7FXX2931598
	for <iommu@lists.linux.dev>; Tue, 1 Dec 2026 15:34:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lI9+1b+v3tf+wimOVi/i++FR/CxHVITzT9y0XdAK8Tk=; b=hKQxqdGfUpIDEqXR
	lqzVKeP8wrLKlDhMZvDQFRJxO6W/F5G3nAUzTEqiHOUtRVeMW+zeoAiCBmMHhz7A
	tDAQRKJ2eneHlWogmZisxIX7CR9kjuhCcL2zq9mO3zSFJu+I7Pvn6HaR6AhBcJGw
	ctOH52OC91H4+lUpwth0vLa7n3Pl2jovlkLJ1bOMi2q0LFzxu/NdgcwWEgwPXy8V
	LC3/h489m3yqBddCGxKlJZADtqpWkQfaDE1mnTA4Fbf8ZzKbLitWBIbd5xCuVUM/
	MRMAitUrpaoW9c7IfTa22qrevnQEwcL67xFltzxU/d55XHf2+j2FH0iRRretUYeX
	+G9exw==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9nb631nm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Tue, 01 Dec 2026 15:34:13 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-383ec96a7deso13884274eec.1
        for <iommu@lists.linux.dev>; Tue, 01 Dec 2026 07:34:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796139253; x=1796744053; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lI9+1b+v3tf+wimOVi/i++FR/CxHVITzT9y0XdAK8Tk=;
        b=geS/zcvVrd6sQYF4LXh8EmRxpFAkquoNogK1ocBqMcGMz4dM5/yhjnewgBkI3UKr9i
         eKjny+Jk7qkQTOZiRWpWDGRskn/8Inbzk37G8NF11vBkTLhLzY+8QTHguOGo8C2Kxq33
         ST+rflxsVzMX4eYSjnuCl1NIUHQOsvqbSKX7bjM6gjmJSYMNebSrC+zPL4CJbS+xcGcW
         NRdYnRXXIBFYyXXR9Fma4DCl5CrkOOFcxr8TjufV255DUC7gKvW3WnXJPuC+enCchP5X
         qdb/51kMHJRnZiRqmVVdYyiP+SG6b+bGCPvTctPga2QVLJnlA+VSK1g6ZDO9+pHfupQz
         i1Sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796139253; x=1796744053;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lI9+1b+v3tf+wimOVi/i++FR/CxHVITzT9y0XdAK8Tk=;
        b=AdfGRgMnk3NCwNViqt8Vbqj6eWNwbaO3BByeNjsIAFeuqmmcnXre1O3BeS+8+RHnvv
         T9fZjdjwfIezHxjecuzGbpVOPOZ5QhTTA0wuK8lN6lqtJKnqsbpNol4jtrBo4qNbF1oA
         BOsVKW8m9xt9eRs1NDd6dQMVoTaVFfwZIk11bET4J2Ihl41cK5qRcg+XlcRpfhX6W5HW
         B8O1PbXW3dmAHnZG4QYh9fYHxwAt53FgHuAqHfYtvU3YJypfFi4bUBeTRTpRzv5AzNIr
         sKXlXduWCuLJ4ERvM5SuwZKHanpsUC2/oxLhpR188g6/6GH6fKhbf84Octg/O24WTHxa
         z/Rw==
X-Forwarded-Encrypted: i=1; AL+hErFGXtpNcKpbxrbYBRLYwJ2Xj/UXc3D/5QhT5ifRYCsCKPBXBeuja98UkjxCfCNodxppRMjDKQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z+UMK8LKnJbOSY2MEDIyax/rqHS9Y7LIBYj9Oak2QRods8S6UxH
	b6Y3kRie3qhjjaJTgGwuRSTiOAXmuCKYrQmVwVZp+cxa1fAU985mlkePDRVPJt2lnYKjJg66E0O
	OmGzf9ypgDYnS0SO6kdyA8FWR1QTA+ECUAKrqQoVOMxzL+fr0lZlzlEX8BXMxOn+3uA==
X-Gm-Gg: AZFdTZebtgWIWODLA450TEJc+zW7sMyViFvpyf7I3EqyNiYUr7l+k/JVVlZS4pgL+IR
	5nV4YG242SXL82zDKl+tlIixMfpOxJniuoFPGJWvMdoBL6kjIUhAuDAB2dyVKnLsQ57cLKIijMS
	A4KetU1vqG/GTCesrf57kAR4TMPVZyCHV1szyGIIpegIIU+J7n8twMevRoenTkKPuGMVpB0GJZG
	xlFaEWKMSIFmIrL0Ae3k5ywr7Gb/DgXD7IEafghTLS0cp6Y1OEY6PKc0dKTZB+ZveLaK0fMxnmT
	zhc/21ccZIgrK+7mcJYIQSAuCSl6nxWFclhcRzRGfepvo3G+7VBUJCCrC+y6TPvO/YOKQ4HPHgV
	rdmOJFhB/MufmHEjEWXQLuPWRsBMyUXmsX4BrcwDHZ9KDrZvGziUIXzt8XHP4saZMiJ8Gg8Bjm9
	9oicog
X-Received: by 2002:a05:7301:4301:b0:386:548e:e533 with SMTP id 5a478bee46e88-386548ee6c3mr35606985eec.18.1796139252797;
        Tue, 01 Dec 2026 07:34:12 -0800 (PST)
X-Received: by 2002:a05:7301:4301:b0:386:548e:e533 with SMTP id 5a478bee46e88-386548ee6c3mr35606938eec.18.1796139252053;
        Tue, 01 Dec 2026 07:34:12 -0800 (PST)
Received: from hu-bibekkum-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm188496439eec.3.2026.12.01.07.34.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:34:11 -0800 (PST)
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 21:01:50 +0530
Subject: [PATCH v5 20/21] arm64: dts: qcom: sar2130p: Add GEM_NOC
 interconnect for adreno SMMU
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
Message-Id: <20261201-smmu_interconnect_addition-v5-20-4d22c4b85e30@oss.qualcomm.com>
References: <20261201-smmu_interconnect_addition-v5-0-4d22c4b85e30@oss.qualcomm.com>
In-Reply-To: <20261201-smmu_interconnect_addition-v5-0-4d22c4b85e30@oss.qualcomm.com>
To: Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796139108; l=1172;
 i=bibek.patro@oss.qualcomm.com; s=20260617; h=from:subject:message-id;
 bh=l9tXhIqTJ4SJRM+WSSD6H6krfnTBmahV9r2gL0Ndhcw=;
 b=KNw3OUNSuQbasHcnf6ryrEaybGnFAJzssZCqLRHCXCu+vFhoQZ+9amJvkDb0CplAvQNw6fcYO
 e7QWNQhE51KAlXGDGUdW3umF1zs7GKQ4u00kfg7BayrS+VzOpMy1Y42
X-Developer-Key: i=bibek.patro@oss.qualcomm.com; a=ed25519;
 pk=DkrbE5dhskZJmBAKR5LygWRsAydEOSN+T0/YxNYxDLM=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX8YIadE1LTPqk
 xvsaQmfsMdTlEzgEkpTQIMbXa4XdwwPj0lOv/XEEKXT0NUYm88RXnggd8sJszBGF/n67gyRpKfi
 L1Xgfrg4RQHelD4Snz+EcpHoXRFQWvE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MSBTYWx0ZWRfX7t0JfJqwfsGV
 wqlXwztzOZTY1r2DPJlNEhFhs8RAAV0IChgZCq44HiHNQM/dBkDfcX2LWGJB5W0xdv+c4qd3MpF
 5wdUtu+HKk06EIAk8dQPCKJh2GavSUgA6INvaTpnBV8Yx88F0QreVcpKCjdYZPjsC4Tu/B/ypzl
 713m3+M909vItCeGpm97uvIhj2fltn3tpvxSjyYeQtVc9CryR8urxxpvvl9FXGyKirdO+j+VWiz
 X/XnUxw9u5EBBS6Cfs3LPJX6E1Bn+fIRU5Vuhelz+D00pqCIVU01ahYjB3Bu1kEd2I/YHlIOxSY
 SAATK+jqD+sW9YgnsM6uwZr/7hv2pcqP5s9wG0ZSE4B99RNrg4AIGkgZ0B7EQq6ivBHSIHU8TA4
 70S95LWSHukTNEL4SYphMH+PXyyOZZoToqcNNIvBiiijT30pGcZ0g9n4Gltxnsh46s6N8S8SfaG
 u95+MNLt6AiK6of4YDw==
X-Authority-Analysis: v=2.4 cv=fc44WEQF c=1 sm=1 tr=0 ts=6b0ee8f5 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=BzZyaU2VGnUrTJno3XcA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-ORIG-GUID: skrLZ6lmi_uPemSJKc8q_geqCUsqCDuc
X-Proofpoint-GUID: skrLZ6lmi_uPemSJKc8q_geqCUsqCDuc
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 adultscore=0
 suspectscore=0 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010061

On SAR2130P the Adreno SMMU GPU TCU is a separate hardware block with a
dedicated alm_gpu_tcu master port on GEM_NOC. Without an explicit
interconnect bandwidth vote, the GEM_NOC path to DDR can be left
unvoted during sleep/wakeup transitions, causing intermittent SMMU
register access failures.

Add the required interconnect to ensure reliable register access.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sar2130p.dtsi | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sar2130p.dtsi b/arch/arm64/boot/dts/qcom/sar2130p.dtsi
index cc4077005e66..950fb83f26db 100644
--- a/arch/arm64/boot/dts/qcom/sar2130p.dtsi
+++ b/arch/arm64/boot/dts/qcom/sar2130p.dtsi
@@ -1857,6 +1857,8 @@ adreno_smmu: iommu@3da0000 {
 				      "ahb";
 			power-domains = <&gpucc GPU_CX_GDSC>;
 			dma-coherent;
+			interconnects = <&gem_noc MASTER_GPU_TCU QCOM_ICC_TAG_ALWAYS
+					 &mc_virt SLAVE_EBI1 QCOM_ICC_TAG_ALWAYS>;
 		};
 
 		usb_1_hsphy: phy@88e3000 {

-- 
2.34.1

