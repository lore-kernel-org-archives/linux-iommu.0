Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798611447;
	b=rSWBV4djEGZ2s4q/cDkUCfN6r9QgskV2aa6dg1s4vxCWCVMBoqi6i8M3mW1HBbc6t15N
	 9lJjXeOf+sw4afhihSwswRKVh8RMEDfp8+QIfVurLKp5QRK2t99jamJOWLTtF4Oybnk2P
	 LHWFKv/37bPXixOkSJmwXzPlr+Sv+MQ8AyGo4x4b+M2FRW8xcBjFPDwlsF30DROmmYdDb
	 uDmF9UA8CcFv6lJZfvQ7dV1yzcl1MSuOfnX1wZu2YO1wtBqyJl0tw7f6sg05E0+YISgzP
	 eXF6ULUDmVhUsBG3cUSrqbQx54GYXXzCsUCCWAV+cfaja4D7v6s2bl1zblnzRpQUYBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798611447;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=kOvdMhQdjW6iLr8XO+vPlkK8uAeMqm1mZa4RwTfQCY0=;
	b=C6mMjEG/BEFQpNQ/uxzfqYvPPPvwFE1qujkpKCj9K6UL/ixSDQd+v93bZ3uxU+KucGjm
	 ivopm3zQ1RUEvCd/IW+xz/hCMjQpsgFgTYGVBEc9DbQf6nEwmMHm9iSSU32QqTql/0vw4
	 9ATMDpdSKbXs5VGovxcxqgaO9GjFTvxfmHbrGU+rGd4ALr48ravHc3I3kCuXvLVL1WS7K
	 3DOShQz78a9c06n4b5kT33PwNqPtPrmI9OowSPZHGx0QDcC4IFVM6siObZfuHhU67ZIvL
	 QsDLq59lcRUYMb0Ww9p+oVdlL9I87xCecv5WeOZoP1oy8vgCZwDHGg6rVxxfjdJ0HgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LJEjqVGs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ds56Wx27;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C0FB606A682
	for <iommu@lists.linux.dev>; Wed, 30 Dec 2026 06:17:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C0FB606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LJEjqVGs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ds56Wx27
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BU4rbcK737160
	for <iommu@lists.linux.dev>; Wed, 30 Dec 2026 06:17:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	kOvdMhQdjW6iLr8XO+vPlkK8uAeMqm1mZa4RwTfQCY0=; b=LJEjqVGs9GctZwDZ
	VNrUef7g2oqW2WFEEofaF2Qp1FCwoJxb5hREqGSzoO7iV03QfZxSHbhiopAbXADT
	AZF1oKnh5pDEea/r1/QRvRsM7W+2x9nbfwc3oiTSouqB0fygqMvWiL0s2mzpcaGK
	1+5lsJ1Bm6fihGss2STD4WGW7EH9LnTpSCzXq6n6fso11/dEzQWd8JZoMFEXnNc2
	bvrGVVv1XEUUNYa2hnHrZBb3zGBT51J38EOWTGGtqkHAhPJTiTQralcrt7HD8OLI
	jK9k2Ec7SG4XfPyQBA6UKYNK7nCsk0pESFzJJmkuzPxricDpMFSrvF7vutqAUQ44
	hUgzsQ==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvuayr84g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Wed, 30 Dec 2026 06:17:26 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3bc1569e8fbso4328163a91.2
        for <iommu@lists.linux.dev>; Tue, 29 Dec 2026 22:17:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798611446; x=1799216246; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kOvdMhQdjW6iLr8XO+vPlkK8uAeMqm1mZa4RwTfQCY0=;
        b=Ds56Wx27z1AYayMqlqNyYW8y9hvi2deT7uVlrabaYC9dh4QkfZAGyGqbdbSNkXTt9e
         r4bLHHUA7C9HFzGGQ7+761GOQyMLlpzNmBVNxn4xixQRXZbMairrXxNiVoy5kYGK/mB/
         Fyhpxtj9gvq2/cWWHKkn54VlONR3K/xQnJZcgc8u/DEarnTqrCwF+b5Ob5cWLRhHng2T
         A1xAwvurk10e1ObL8FHlXk5TKIWLmsX1DSeJqLo4px8x5lH03rEudR0ibHQ4Sfm+gEbp
         zt274i/W7cYI89V2xuruXGsm5rvt3bSrkQ1l076fH/KqeWefpgCNKF6U28iUhAHuQDpX
         eONg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798611446; x=1799216246;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kOvdMhQdjW6iLr8XO+vPlkK8uAeMqm1mZa4RwTfQCY0=;
        b=rtXPzyuO/SpMeMHTNq0Us7AXP6wi41kcv+SxGhE7Q9bOVZSWREVVvhWTzYh5CrP7dd
         /S0y83VuVRs09TTfrwsf3k2tJcQY9/ey35YJ/43qHGPhqdRpTPT1SOb1QcP87lPYB/Q5
         fW+KUCMnT3HtMntDLeptQx3vm5hcSso9L5oKk6YAWm4ku+wUQtIhiW+OniDI/oO1YPz+
         HAutY3IH8CSO7mC96Pd8EMa7VVxndIGKZZ/mWOYwSGIGDFMqC/E+qS1kXwPVPLqNqyc1
         AxGBkLrIaeArOMdfGyW4vg0t/HoY3UcQF25aGPuyg8F7eGmhZ8CwfhelWFckVsUU5J7e
         ghsA==
