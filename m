Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797985104;
	b=Xhj9lYD1ncJMzgfAlNj5W1+ZBQbrKHAqGhikVD/dy9mZLEYD+CNgQ+bG18GlOfv2t/0I
	 4tvyt7qF5+ZHP43KfJzFnI2zN/vLby8srHoYdkJIPybGu0uMIOveKeSzTjdXg9H9UbJjV
	 MF/JWJX1iCm6ScUiAvjbAwXn/z/nuOGXeIknV1dGx8HfPKBg3iXerGgkHmEiE5JjPpfCo
	 97+Me9TAuVbshfik2gOo4qgoM42IIt5vEyjC95bpsTr91KZlC/TmVIHBrBKjKDCXXp9zP
	 HFZ0MZpAs9ZDQjo9I3qDuAES+vBUBli8VBFO04MlJXk/zBKllwB17El76uPKVPbPH6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797985104;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Pyoizjp7LPgSsaaYpsJvE43XwCr6yS4T4YwC/Uq1aCY=;
	b=oYZs7LU5OOJJhyQ3mpeuA6oqaESUAyMErotEccwICV6RvIw1s0mwjoaDpjizTCLmt7NK
	 ZXkCFQkR9mudFr4+amg1xizNkXlBYI0bVFiU6kHl8ekdeHUnurk0xr+wtFVP6bNer8VFw
	 h1bu7AnTRzyLheFQ9DLsgBz+dE/9W85+LZYyP9OtOrqnxfyGinOpyYOSomkCCs0qFnBJW
	 Uy0h2q35VHHM0GU/vEGGNYbi+1oXyYzyMDudMtxvMtBS0/bjLPQDz9rSUcQW1grTLk7UP
	 MP1Om50CSpWgH3Sa6A+ncI0N8kmNkvDNXH/mVi6VE6Z7lb6eF1SLLaVuT1p5zWIn4rw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TZx8QhAe;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AxLJUpLl;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46348606A333
	for <iommu@lists.linux.dev>; Wed, 23 Dec 2026 00:18:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46348606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TZx8QhAe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AxLJUpLl
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMKZp9V2616752
	for <iommu@lists.linux.dev>; Wed, 23 Dec 2026 00:18:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Pyoizjp7LPgSsaaYpsJvE43XwCr6yS4T4YwC/Uq1aCY=; b=TZx8QhAeZW6AOK6D
	U0V/f2ffOvDq0kWRovxk6lRpnynBQHuMneW8RdlEygrGfdbdFLjTQOrhn2PkZeie
	FeGxkVT2DN0XzNSaU9o4LyrazDFVm5VgZZmv7uJq7W3PzZ31QKO3JvYS1P8ZV3cf
	EsptDMhuPcdekdTRmGqqiGMLV5qJFnrco8cpiHhIWgvHx6c7epSojHYcrph4udS/
	t2WZfofvPKvSFK621phycqdiP9X8zvQ1U6K4COzVx0obq1ejxLUI+CLHNwr4MLrP
	5sizjuw4RdCYvYMny++VLeQ5fibDXeVg7Gwnu19x1EWhmGJtqFyEfIIN1Xp/5Nyj
	VjXIFw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqtmqsyfm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Wed, 23 Dec 2026 00:18:22 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9308eafb465so79078585a.2
        for <iommu@lists.linux.dev>; Tue, 22 Dec 2026 16:18:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797985102; x=1798589902; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Pyoizjp7LPgSsaaYpsJvE43XwCr6yS4T4YwC/Uq1aCY=;
        b=AxLJUpLlonWhiJX5GpiP9s9y7KXe97Jn7PfVzmVHh2Zlu1Kw/HIDfN0d9HSLFBpUa4
         ksZD/d+l2JluWhMFr+bMLhT047JFcIZ+e1upomaqXLXNx0OsCryqJDnP8WN6UkojOj1y
         toannHvNU5RFqgBJKUnmoyD++MHlgVE7Zy2fN9+NCZXL8NCLEpXzvxFBMEFx77YW4a/Y
         0qv2R0AIw0ZoirVYxWz+jW8HpRv6BxjSJ/2x6SgZ5TDjxyvO0MCCH5O55XXIeyaBxGaM
         6BQYIcKppZcZvyWnDWIHOOjGNmq4VotR9F/3WtY2DTmkYjOfitbbsKz8/12olyexrMkM
         /+ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797985102; x=1798589902;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Pyoizjp7LPgSsaaYpsJvE43XwCr6yS4T4YwC/Uq1aCY=;
        b=LQN1WlWUCw3LdDlWsbqNasMOJIYtYg4dzDhjq7qttz0wHtzFx/S7+8U4o0dd/HWx3p
         pND38zcnkPqNoVICBnWZQ1mzwifhtK/y9okjmIrkr7mgvgJKWO3/mhJV87SNr4dsG31q
         +tTEm8+F/ieMpagKMsJm0cJmNyiWauTvfp8kLS4d0geuggFFUKf11FLja85Uqi8qt5sF
         CJWnlD8NGFPkiscbkKbDU+gs/seNG77AOLVvpH5SYDROJyHZATQS4FLiLEsXd+UI+1TH
         ULhBnvXnaZUmpX3ILzHqQvaomIq8UE9tkyv6Ty1jLut/ktPROHVkHNme8xd+mKCcGicm
         pc1A==
