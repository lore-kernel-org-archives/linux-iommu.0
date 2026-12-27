Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798360319;
	b=KJK0qNsuXvIdaia8p2oR2Av7YK/darVv/cVT2ADGsOuVWEXnXfJWqiBdaow91EoSsJDt
	 tRqvvGpBBeFcQ8uvNe30/DXR9PnEqjQ+n/AEHvGCBm8sArLU9KNxdTWJD7KFOBIxuRTXF
	 Nt7wZlIhSre201iMegpwoyb+Xs0WUZPTjIQfD9IyOwtBBDSR79XhpEi2K1w4ABiw1WF+K
	 K7mKWHSKk4M1z/r7B7wR9A4u5pi+AlilmwJn72My9mxVcRWJ9SvMneoQzwGjF9jZRc0m6
	 gV2Yba075DRztQ1MEP900eN2g4vieXcn4te/OURvDtgf+4dVfH3XCe9YHqc49FI+2uA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798360319;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=A5BGncpg+5oSlU3BOlO1j5Ab47MfoAn1vr1LbCltqRc=;
	b=CJX9WWft/6H+rkEIbQyT9OCbw4KKfb5IV0dbjbT4QbWtFZyc028qWiue+6dsXysRP14B
	 ro97qj6FOWKdM+Cmpbe6OmxkQzucyIMjMooYGSyK6pMfw/CcupeT7Ojs9Iu5zan3sB46a
	 n93S1wXKB3iV+nptZ+WEmotq82KB+z2DdGxsR8Y1JqmDGLNopUqGyXyh9940adA74znYn
	 1yQ1RRCWnB5V5DHwiSFmtw7kWSZiJyTbdubDPMw8WqToxSO5fn+1yuNFDKBNdnfrCCgaR
	 lDdk632Vv3gqC0NY5m4zvdIn+tPx93BEH2CQXvkNTfRep4es+Z1T62dVedEb5Ct+iHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NVXIg0Xt;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="PR8Q8/Dd";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39CEB606A31A
	for <iommu@lists.linux.dev>; Sun, 27 Dec 2026 08:31:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39CEB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NVXIg0Xt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PR8Q8/Dd
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BR7wYB63294324
	for <iommu@lists.linux.dev>; Sun, 27 Dec 2026 08:31:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	A5BGncpg+5oSlU3BOlO1j5Ab47MfoAn1vr1LbCltqRc=; b=NVXIg0XtaI8sFV+/
	FdHJsBGIVFWWJZU6O2Grp19EAqx9C6ZaUgaaqQJP8HdcKC3ivBw9WzVyv18c7les
	Bl2518OgE0UlE8wgrSP1D409lVOGLcCeVnFJ1MMVWpg0HMMOIV3zrnmBlORTnoXZ
	EXSOzrbKizfF2akFJRblZeFq+DFRjkV4KqCxcsxjlQaDoV3dq3Nr2XgNILhVoWK6
	NspIKkDa4k21/qwugieCnJk7mQl/04VvgFNCek2BWO0s3/K6O/Vt7veLHbxJ8N1B
	fS2PxMv05IEIKF9QC+OQyy389j+A1cm5tHUh36pEibUzxXtRPLpW3VRdAtzy30Yn
	/rTYpw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt5y7j4xq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Sun, 27 Dec 2026 08:31:57 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9538d0fc59aso931903185a.1
        for <iommu@lists.linux.dev>; Sun, 27 Dec 2026 00:31:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798360317; x=1798965117; darn=lists.linux.dev;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A5BGncpg+5oSlU3BOlO1j5Ab47MfoAn1vr1LbCltqRc=;
        b=PR8Q8/DdOCdT3nkqPeGbsEMMBnYnuZxVKTJjW8hlOXtJ0FijyaMWetduroc+L7J+7P
         ioKQwdAnTrAMiK4/jYNe9Nu1iLJ0ndS51u7XOfembavzZah3+iLI6prn/6IfnGTO6ouI
         wtYmqZ03IKfuIH98QxVD9IkLBEo0zohngtnU6uiwCBFhn0R1Un4jhWml4uvJytidjuCE
         yCkmXyRx1EAd4jLyOMXANQi6hdkUkXpyMQ33oJBSdkv83VKbLpmB9rR1Fz8DsD03cS5n
         6aKAu5pVNn2QQvG/FSKTVFZQU2OLV9QKh+FV+EiFC9mYRyH2iYgbRBD9gm2r4q58StCm
         a2Ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798360317; x=1798965117;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A5BGncpg+5oSlU3BOlO1j5Ab47MfoAn1vr1LbCltqRc=;
        b=XD0TS3wTsO+wfKjmoEGJ8eqO2PF26OJzKB6Z25exs9Si07rVl31XtfH7EUuEghylxo
         +UJGT3Lua6Tp4zTHknf/pZUaWzviwBHcFJsPth+EoliDa0HsSQhpPAL+f13NK13gbzba
         qeqFjuO2IHNxxBTqiSlaXMOoHKIq2T8JgqMaDCPrLDCpNExy2qDMDwevJRb9xsOqojtQ
         wGOcVV+nRHfK+SLbM/JVKNGDDTZqtAykBJBDLP8BnBwrxl1+NGGnbDYd9+Bule64xFkk
         S3ihQbk0HIdRYb57k9jwzAbMQjnxbCxRV8mxB8DNAQdrFUG9LtCpT0qNg3nf/s7Ro4My
         pSSw==