X-Forwarded-Encrypted: i=1; AL+hErH2XLSEQdA7JfacFiWrrLXM8VnXHmXDqQolbOhSnD73tlL8cwDtziW8TnI7onunH5UegnZ+Yw==@lists.linux.dev
X-Gm-Message-State: AB4q+uF4l+GnBJAXbW8hWdMa2nxXQtj6S5y+hCdNEJQ/Jv2ZtodnM1OU
	Zcpd8AWMZV3lzmDVDpw+WCvJk7UPgmm9IIzdQ1Ff6iTb/0kMNGSLEQYQzxxloN9v/o78yO5zJJ9
	Yl5WEBy2lKY6fQIT7Hyq3EGTM5PrlSSFF6qQdugiHDXqoKfUVv88JVr4/0g==
X-Gm-Gg: AZFdTZdw/swSEf4YhITjZtNYz9RWtkc4WkApvRAMwVT/jQSQTT03ZUvdrn/uh0Cmk1N
	zUPt4qEUheRLGpqkxGy+FplZvAE52vBcCmuivTt4ofA46lDvfmvlQ4wynAsFFjw9p6q2kcgGaTg
	4xD7J/EZ+kcbwMIEUKEdc/3guFD1gXvleOrtc83HzIfYQhx2f6B5zIwNawAUUnxi8/DIqo7QuN/
	16gTnRuk07qTa+nFvDD+qm+Zu4jHyVAGdsGNljGXu2TszAupzDSqQcAx10iQX/pZwhTLLfPrfhv
	o+cSwmsWQkKL6YTWquwJXo3jPu1kgSpIR1pqBDfm/kMwpKGGs70PAtFWwEYoviHz/5GZ1gc78vY
	FzD2PX61t8/ZjFWCBToD5MwC1lrUK3/mu7CXwqDaoSWz62ntYy3S6BYlplE7CiLYBvwHNYysTyg
	qYv9EMlh+ey4vl1JpDDOg=
X-Received: by 2002:a17:90b:3811:b0:3bb:72b1:2444 with SMTP id 98e67ed59e1d1-3bbbbbce227mr17324720a91.62.1798611445468;
        Tue, 29 Dec 2026 22:17:25 -0800 (PST)
X-Received: by 2002:a17:90b:3811:b0:3bb:72b1:2444 with SMTP id 98e67ed59e1d1-3bbbbbce227mr17324699a91.62.1798611444913;
        Tue, 29 Dec 2026 22:17:24 -0800 (PST)
Received: from hu-jshekhar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm53063060a91.8.2026.12.29.22.17.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 22:17:24 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Date: Wed, 30 Dec 2026 11:42:59 +0530
Subject: [PATCH v5 25/25] arm64: dts: qcom: hawi: Add DCP support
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
Message-Id: <20261230-jshekhar-dcp-v4-v5-25-a036104d5bbf@oss.qualcomm.com>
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
        iommu@lists.linux.dev
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798611161; l=5296;
 i=jayant.shekhar@oss.qualcomm.com; s=20260925; h=from:subject:message-id;
 bh=bxX2LyCkrju7hO2kEXAi/KJWjdup1kEpeBq4i4b9yNU=;
 b=98IwEEnNAS8LTxoA6ykmJ2Y5A+eNP1vgN1gIwVNtShN4DtnCQR4DjgYtf8aNf20XDjgCuQPbq
 piHATAz2PmIA/fsB4RoNcQCb1aZBhIM55bKc17ha8IarOZAWnvy53MO
X-Developer-Key: i=jayant.shekhar@oss.qualcomm.com; a=ed25519;
 pk=saYTwtCCpug4b0Hz0jHFoATgDtdhFVicwMzDJo2z5ZE=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfX5xHe21WtNAKt
 4i9oVDymjQK5bVisw3WwkBXsdd7IHeLdLDv/9IGbkGDc5FlymhZJ1I7FpjCgiR/CEFemGMEioMk
 O0v2sJ9FOCo3Z50Ps4bG982l+uXwbrc=