X-Gm-Message-State: AB4q+uF5mdy9Amv0HMkByr84uo+pxCG23yc5Fd3aT82Ztq91RbMlvsj8
	LxHVdERXJz+0UlwPJYJorckjCbJsjYfaBQM+xLRhRid57R12EnkSSME9t3WVzwA5qldsRSR5sZx
	DLbHDvkYcKNQCK16a+5mXsojdXScj46yUG+Zc16VsVPothii25j9nqMyxQA==
X-Gm-Gg: AZFdTZeey0qc/EjWcEKIVkN++9Q3umtPbdp2+SkNKmSx08sVdpXZXy8IMSuqrN1Tukq
	o0F7xa/aMUTosvFOLitelfahA9kshNApamR0SI8bsxkOJUA3SNenk28f6l5SL6sDdwW7fL9O0rI
	uQAvrowzSMCg5ANghxdyKDQ/5Mvl5VUPMtshrHUb0OxvZdKiWQ/8rJlC2lXiZMC3ZaRFJVq53LD
	kQAxCDQzv+CBzaQxkN/DCnx5wegQ+ep/cmqlHlAUSNgzhgsAlZdNTpnfSi3siUxa24v3wo3N0Rz
	8oQcCpI0KH5ibCKrLZUXD1VPszkLj5u2rDUz+YCMgVtgvOr+GEN1Kg7pZlR3gu5PGAW3tgnQpZD
	5KnP/Buxhvtpgk8sFm2yMwC1BvgvVwG4WTza6LCCQ79WpjC20CHoUcKgcW4eY2+b6QWxFYSv+F9
	zpDRzp88LaZPrzQWqbhOXLeRF32bBbH+zbjCof6rZ043sZG649w3jsbLgjHi6btFDXBUARWfnx
X-Received: by 2002:a05:620a:3189:b0:94c:a8dc:78b9 with SMTP id af79cd13be357-9562c8c45c9mr740562485a.74.1797985101589;
        Tue, 22 Dec 2026 16:18:21 -0800 (PST)
X-Received: by 2002:a05:620a:3189:b0:94c:a8dc:78b9 with SMTP id af79cd13be357-9562c8c45c9mr740555885a.74.1797985100959;
        Tue, 22 Dec 2026 16:18:20 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b65e1bdsm28488521fa.22.2026.12.22.16.18.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 16:18:19 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 23 Dec 2026 02:17:11 +0200
