Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798360308;
	b=Z6zlbjbRPcL7m6eywtlm9Uq/mBfZ58PEXuTo4cCeu20V2zxcgmGeZxtGnZQDsBGDHo4N
	 hc331CBR89uaq5THBhtRsvLituyGkqOWexAzxOYoX25IMRU+gtYxlBBtOOTIFt7b4+2s2
	 FZ5im1n83vXSokuFiEo5N85DlrOxCLwRmGMASnSVl59gHgjnRzLs3FrYG6/JKy/SvcLeE
	 Mz2CK+66UXNnWgRXpB9bG4sNzJnFM54C7QJUOo6fqMr+VEQg06UH6YxYAG/6urd7JY9nA
	 FGne/74iSYePpJPRGhfbO4fIHVQvOoCCL0Z+OO5Xnf8hOW1IgkxGwpJOTe31kb+K68A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798360308;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Yg7nZn5lX6PelGqIIpVS4PcUM3uvh4toXrHue4tbvnE=;
	b=R2T6clJoVZc+8nirOVPbPszBoG2VX4e0GxI3zvEzC7P/vbv1kBwMLvS4o6jpRGkFQIwj
	 J0TipgFeROzn4CCSsuvci8dc1nmQO/mfeaxBwGAMY/rm7J++rLWDsjZtHiIpGB0BHXRQE
	 w+uXJ+Fhrzqv5wJLA8CD+zkEwonYVgNRdDI+1TkU/OK7+BcaXSAZGcwsmmPV+xamh4mpc
	 nrM9QI/EBTA+b23/TM3GQ6tR4eGxTC2Su0WROZjG7cEHslvx4d7T0BpfdWdq+eaUAsU9D
	 AWcMA4AAdVf3+gQ1twI7Im6B0MTh8DyYLvvgcp44clqYpqOwCa1UfoyfGT4xuz+fzGQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gY4avGlV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kNe17HPt;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70988606A336
	for <iommu@lists.linux.dev>; Sun, 27 Dec 2026 08:31:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 70988606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gY4avGlV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kNe17HPt
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BR7vD7C218204
	for <iommu@lists.linux.dev>; Sun, 27 Dec 2026 08:31:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Yg7nZn5lX6PelGqIIpVS4PcUM3uvh4toXrHue4tbvnE=; b=gY4avGlVamyRAL+7
	L+J7dHEKBGeU1uIxnoano7km2wabhgSG+JdE5u5C3kWJNvqPRa3DFQLCCqx1uNws
	6mTitlksqeUOfXu17jzL3H41983MfZp96riu8RfvO+tW5AEjo9UgmFEsWtwYXNhW
	oHnw2bdqAvFUX5SrnIygXBlhna/M2Ntg9Vv3fnB1az7j2ezLfKxBUq8i1jI8F7bR
	dOGX/F2IAE7uvGlZKnLVtwJJY1P2FUqGYzmLxwn5vIWlOTBSwMxUh6J4TcDMI/aB
	JBaxWPXwFoQknkRXNM/CIp2nmrZj/E5gsPoIvnizr/BUvKiE0j7LbaplhJMSUZUS
	2f0keA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt4hrj92p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Sun, 27 Dec 2026 08:31:47 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-954738da39bso491393285a.0
        for <iommu@lists.linux.dev>; Sun, 27 Dec 2026 00:31:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798360307; x=1798965107; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Yg7nZn5lX6PelGqIIpVS4PcUM3uvh4toXrHue4tbvnE=;
        b=kNe17HPtCK20m1fsgwWMgUrWXRr1j7NAIsxnw0sDmL2Y8+IFdZDehlc47tX3Ygz6Ng
         t1pOWWMG6n3fZRq4Hv/swiV11Q0NP095UKvMwwOPOxWyFL0y2l4DfORwTVpO9hnG7+u1
         5ihWh01C3ZZ5byCT3W5rBu5Zs2uu3Heie8Jfabyvd+3htClW19AOsYvZTLXss8ZU3tz1
         GOTvMdY8smQySX5GHkpWNepBGClhSDyIVNtlS6dXCMbXpmJkmD1x04O1NCwO4KHommYG
         y5QQL48wK7qzXWRNFXX4rWYEWZr1u5xhtt69nY6adlHrJjVxXSso1LOI3SxoX3LDTwsW
         XxHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798360307; x=1798965107;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Yg7nZn5lX6PelGqIIpVS4PcUM3uvh4toXrHue4tbvnE=;
        b=kSItqG0fGU4bj5bBx1IQDZ6eMd7UyWpy1PFle+hMQ7HIWLTRz9iqRsZXpLsssdxsTa
         pZO3t6ZHsEshECitDKL5wiRQxOsH6Ob+OzkYCSO5cC8R5Xe2H3RU/P1EdCsbe/Mr+2wU
         dTsxXjmycHTbrmNrP+B7f01EudTc3s6esSHyAD2ZPqCq5WVkx9VMCet2HeaWXcWEKaFa
         G4nM6BFasa/gou+vxN9Xs7H8E1lmOSv/v9S9eZGoG2kGVmM/2e+MYbUPRYE9jj3e00rG
         VyWTY1H29lRgt7XA3VSLVsY+9rqlbnxCmM04mfFDfcw8jS7QXtJKLGWZ7jZnqEt8WeT1
         aU1w==