X-Authority-Analysis: v=2.4 cv=cMx1IVeN c=1 sm=1 tr=0 ts=6b34a1f6 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=cp69EZODLtjo7xmYzNYA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-GUID: u1zd6MQUXCVAuBr3WkA4BAMX8N8aksZQ
X-Proofpoint-ORIG-GUID: u1zd6MQUXCVAuBr3WkA4BAMX8N8aksZQ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyNCBTYWx0ZWRfX6SLL2qRA5fh8
 FImfPXkUvso7+rvxt+SMpHfi61q1sNs0DvlyErYvSi4ow1AcHSI4JI7GBPyGt6SbIK0fXGs770R
 RQaR9ooPJkoQHi7pt1ZXrrzhT7BH6cqlO0fBhdg+1hyrSNpYH+kzpWkvPho0WSkdKJxSutOkf8w
 QZ/YTM4K/+I0slVFm2BW48W+Tb6HRJOKe8xu6pYKrRO8HAFnlONfvTP/MKZ9o/v6mihorKvkDNV
 Bm51bVCIoXUp98ATyOkTqdTt7jdZEA+UdjzMm3ysTQrkK9bni0L6CpvvNM35OSmFWXs96+amoBO
 QO71ZXi+AoHo5wa14TqeCiSYaKIv/bEIGLMPckw3ZSCCWulb8Olk8K2W7kBbk2BVgjnH91kCMg0
 BShKXwXdMOnFY49m60ntrYwwbmOr8rmvLAKnoJqBz1uWpG3zAmaWv8OX1CExeFCmytDy9XMBgzk
 0eOyhB/8eMqrto6xqiQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_06,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 priorityscore=1501 clxscore=1015 adultscore=0
 malwarescore=0 phishscore=0 lowpriorityscore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300024

Hawi display hardware is owned by DCP firmware, so the platform device tree
must describe the Qualcomm transport wrapper, firmware display subsystem,
power-notify channel, IOMMU contexts, and display graph used by the MSM DRM
driver.

Describe the Qualcomm DCP transport and its VirtIO-MMIO child,
the IPCC power-notify channel, IOMMU assignments, firmware-visible IOVA
range, and DSI display endpoints on Hawi. Enable the DCP display device on
the Hawi MTP platform.

Signed-off-by: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/hawi-mtp.dts | 108 ++++++++++++++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/hawi.dtsi    |  52 ++++++++++++++++
 2 files changed, 160 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/hawi-mtp.dts b/arch/arm64/boot/dts/qcom/hawi-mtp.dts
index c38e5fab7a2c..50484d006db6 100644
--- a/arch/arm64/boot/dts/qcom/hawi-mtp.dts
+++ b/arch/arm64/boot/dts/qcom/hawi-mtp.dts
@@ -34,6 +34,18 @@ chosen {
 		stdout-path = "serial0:115200n8";
 	};
 