Subject: [PATCH v3 17/19] iommu/arm-smmu: add support for the MSM8974 GPU
 SMMU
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
Message-Id: <20261223-msm8974-iommu-upstream-v3-17-4a3c5e71e61f@oss.qualcomm.com>
References: <20261223-msm8974-iommu-upstream-v3-0-4a3c5e71e61f@oss.qualcomm.com>
In-Reply-To: <20261223-msm8974-iommu-upstream-v3-0-4a3c5e71e61f@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=8669;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=2AloHSYA5Vuz/HgeSTAjW+aDuriFVITZI5eh/d8KP+U=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrKxMGYD0rIFzLGpfqve2Nc4blv+jjxXiSjWhlR
 llUXg0aYEqJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaysTBgAKCRCLPIo+Aiko
 1ajYB/4yjxtlFaXOveU5tG53iVAoIjykedv7ckQKUXIWWrxGNX3XQCeBUv49X81h2vnv9+1Z6I6
 eXpRvnSzJ83jFC2X0LcYMY6s0RxZYZWRR+lUsAXPsbMj7Cxzo/j6kpt43BSxZ/53T9Cf3fy5/Qn
 QI9MBuHn+83Mk8F72OwIClzkAPE8zqpbNgZQutnRjUo2jIHR0xiEy508HaX+txS/+1FO42XkRCG
 tBSOAd3g6QOsaPmq75rT9QocnYBHYT3z76Y/W+Si2E9L/0I4R0m4jELvgH0duvc6NWk32kH4pA/
 xMo2O7P969n0mVsrw5SFKJ/NMyG8oDu/OHj7E7SsJB9zKmMq
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: C8OtLik6njZNzGeAI8vuz4nuTk0Ztm4L
X-Authority-Analysis: v=2.4 cv=S+NMU4sP c=1 sm=1 tr=0 ts=6b2b134e cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=Z6Qu8fas-1I9twiYDD0A:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: C8OtLik6njZNzGeAI8vuz4nuTk0Ztm4L
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfX/q0Ipt6K5Zix
 pkbpO5oRFWPMKT5tIpGxdbLWbzcsBizGdxvOOQycBfVi4ZvI47AgDcbhiM5mDzSI1UHgAkzkFCy
 iJqW6ewacw5H6wu/hbAY9x/S9a66hK4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDAwMCBTYWx0ZWRfXwJhFHel6qVbL
 /pusZP9rqqJgbpTWmEMoiabOQZWrLgmh1su1GYiFDM/krf/ku65WF6W5tcCsOkmpn7iBmDhV/C5
 ODggz+VOxgEpPhjnmafGRWeGpnQRIpJzIk8soEQL6jEicwS3PM9qT7lfKaVxD3soDvFCTXT0vLj
 PXLRaFz/C+tK80BmT0T1T+YxA0E0uVO94UCfvTe/oyv/8XyMRQH1zef7PAdWsBBl4tj4bLAMj4N
 +90S3Nom/GMPYl76fircJ3Z5prT8en+mDPhhztwMD8uuErhGIyK23SFwDGg7PAp2Zs8pQGfA1Tf
 IHnAGwAzCyCe8OMY/uCcW23u5XTwH1ta1Z37/79FqTBp27PKcFlFiFX0mIiYVEcOKnrv8BCCdKO
 zB6kdmp/qfn578/lsj4pMaHtf1/l4WD0pOhCrkg4awraeOGkXYQkC1nSAMCkuy8CUdRO4Ln6s8W
 LyRxRRK9Y8KZqdnQtEA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_07,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0
 suspectscore=0 phishscore=0 clxscore=1015 impostorscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230000

The GPU on MSM8974 has never been usable upstream because its SMMU
cannot be driven: unlike the display and video IOMMUs, it is not
managed by TZ at all, so qcom_iommu has no secure configuration to
restore, and nothing sets up its stream mapping. It is an SMMU v1
whose global register space the OS owns, so arm-smmu can drive it,
given a few implementation quirks:

- ID1.NUMPAGENDXB reports 4 global pages, but the context banks start
  32K into the region. The SMMU architecture places them right after
  the global space, so the hardware has 8 global pages and only the ID
  value is wrong: correct it when ID1 is read.
- sACR and sCR2 need to be cleared and the implementation-defined
  prefetch (BFB) registers programmed on every reset, with the values
  from the downstream kernel.
- Context faults are only signalled on context interrupt index 1.
- The table walker raises access flag faults even with the AF set in
  the descriptors, so SCTLR.AFE has to stay clear. This also rules out
  the LPAE format, where the access flag is always checked.

The short-descriptor format is what arm-smmu picks on non-LPAE
kernels, the only ones Krait can run, matching the downstream kernel,
which only used LPAE on the newer APQ8084 IP. Hide the LPAE format from
the core, so that a kernel without short-descriptor page tables fails
to attach rather than silently faulting on every access, and select
them for 32-bit ARM builds.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/arm/Kconfig                     |   1 +
 drivers/iommu/arm/arm-smmu/Makefile           |   2 +-
 drivers/iommu/arm/arm-smmu/arm-smmu-impl.c    |   4 +
 drivers/iommu/arm/arm-smmu/arm-smmu-qcom-v1.c | 147 ++++++++++++++++++++++++++
 drivers/iommu/arm/arm-smmu/arm-smmu.h         |   3 +
 5 files changed, 156 insertions(+), 1 deletion(-)

diff --git a/drivers/iommu/arm/Kconfig b/drivers/iommu/arm/Kconfig
index 97d230fcabf8..a6d91fc33ccc 100644
--- a/drivers/iommu/arm/Kconfig
+++ b/drivers/iommu/arm/Kconfig
@@ -54,6 +54,7 @@ config ARM_SMMU_QCOM
 	def_tristate y
 	depends on ARCH_QCOM
 	select QCOM_SCM
+	select IOMMU_IO_PGTABLE_ARMV7S if ARM
 	help
 	  When running on a Qualcomm platform that has the custom variant
 	  of the ARM SMMU, this needs to be built into the SMMU driver.
diff --git a/drivers/iommu/arm/arm-smmu/Makefile b/drivers/iommu/arm/arm-smmu/Makefile
index 2a5a95e8e3f9..07c85d036ca1 100644
--- a/drivers/iommu/arm/arm-smmu/Makefile
+++ b/drivers/iommu/arm/arm-smmu/Makefile
@@ -2,5 +2,5 @@
 obj-$(CONFIG_QCOM_IOMMU) += qcom_iommu.o
 obj-$(CONFIG_ARM_SMMU) += arm_smmu.o
 arm_smmu-objs += arm-smmu.o arm-smmu-impl.o arm-smmu-nvidia.o
-arm_smmu-$(CONFIG_ARM_SMMU_QCOM) += arm-smmu-qcom.o
+arm_smmu-$(CONFIG_ARM_SMMU_QCOM) += arm-smmu-qcom.o arm-smmu-qcom-v1.o
 arm_smmu-$(CONFIG_ARM_SMMU_QCOM_DEBUG) += arm-smmu-qcom-debug.o
diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu-impl.c b/drivers/iommu/arm/arm-smmu/arm-smmu-impl.c
index 4565a58bb213..4cfc18d0c2a6 100644
--- a/drivers/iommu/arm/arm-smmu/arm-smmu-impl.c
+++ b/drivers/iommu/arm/arm-smmu/arm-smmu-impl.c
@@ -220,6 +220,10 @@ struct arm_smmu_device *arm_smmu_impl_init(struct arm_smmu_device *smmu)
 	    of_device_is_compatible(np, "nvidia,tegra186-smmu"))
 		return nvidia_smmu_impl_init(smmu);
 