X-Forwarded-Encrypted: i=1; AL+hErG+B7DP70CV4Od4Ru+G5BwKov72P56EijL92VKcRG+R6TPG7B7olVoJcgl+hD1IWet3ljs3DQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uGpFUstBb5jvGxacIGPPN7hKXPjvUHu05bz1x+rn8LqyQll9lVv
	VaRtUXqWZMwcYtTw8SIb+hsM44MME+XgKxRKrI6+QMMoEg23E/fQAk/G0ty3XH4TDwQFzKGfKOR
	kfFHDbWKHB8YRizekqvu+LVjOljwThe4oI2dclGuTdgb8PDF2cK4KAN1KUQ==
X-Gm-Gg: AZFdTZfr+oFuQ0z6S2mFDbf05yPS7hvNanV/CywwxlsyTuwOwNXtne4Z1zHL+2JApoS
	aKOaeao/xmijDvKwzzm3hRxih66Y+sUSAcuuLlyxdh6iAZkfm95mdSRbYV6wLebK6xQX0L1Gp+j
	YqdMGAY55cx90YvaISPgGGvxWBGZTSwUFa4Im8Gz6SLkgsxyU3A5ez252gLkf0TsXicV3mVBkI4
	8pWMwa3vE/I69VlAu+0aA7kZQIW3mS1ooY900L8NzARgPqRaoLWmLppr5bzSlva/LmnCmhq3v9o
	PBe2weGSQGpFrTW2m5bB5/yHA71XHhU71W+/ocbsdTCwRF5slNwAIWcdhOImJWXNGb30zS2KO8F
	izHIVlvn5rp7n5NUThRN7w5daMoBPFpWrdO8AkmughvGuxygkH7nNy5uMzhWU2pCZ+NCh50+sWO
	YJ4vzNr9IZq8RRFqnLrK+wd9IEuAwA7khlpyz90aUaSDhIA9WyayJJiimTiTVdW00RLNY2TOyx
X-Received: by 2002:a05:620a:c42:b0:94e:5529:5eea with SMTP id af79cd13be357-9562bf08157mr2923990685a.58.1798360316592;
        Sun, 27 Dec 2026 00:31:56 -0800 (PST)
X-Received: by 2002:a05:620a:c42:b0:94e:5529:5eea with SMTP id af79cd13be357-9562bf08157mr2923988385a.58.1798360316129;
        Sun, 27 Dec 2026 00:31:56 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c7ea2cdb19sm10231521fa.23.2026.12.27.00.31.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 00:31:55 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sun, 27 Dec 2026 10:31:23 +0200