X-Forwarded-Encrypted: i=1; AL+hErHeDNkNtytd4go7oGL9lSyIGvAsuitwlekchCEpPno+8krHiYlTH1pf4evGDTj5k6cAiDrDjg==@lists.linux.dev
X-Gm-Message-State: AB4q+uG54utEBAzA3kKnnU35Nmkn1PWcNFRGW9lwQSU1wDvL5wEMWXtq
	7j0hISvBew8hBIodVh+3BHeCN5R0tSXLtBpsMLyd2zEEH6+nMiEDPCPEvQSLbK+BPGv1YCNcB6q
	3BkG9IgwIg9VjXgsTksbKuYOq6fa4dFPs/ti1PbUE9Yr61vmZ4Imd1p4I02an6WNTG2pm
X-Gm-Gg: AZFdTZfiYj45F8UGMIS96vNTL2kjhZaZPaE4W8a8Hf+MS3ODsCTAl8w6B22/FzlV1XX
	A8+RnUUaeEpTfRs/DFU2fc4n7NtE9PhD/xYmgO2jaGxDEwN+bO0OfpoPrZP1pMjFIG9U1YIWtgI
	AtS8Eiz7RaI21RBaf9dqqLywmGgSXgFMmgCvDbG345iwjv4saH+eYMrVdCMa53zwJDgzVFWOGZb
	xt+zQAM0nS8lllgPkcV4QvNb/RwU3jlAXTosHGZS1NAJdkWicXDD54VBnJvX38El4xKrnTkY7lZ
	f2ivbVwaWRKr3tPgbSV8ffGH/B4KVjxPbbr9JbyC4tSFwu1rH2FRigo/zb7rXg5aorHL/o7/PjO
	0C8Bp+IwCoX30IUnRHos6Je4rdxqLPWFENwXuilXH0J/4EAv/W4BYwEc6CHwgctndP9wtkMWViE
	l5I6gu00HhTcZAmS4GJUE8rFp6TnsFDqeatk0HWS7rrd6Hh3IOFaJ/OhitSNNiACIQqJX+10IP
X-Received: by 2002:a05:620a:5405:20b0:955:ead8:32d0 with SMTP id af79cd13be357-9562983ded4mr2095072185a.1.1798360306613;
        Sun, 27 Dec 2026 00:31:46 -0800 (PST)
X-Received: by 2002:a05:620a:5405:20b0:955:ead8:32d0 with SMTP id af79cd13be357-9562983ded4mr2095069685a.1.1798360306117;
        Sun, 27 Dec 2026 00:31:46 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c7ea2cdb19sm10231521fa.23.2026.12.27.00.31.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 00:31:44 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 27 Dec 2026 10:31:20 +0200
Subject: [PATCH v3 2/5] arm64: dts: qcom: sdm845: Describe the SLPI fastrpc
 compute banks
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
Message-Id: <20261227-sdm845-slpi-v3-2-7c8e1e575302@oss.qualcomm.com>
References: <20261227-sdm845-slpi-v3-0-7c8e1e575302@oss.qualcomm.com>
In-Reply-To: <20261227-sdm845-slpi-v3-0-7c8e1e575302@oss.qualcomm.com>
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
        devicetree@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2574;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=YWgcI0nghwSxkPGO/3G40g1FH3XJ13FMFoGL9/Qtujw=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMMzes1BK6t4dXYOXZmNE2rz5E3NwEMCV4fhP3
 efVHfJHQ/eJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazDM3gAKCRCLPIo+Aiko
 1dWhCACF53fWqTAFoU7+EyCuDBAFIq0aMVn0kuSZPaOqvIikEI22tVAN/NWdffw1uYoCBtTOrAn
 1F2oK75I2JSftbCuF7eGkWakry9YyW4WQGFLO1Q7TLJ2UsNZkQynFRj7tX4y9IGsH9CkR6j8/Se
 sLLffVNnSU/GSMrduEseUIC3QHAb2S4VVluFf0sxbyeVV0Em8YhGpgkxh1pnqTavOyQfK0etI4N
 23JrfM8Y+rsxIR1lM2nz3TZnrj6XDkWw57MjRnjT5cKVSY7lzl5QBD0CSp0KRHsxv3/E6D6O1YO
 JeAfqjIwemEnVb0u6liZZw5CLOV6Zmpy2JmrToOa4gMD68PI
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=OfoNnRTY c=1 sm=1 tr=0 ts=6b30ccf3 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=JfUZoNbBAleZG-fsya8A:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: -UdkR_iQt_WN5tpoZuAGI_YztFMckr4a
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDAzMyBTYWx0ZWRfX6aVIae40+df8
 SYcIDQp+Rwmsdai+umpjoWIMT0hL9yAFj5U9GmdxbZXkqEKdaA6biTA4OylZsFEBM/tNf6X9UVK
 d+YGg4CFmUv8wNttYGL8WDRh4GDXq28=