+	if (IS_ENABLED(CONFIG_ARM_SMMU_QCOM) &&
+	    of_device_is_compatible(np, "qcom,msm8974-gpu-smmu"))
+		return qcom_smmu_v1_impl_init(smmu);
+
 	if (IS_ENABLED(CONFIG_ARM_SMMU_QCOM))
 		smmu = qcom_smmu_impl_init(smmu);
 
diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom-v1.c b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom-v1.c
new file mode 100644
index 000000000000..02c2babf0dec
--- /dev/null
+++ b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom-v1.c
@@ -0,0 +1,147 @@
+// SPDX-License-Identifier: GPL-2.0-only
+/*
+ * Copyright (c) Qualcomm Technologies, Inc. and/or its subsidiaries.
+ */
+
+#include <linux/bitfield.h>
+#include <linux/device.h>
+#include <linux/log2.h>
+#include <linux/of.h>
+#include <linux/sizes.h>
+
+#include "arm-smmu.h"
+
+#define QSMMU_V1_IMPL_DEF	0x2000
+#define QSMMU_V1_CB_OFFSET	SZ_32K
+#define QSMMU_V1_IRPTNDX	1
+
+struct qsmmu_v1_bfb {
+	u16 offset;
+	u32 value;
+};
+
+struct qsmmu_v1_data {
+	const struct qsmmu_v1_bfb *bfb;
+	unsigned int num_bfb;
+};
+
+struct qsmmu_v1_device {
+	struct arm_smmu_device smmu;
+	const struct qsmmu_v1_data *data;
+};
+
+static const struct qsmmu_v1_bfb msm8974_gpu_bfb[] = {
+	{ 0x04c, 0x00000003 },
+	{ 0x050, 0x00000000 },
+	{ 0x514, 0x00000004 },
+	{ 0x540, 0x00000010 },
+	{ 0x56c, 0x00000000 },
+	{ 0x0ac, 0x00000000 },
+	{ 0x15c, 0x00000000 },
+	{ 0x20c, 0x00000020 },
+	{ 0x314, 0x00000000 },
+	{ 0x394, 0x00000001 },
+	{ 0x414, 0x00000081 },
+	{ 0x008, 0x00000000 },
+};
+
+static const struct qsmmu_v1_data msm8974_gpu_data = {
+	.bfb = msm8974_gpu_bfb,
+	.num_bfb = ARRAY_SIZE(msm8974_gpu_bfb),
+};
+
+static const struct of_device_id qsmmu_v1_of_match[] = {
+	{ .compatible = "qcom,msm8974-gpu-smmu", .data = &msm8974_gpu_data },
+	{ }
+};
+
+static struct qsmmu_v1_device *to_qsmmu_v1(struct arm_smmu_device *smmu)
+{
+	return container_of(smmu, struct qsmmu_v1_device, smmu);
+}
+
+static u32 qsmmu_v1_read_reg(struct arm_smmu_device *smmu, int page,
+			     int offset)
+{
+	u32 val = readl_relaxed(arm_smmu_page(smmu, page) + offset);
+
+	/* ID1 claims a 16K global space, but the context banks start at 32K */
+	if (page == ARM_SMMU_GR0 && offset == ARM_SMMU_GR0_ID1)
+		val = u32_replace_bits(val, ilog2(QSMMU_V1_CB_OFFSET / SZ_4K) - 1,
+				       ARM_SMMU_ID1_NUMPAGENDXB);
+
+	return val;
+}
+
+static int qsmmu_v1_cfg_probe(struct arm_smmu_device *smmu)
+{
+	/* The walker cannot use LPAE tables, see qsmmu_v1_write_sctlr() */
+	smmu->features &= ~ARM_SMMU_FEAT_FMT_AARCH32_L;
+
+	return 0;
+}
+
+static int qsmmu_v1_reset(struct arm_smmu_device *smmu)
+{
+	const struct qsmmu_v1_data *data = to_qsmmu_v1(smmu)->data;
+	unsigned int i;
+
+	arm_smmu_gr0_write(smmu, ARM_SMMU_GR0_sACR, 0);
+	arm_smmu_gr0_write(smmu, ARM_SMMU_GR0_sCR2, 0);
+
+	for (i = 0; i < data->num_bfb; i++)
+		arm_smmu_gr0_write(smmu, QSMMU_V1_IMPL_DEF + data->bfb[i].offset,
+				   data->bfb[i].value);
+
+	return 0;
+}
+
+static int qsmmu_v1_init_context(struct arm_smmu_domain *smmu_domain,
+				 struct io_pgtable_cfg *pgtbl_cfg,
+				 struct device *dev)
+{
+	struct arm_smmu_device *smmu = smmu_domain->smmu;
+
+	if (smmu->num_context_irqs <= QSMMU_V1_IRPTNDX)
+		return -EINVAL;
+
+	smmu_domain->cfg.irptndx = QSMMU_V1_IRPTNDX;
+
+	return 0;
+}
+
+static void qsmmu_v1_write_sctlr(struct arm_smmu_device *smmu, int idx,
+				 u32 reg)
+{
+	/* The walker faults on the access flag even when it is set */
+	arm_smmu_cb_write(smmu, idx, ARM_SMMU_CB_SCTLR,
+			  reg & ~ARM_SMMU_SCTLR_AFE);
+}
+
+static const struct arm_smmu_impl qsmmu_v1_impl = {
+	.read_reg = qsmmu_v1_read_reg,
+	.cfg_probe = qsmmu_v1_cfg_probe,
+	.reset = qsmmu_v1_reset,
+	.init_context = qsmmu_v1_init_context,
+	.write_sctlr = qsmmu_v1_write_sctlr,
+};
+
+struct arm_smmu_device *qcom_smmu_v1_impl_init(struct arm_smmu_device *smmu)
+{
+	const struct of_device_id *match;
+	struct qsmmu_v1_device *qsmmu;
+
+	match = of_match_node(qsmmu_v1_of_match, smmu->dev->of_node);
+	if (!match)
+		return ERR_PTR(-ENODEV);
+
+	qsmmu = devm_krealloc(smmu->dev, smmu, sizeof(*qsmmu),
+			      GFP_KERNEL | __GFP_ZERO);
+	if (!qsmmu)
+		return ERR_PTR(-ENOMEM);
+
+	qsmmu->smmu.impl = &qsmmu_v1_impl;
+	qsmmu->data = match->data;
+
+	return &qsmmu->smmu;
+}
diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu.h b/drivers/iommu/arm/arm-smmu/arm-smmu.h
index b9d0cbb94b63..fb97594acb37 100644
--- a/drivers/iommu/arm/arm-smmu/arm-smmu.h
+++ b/drivers/iommu/arm/arm-smmu/arm-smmu.h
@@ -38,6 +38,8 @@
 #define ARM_SMMU_sCR0_GFRE		BIT(1)
 #define ARM_SMMU_sCR0_CLIENTPD		BIT(0)
 
+#define ARM_SMMU_GR0_sCR2		0x8
+
 /* Auxiliary Configuration register */
 #define ARM_SMMU_GR0_sACR		0x10
 
@@ -542,6 +544,7 @@ static inline void arm_smmu_writeq(struct arm_smmu_device *smmu, int page,
 struct arm_smmu_device *arm_smmu_impl_init(struct arm_smmu_device *smmu);
 struct arm_smmu_device *nvidia_smmu_impl_init(struct arm_smmu_device *smmu);
 struct arm_smmu_device *qcom_smmu_impl_init(struct arm_smmu_device *smmu);
+struct arm_smmu_device *qcom_smmu_v1_impl_init(struct arm_smmu_device *smmu);
 
 int __init arm_smmu_impl_module_init(void);
 void __exit arm_smmu_impl_module_exit(void);

-- 
2.47.3