Subject: [PATCH v3 5/5] arm64: dts: qcom: sc8180x-primus: Enable the SLPI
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
Message-Id: <20261227-sdm845-slpi-v3-5-7c8e1e575302@oss.qualcomm.com>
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
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1499;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=J9PdNyj+3tJ8UMopPcbGersr9b0fhplgy6ll9Zq/U/0=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7bBmQe6n3R3WbMeUHAsXSHWkyKUM9dvqXNQBefbinfrl
 gf8W83VyWjMwsDIxSArpsjiU9AyNWZTctiHHVPrYQaxMoFMYeDiFICJdDOy/895H9TPzzih+K/d
 FqfvARNOp/79MSs4VdTYQjpQlZvlwCWzN24KpyP7K1UjVOpTzzDPmybiXZm4rynuk0xP7/n65Kp
 bd2Tnv7z9obX+e01MULaL3t+APqVp58KKDK+WKltVNRo/WPnNOPiYXafdw8b17zco8rw5L3ytZq
 piW+Q9b/WJ7B8D1iV3sCSfNX7p5JG8PU0gXb2Y2V/j9IWEHmFW87DU1adVZP3+yL88usXnS+eqr
 5cPq/zxW2YRul/F9UanjlG7Yv0kLakb15VuvghSWeoxXbL0WEPyqn++MopXo38taHWKY3tdvvLD
 9Y7zncfZ89UfXTpmoPyq5Ogc3kvi+nVp0yM/+s94xswAAA==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: 4tIe-K37kT0RirjSLl7LSiL76kE5YDN0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDAzMyBTYWx0ZWRfX85mN0t7OqPRp
 Jxz6/e4oLFSyBLxmTM+JL/x/m50sGCrsAf0x9nOtfIVqt1RBgDZLVWtyZz47PB2aFfdesoA5VFv
 TwlGVafjylJFFt//KGOMXonBaISkuVIP6Bx3FMRD5LMXkKpaJY+0IyfQr2fnB/AW0JH3igHD9Vv
 2soVymyama2MqGJOvuKgamikD7p92yxTJFgnGFp3UwKg1RRHbAxI4ddTsbuUuTZe0Dt6o+crt+P
 fM6j3hOSsmxhc1M7HWAvfeuAoH/qvTWQ0x7ocDeFMgLWK8g8rpH960BFIpITYF60xVBsGWyHXYS
 Gxxxy81TOQfdqYDOfPIf+s+fI57r0oIKm4KAGqOhlUUJa+ZNzqHOKiywIiRYMf86aRUERABsFdZ
 b7NuQLEv3JMIXd1TiyIKwLdAg7eaVWEWeN+7uNog7X64w0atO9/aJ7FPPAlRIgMqam1Pdq4YD4r
 f6CwLKb8e8gi+4KA9WA==
X-Authority-Analysis: v=2.4 cv=M77YuCws c=1 sm=1 tr=0 ts=6b30ccfd cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=6Vas1cs1LZNST9M3KfcA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: 4tIe-K37kT0RirjSLl7LSiL76kE5YDN0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDAzMyBTYWx0ZWRfX16ZPdHqlqYjo
 9wSp3TCPWBcOapZJGTkbHrCJx4+vOd5GFD+00vDtgXLyNjc0S3WDYi/HFTt6pm7DiMtUl3TZkti
 NU2zIpywMa1gNzrBS4veaVVl85IRnVM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 lowpriorityscore=0 bulkscore=0 adultscore=0
 impostorscore=0 spamscore=0 suspectscore=0 malwarescore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270033

Enable the SLPI on Primus. It needs a memory carveout. The firmware is
relocatable and the Windows packages only ask for a 20 MiB region with
1 MiB alignment, so place it in the free space after the GPU region.

The firmware is linked at 0x97300000, but that is inside the ADSP
region. A dynamically allocated region doesn't work either: TZ refuses
to relocate the image to 0x9c000000 or 0xfe600000, so the carveout has
to stay at a fixed address it accepts.

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/sc8180x-primus.dts | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/sc8180x-primus.dts b/arch/arm64/boot/dts/qcom/sc8180x-primus.dts
index 2311c5fb44e4..d6c09e351d4a 100644
--- a/arch/arm64/boot/dts/qcom/sc8180x-primus.dts
+++ b/arch/arm64/boot/dts/qcom/sc8180x-primus.dts
@@ -162,6 +162,11 @@ gpu_mem: gpu-region@98a00000 {
 			no-map;
 		};
 
+		slpi_mem: slpi-region@98c00000 {
+			reg = <0x0 0x98c00000 0x0 0x1400000>;
+			no-map;
+		};
+
 		reserved-region@9a500000 {
 			reg = <0x0 0x9a500000 0x0 0x600000>;
 			no-map;
@@ -644,6 +649,13 @@ &remoteproc_mpss {
 	status = "okay";
 };
 
+&remoteproc_slpi {
+	memory-region = <&slpi_mem>;
+	firmware-name = "qcom/sc8180x/qcslpi8180.mbn";
+
+	status = "okay";
+};
+
 &uart12 {
 	compatible = "qcom,geni-debug-uart";
 	status = "okay";

-- 
2.47.3