X-Proofpoint-ORIG-GUID: -UdkR_iQt_WN5tpoZuAGI_YztFMckr4a
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDAzMyBTYWx0ZWRfX0N8osWylCD0K
 TU+j3A2zGsevQSJQl3FQsk5fY6JDVUBDJvdrF7ZlvndhRs3vtEhoHsdz8ZDYsuH4rgQl6ceCgTy
 b6xFw3rtXk3sSrCMW+LBLqR3wUh78Q2BAnZ/Aw8h6MWh021cjfFzQ9NjbFjxnWhDW2trqEAnVFk
 LTCI3YGLtBDazfrvUfFPdgCeR1vuBH+5IyMmvyeqefRQnYPL1ZuJy6h5L20eVHeObsFtKThKvHC
 GdWMqOpGtm5gu8mii2C+owm3JrzQxAKDD+mwWWHImD7jMUYgGZbHZBJcuX3euMeKA2IU740lR7n
 6ZbT9dLr0iDbs1iAu5DSlXiDmrxgesZe27hPVGuvm4GAxE51GDmuhPA2BzTnr1RTSeGNYTEmLo0
 yz1Xt/ohxpTsGmgtHdcY7EIgk5eyZ3hiRuOz3IK01vlRWg+flFmjrGYKUA+gU49JAeomJMVUCJc
 z6LdUcM+QXqpIefMkaw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 impostorscore=0 spamscore=0 adultscore=0
 malwarescore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270033

The SLPI fastrpc node has a single compute bank with session ID 0 and
no iommus, so its sessions go out on the SLPI's default stream 0x7a0.
That stream is owned by the hypervisor and only reaches memory assigned
to SSC_Q6: any buffer outside the fastrpc reserved pool is a fatal SMMU
fault that resets the SoC.

The SLPI has compute banks on streams 0x7a1-0x7a3, selected by session
IDs 1-3, the same layout as later SoCs. Describe them instead.

The fastrpc driver uses the reserved pool only for session 0, so drop
it together with the VMIDs it was shared with, instead of handing 16 MiB
to the remote VMs for nothing.

This depends on the SMMU driver offsetting the SLPI stream IOVAs.

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
Depends on patch 1 ("iommu/arm-smmu-qcom: Offset the SLPI IOVAs on
SDM845 and SM8150"). Please merge this only after it has landed.
---
 arch/arm64/boot/dts/qcom/sdm845.dtsi | 28 +++++++++++++++-------------
 1 file changed, 15 insertions(+), 13 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/sdm845.dtsi b/arch/arm64/boot/dts/qcom/sdm845.dtsi
index c69fe753fabe..564211174bfd 100644
--- a/arch/arm64/boot/dts/qcom/sdm845.dtsi
+++ b/arch/arm64/boot/dts/qcom/sdm845.dtsi
@@ -898,14 +898,6 @@ mdata_mem: mpss-metadata {
 			size = <0 0x4000>;
 			no-map;
 		};
-
-		fastrpc_mem: fastrpc {
-			compatible = "shared-dma-pool";
-			alloc-ranges = <0x0 0x00000000 0x0 0xffffffff>;
-			alignment = <0x0 0x400000>;
-			size = <0x0 0x1000000>;
-			reusable;
-		};
 	};
 
 	adsp_pas: remoteproc-adsp {
@@ -3519,15 +3511,25 @@ fastrpc {
 					qcom,glink-channels = "fastrpcglink-apps-dsp";
 					label = "sdsp";
 					qcom,non-secure-domain;
-					qcom,vmids = <QCOM_SCM_VMID_HLOS QCOM_SCM_VMID_MSS_MSA
-						      QCOM_SCM_VMID_SSC_Q6 QCOM_SCM_VMID_ADSP_Q6>;
-					memory-region = <&fastrpc_mem>;
 					#address-cells = <1>;
 					#size-cells = <0>;
 
-					compute-cb@0 {
+					compute-cb@1 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <0>;
+						reg = <1>;
+						iommus = <&apps_smmu 0x7a1 0x0>;
+					};
+
+					compute-cb@2 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <2>;
+						iommus = <&apps_smmu 0x7a2 0x0>;
+					};
+
+					compute-cb@3 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <3>;
+						iommus = <&apps_smmu 0x7a3 0x0>;
 					};
 				};
 			};

-- 
2.47.3