+	display_panel_vdd: regulator-display-panel-vdd {
+		compatible = "regulator-fixed";
+		regulator-name = "display-panel-vdd";
+		regulator-min-microvolt = <1100000>;
+		regulator-max-microvolt = <1100000>;
+		gpio = <&pmd8028_e1_gpios 2 GPIO_ACTIVE_HIGH>;
+		enable-active-high;
+		regulator-boot-on;
+		pinctrl-0 = <&sde_disp0_vdd_active>;
+		pinctrl-names = "default";
+	};
+
 	clocks {
 		bi_tcxo_ao_div2: bi-tcxo-ao-div2-clk {
 			compatible = "fixed-factor-clock";
@@ -995,3 +1007,99 @@ &usb_dp_qmpphy {
 &usb_dp_qmpphy_out {
 	remote-endpoint = <&pmic_glink_ss_in>;
 };
+
+&dcp_dsi0 {
+	panel@0 {
+		compatible = "novatek,nt37801";
+		reg = <0>;
+
+		pinctrl-0 = <&sde_te_active &sde_esync0_suspend
+			     &sde_mdp_vsync_p_1p2_active &sde_mdp_vsync_p_1p8_active
+			     &sde_disp0_rst_1p2_active &sde_disp0_rst_1p8_active>;
+		pinctrl-1 = <&sde_te_active &sde_esync0_suspend
+			     &sde_mdp_vsync_p_1p2_active &sde_mdp_vsync_p_1p8_active
+			     &sde_disp0_rst_1p2_active &sde_disp0_rst_1p8_active>;
+		pinctrl-names = "default", "sleep";
+
+		vddio-supply = <&vreg_l12b_1p8>;
+		vci-supply = <&vreg_l13b_3p0>;
+		vdd-supply = <&display_panel_vdd>;
+
+		reset-gpios = <&tlmm 210 GPIO_ACTIVE_LOW>;
+
+		port {
+			panel_dcp_in: endpoint {
+				remote-endpoint = <&dcp_intf1_out>;
+			};
+		};
+	};
+};
+
+&dcp_intf1_out {
+	remote-endpoint = <&panel_dcp_in>;
+};
+
+&pmd8028_e1_gpios {
+	sde_disp0_vdd_active: sde_disp0_vdd_active {
+		pins = "gpio2";
+		function = "normal";
+		input-disable;
+		output-enable;
+		bias-disable;
+		power-source = <2>;
+		qcom,drive-strength = <2>;
+	};
+};
+
+&pmh0110_d_e0_gpios {
+	sde_mdp_vsync_p_1p2_active: sde-mdp-vsync-p-1p2-active-state {
+		pins = "gpio9";
+		function = "paired";
+		input-disable;
+		output-enable;
+		power-source = <2>; /* 1.2v */
+	};
+
+	sde_mdp_vsync_p_1p8_active: sde-mdp-vsync-p-1p8-active-state {
+		pins = "gpio10";
+		function = "paired";
+		input-enable;
+		output-disable;
+		power-source = <1>; /* 1.8v */
+	};
+};
+
+&pmh0110_f_e0_gpios {
+	sde_disp0_rst_1p2_active: sde-disp0-rst-1p2-active-state {
+		pins = "gpio9";
+		function = "paired";
+		input-enable;
+		output-disable;
+		power-source = <2>; /* 1.2v */
+	};
+
+	sde_disp0_rst_1p8_active: sde-disp0-rst-1p8-active-state {
+		pins = "gpio10";
+		function = "paired";
+		input-disable;
+		output-enable;
+		power-source = <1>; /* 1.8v */
+	};
+};
+
+&tlmm {
+	sde_te_active: sde-te-active-state {
+		pins = "gpio86";
+		function = "mdp_vsync";
+		drive-strength = <2>;
+		bias-pull-down;
+	};
+
+	sde_esync0_suspend: sde-esync0-suspend-state {
+		pins = "gpio88";
+		function = "mdp_esync0";
+		drive-strength = <2>;
+		bias-pull-down;
+	};
+
+};
diff --git a/arch/arm64/boot/dts/qcom/hawi.dtsi b/arch/arm64/boot/dts/qcom/hawi.dtsi
index 77d704fa6cf7..523355c60546 100644
--- a/arch/arm64/boot/dts/qcom/hawi.dtsi
+++ b/arch/arm64/boot/dts/qcom/hawi.dtsi
@@ -6854,4 +6854,56 @@ timer {
 			     <GIC_PPI 11 IRQ_TYPE_LEVEL_LOW>,
 			     <GIC_PPI 10 IRQ_TYPE_LEVEL_LOW>;
 	};
+
+	dcp-power {
+		compatible = "qcom,dcp-power";
+		#address-cells = <2>;
+		#size-cells = <2>;
+		ranges;
+
+		mboxes = <&ipcc 13 5>;
+		interrupt-parent = <&ipcc>;
+		interrupts = <13 5 IRQ_TYPE_EDGE_RISING>;
+
+		dcp_virtio: virtio@9be8000 {
+			compatible = "virtio,mmio";
+			reg = <0x0 0x09be8000 0x0 0x1000>;
+			interrupt-parent = <&intc>;
+			interrupts = <GIC_ESPI 956 IRQ_TYPE_LEVEL_HIGH>;
+			iommus = <&apps_smmu 0x15a3 0x0>;
+			iommu-ranges = <0x0 0x84000000 0x0 0x04000000>;
+			dma-coherent;
+
+			display-subsystem {
+				compatible = "virtio,device34";
+				iommus = <&apps_smmu 0x400 0x2>;
+
+				#address-cells = <1>;
+				#size-cells = <0>;
+
+				ports {
+					#address-cells = <1>;
+					#size-cells = <0>;
+
+					port@1 {
+						reg = <1>;
+						dcp_intf1_out: endpoint {
+						};
+					};
+				};
+
+				interface@1 {
+					reg = <1>;
+					#address-cells = <1>;
+					#size-cells = <0>;
+
+					dcp_dsi0: dsi@0 {
+						reg = <0>;
+						#address-cells = <1>;
+						#size-cells = <0>;
+					};
+				};
+			};
+		};
+	};
 };

-- 
2.43.0

