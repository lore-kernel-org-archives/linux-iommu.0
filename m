Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797536741;
	b=zYxCpU/NjRCeCu2cW8Q1It1Zi11W4K/XEIPBTU7b5Kchj1MKJIT70QdLAB+EHlbVBQRp
	 06O4fRutQ1Kms6d+aIJOArOuZqIGbntNF2e4PjNB6bPGqnI0U/CjPkpw7rifWK350+D6m
	 sA/yKpQrjjmSx151EeCIsSjdn6AdGRFsMMse03NaDH3hU7N2gExs4XK/BN+yHBrjIZEu7
	 jo31xFFxENf69EAG6qKyvP4W5Pp7nObBv8IUDtDuin3xlwncWDB+M/hvUh3//8lbEyvGi
	 HM/Wd5ShFT00Zh7byVdVp4fLApTBgcFj9emZoXIvZn/e0gnNqu6NdVH6ywd0EQrvG1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797536741;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=dGu1Pu2GB9hiN0dATRVVf82cIyKbVTHKkxea5pdfBiQ=;
	b=QkGu+XtAQSJV3dZiLp6Wbu1Z3WE2RkrpklOoNCPdv/wFlPjBLbbYjf6qhaBBB+ZtRBWp
	 kpaBMqArnPTZeo1lZdh7Cbnu3mfQXbsqQrzi8OPTVE70ypmKJwvC8QdjbWdMXDavGbx6w
	 qY6/4PV21a33rVx0qOtnvs1Rx2RWPZW2CWquSYqPdyVWSmtFkZ03UUOtNbvctA4d0AY9e
	 ykHK8Q/3u3IWOfTqW3fO/x+vp9zuPpiEbVSxyK/vORXaMWzXdCvYrfZRiH5aSRjkQWRLt
	 jjRA56zfQ0ZrHaIycaACKfjBycLj/7JqRPUObvWQfEN8+v9t1vFsAQs0xxuVdK19Kdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EOsjavgL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W+BAGm2D;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A58E5606A329
	for <iommu@lists.linux.dev>; Thu, 17 Dec 2026 19:45:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A58E5606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EOsjavgL;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=W+BAGm2D
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHJalr23058668
	for <iommu@lists.linux.dev>; Thu, 17 Dec 2026 19:45:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=dGu1Pu2GB9hiN0dATRVVf8
	2cIyKbVTHKkxea5pdfBiQ=; b=EOsjavgLJOhdY96ZHUjgz8AhNu7y0mrOHo/mCl
	sGuJ+atBtUGOrvLEvuRJ/MrMtSgnf4U0jc3ofpR1IupfrCvhPfB0Q2dh1L4ocvKO
	T1thBm4va5Te+ZrB69/zpw+tY4fZ1aXuy/59kwPAh6kI8xrZqtjNEyRZ9BeMxM/K
	CnroYiJtTkH/npkiHlbVSerWLn6eipWX8jrczqnR40leepxsrsO/6J9KbJyM/1sz
	K1kJu/ve2JKj8iVBxTfTviUozn1RDP4pOz6KBz+VOtmI1UQDoH7lgcr6zH2HYws4
	M4xRgM84h4icf/eKlpU4X+zqqwnoPj0UMP3zc8tBah0FhLPQ==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm9nxue4p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Thu, 17 Dec 2026 19:45:39 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93909014c85so241451485a.0
        for <iommu@lists.linux.dev>; Thu, 17 Dec 2026 11:45:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797536738; x=1798141538; darn=lists.linux.dev;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=dGu1Pu2GB9hiN0dATRVVf82cIyKbVTHKkxea5pdfBiQ=;
        b=W+BAGm2DFuUVEZnurgNuWvBtrwxxZl65W6t6mCD3RuoqVRI3Un1i8mvdomYZRIXtF0
         hq+WlMS7w7toOTS8dwckWRh6enqlSI6y1uQ3R/jQ0a5DxCjzO75R0xKdSJ20EmMD0+eb
         mavxUraHirrQPUQd8e7lZ4MoSrVWSVqNz57SxbDjMyigXmRIVyIpk+ej09ULumnE4KFx
         qsvGXXUvv+BPDZfUuZVGbdE94EWYd9Ymtz3MTu5O7M/DlEAmzVmo/BXyTQvFoY7G3UUR
         FF3pfVHPJWHCz4cZMTx0UlLOLFP7+sP22/H530WzHRJ/vbO7cUMG1/kfS0mW1o/VXpo8
         dQnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797536738; x=1798141538;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=dGu1Pu2GB9hiN0dATRVVf82cIyKbVTHKkxea5pdfBiQ=;
        b=vGCmnG7O0mfiD5UsMtNp3odWYnDwoPOxLeVXtllKYIqPMUhgPArFwT+EonxsAI1KlA
         xolFnA3KWaPihG+UE+t8k/9Rd97OtjSIolwbGrhfM6vDubaZGhMO7ATkGN+OiHeHyRTc
         tnqAV3OV4cWT6qyax6eKrXcptBz4NtT5CToO/4sFEgIQNIXOcKhym17en1zBnwGF5YvJ
         I/ZEmVazHuUR9elvmlD9RgdrJRFElsO6g8MqBEB/egTI/Z/bkGz+M+jy7NKCU3q3Rbvx
         G+iDWL5pCdShzOzM0mIgZJtMoa+im1RzmWBWTLq6Du5JqiNZDZDL+Nrlw3XHX8BpnLNb
         9RcQ==
X-Forwarded-Encrypted: i=1; AL+hErEsdaiVEjTbSsIt5kStAgrdbP+WsnWgcZYra/ixPLTZb93yOn1t9RKDrb5iw6xG9TtmL8hkJQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uF6Cj1928Q8qji/25Hk1x+m1HkZ5X3DDBBAx2RHA1qxjzLfMdry
	L/R4nub++QFIFac85kk+hDn/ZgP8LweQ24Agu5cIPJFuqRROAfqgsm+RnI5+D5SOWqhCvdpbl2d
	KVp3/C/mx/cZEa/YOj94F7cYDLT7w3UAYTwd/rK6vU4IiI46HFWjC2PWrSA==
X-Gm-Gg: AZFdTZdPQITWmApqaNzGm6pf8vHUpFLIMtYkFOOsPB33cHFxHgBwPKZ0r8dWX8D7BcE
	RBOVTsMAA6N9WS6wpSEgVWeY0fAcTG5evBaHpNUMwLyAd8DElVICgWSnFRACXwhM2HTQGRqClEI
	lnzTQAhgzSlQH/t6hIECW3Ryi2RvIsfdha4UmHRJx9f1zc+5C7ZWLhTDN9oyjo1JefkBK6BAXq2
	yWZE+xZuW0oo4MkImpB+lB2i6NO5CoNsA9D6Sj9CQx75dh1TI7WFx2zHncH06FR+RU4AeqnWDN2
	ZrJR4GUiTIhrw/zlnNXl8p/vD4iX75sNOaus+lfeTCS4oAqkf68jMyvYL+ee+TTp5Zuzd1HNrp5
	ibVey9s/vhACa8JsfGX30DwNUxZTWIu2BYS/BRoVov4b2q6nw1zHVmuCz31zoqgdxtNldUSfl7S
	K3wTlsLL6t3IP6DFi9Vrv3vaYG2WAgAgqvRspECvyK4U+PnG2XRIQ5TaKQWuAEkoVri1VAaK5F
X-Received: by 2002:a05:620a:a18b:10b0:949:c60b:7b5a with SMTP id af79cd13be357-94f12e8f7f0mr387802585a.52.1797536738305;
        Thu, 17 Dec 2026 11:45:38 -0800 (PST)
X-Received: by 2002:a05:620a:a18b:10b0:949:c60b:7b5a with SMTP id af79cd13be357-94f12e8f7f0mr387798585a.52.1797536737727;
        Thu, 17 Dec 2026 11:45:37 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c56720cfebsm190620e87.11.2026.12.17.11.45.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 11:45:36 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH v2 0/5] Fix the SLPI fastrpc sessions on SDM845 and SM8150
Date: Thu, 17 Dec 2026 21:45:28 +0200
Message-Id: <20261217-sdm845-slpi-v2-0-f1c3ef227739@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIANg7JGsC/22NwQ6CMBBEf4Xs2ZK2QiWe/A/DoYVF1gDFLhAN4
 d8tePUyyUtm3qzAGAgZrskKARdi8kMEfUqgau3wQEF1ZNBSG6WVFFz3RZYL7kYSymZGN7m7NKg
 hLsaADb0P2738Mc/uidW0K/ZGSzz58DnuFrX3/psXJaRwRhrprDPnwt48c/qabVf5vk9jQLlt2
 xeWNYJDvwAAAA==
X-Change-ID: 20261210-sdm845-slpi-1a462f5b7fe2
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2908;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=4wRWbNOnOLkHbPsn/C0wQmuh1LmTGs6T+4UHG5VUBzU=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJDvatu7JdpW+89wHI4CMml8fWzd5vM3MLpNOI
 2f130AAkVaJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayQ72gAKCRCLPIo+Aiko
 1aDdB/9JkC2tFCwHoL3LXMR352+auphZqJFDtYAF+TFgJxHtEijj3qNb+h2dW4HaCj0vhP+97GN
 tjiKgvKhG+cC3NL8K5E99yMbodZFHReauzEkI9WSeAabZ0MvdOYPKzumre5DkTd/VOSUi3V0Rbt
 lgR28FEIYW9/wwjYTcvTlJXmhzoehuIBTjcWdhwB3zmROunduQHsZiRe0uo3XENqMF/j+f3OYKH
 lgKL2mWSJKELhFM+nql6VEdiUzeLLEafF01ti1OfSm5J0Lc/OGC77KILqpdGCucK44dY7iaE46w
 l550AFeq5Br22JrAEmN0jJb81m9BtRQb32mbLx0/KciRB2fl
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=fO2sTpae c=1 sm=1 tr=0 ts=6b243be3 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=VTuYLJWuAafs2SjSZdsA:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-ORIG-GUID: 27m_byjQkjiMznbN6a18IljRKWPE5Hke
X-Proofpoint-GUID: 27m_byjQkjiMznbN6a18IljRKWPE5Hke
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA3OCBTYWx0ZWRfXzP1+j1vh4XYL
 TwQTepNmVwHx8l9lL/CgUjk46UcSB+xiLwBGCg9o0iOzQ2z/zESkzxMG5XaAKxnucsLA2v656yo
 7wnAexdbJityIKLzq+H9Jo6Ix9ihpXtZ22BFQnb6QXUQtKcHmCJmNYewSUDP9HFB2ZPYHleENcz
 H3J6U5dRxvERnKDPbSm3L5CJVt7DlRMcRhoHwsIbpYeA2jFPEySB6/0QGued6+ADhqcVJgmInkA
 WPECXL2UDQe3wXQo8jaBIa8C9dKeBPsETzE9iWVMji6xHWxFy7qoLL84ldZhcH8XH1Nyh9UAbvk
 zUpq1L08qsZWFZOZMuqKWhRUn5sQyUwpNkgS6qkZGojhg+m5+9HZqUCKiqBnitWXQF1JSL49Edd
 it8FZCSXwmSKdROOruX4pYvEUA8KSt2wCD+EP8eKtrS7Xq10Dt/ypbQRMANCg3cAPt/YxH0eyJF
 vbsCpyk+lsDZmJLYK3A==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA3OCBTYWx0ZWRfXxK1xBQSqapYW
 cZltXCrahH5js/8BKSH6tfOrYihS1mQnQMjwFs26+9jF7gOzl81YTeg+hC5F1tzmK+SZaC5tLtG
 07svxzaBCJPc+LAPxaI4/n9tRsk+QTA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 suspectscore=0 clxscore=1015
 phishscore=0 bulkscore=0 malwarescore=0 spamscore=0 adultscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170078

On SDM845 the SLPI fastrpc node describes a single session with ID 0
and no iommus, so the SLPI reaches memory on its default stream 0x7a0.
That stream belongs to the hypervisor and only maps memory assigned to
SSC_Q6. Any buffer outside the fastrpc reserved pool is a fatal SMMU
fault, and the SoC resets as soon as the sensors stack passes it an
ordinary buffer (e.g. on RB3).

The SLPI does have per-session streams 0x7a1-0x7a3, selected by the
session ID in address bits 32-33, like on later SoCs. Unlike the other
DSPs it does not strip those bits, so the SMMU sees them as part of the
IOVA. SM8150 has the same problem. Its compute banks are already in
the upstream DT, so every translated SLPI session faults there. Patch 1
makes the SMMU driver offset the mappings of those streams, patch 2
describes the SDM845 compute banks.

SC8180X is derived from SM8150 and uses the same SLPI streams. Patches
3-5 add the SC8180X SLPI in order to be able to validate whether SC8180X
follows the SM8150 issue or not. It doesn't: on Primus the SLPI works
without the offset and faults with it, so SC8180X is left out of
patch 1.

The DT patch depends on the SMMU patch: with the new DT and an
unpatched SMMU driver, every translated SLPI session faults. Please
don't merge patch 2 before patch 1 has landed.

---
Changes in v2:
- Rebased on next-20261217.
- Replaced the fastrpc IOVA window quirk with an IOVA offset in the
  SMMU driver, which also fixes SM8150 (Sashiko).
- Dropped the fastrpc reserved pool and VMIDs from the SDM845 SLPI
  node (Sashiko).
- Dropped Konrad's R-b from the SDM845 DT patch, it changed.
- Added the SC8180X SLPI to check it for the SM8150 issue.
- Link to v1: https://patch.msgid.link/20261210-sdm845-slpi-v1-0-b6060bab638a@oss.qualcomm.com

---
Dmitry Baryshkov (5):
      iommu/arm-smmu-qcom: Offset the SLPI IOVAs on SDM845 and SM8150
      arm64: dts: qcom: sdm845: Describe the SLPI fastrpc compute banks
      dt-bindings: remoteproc: qcom,sm8150-pas: Add SM8150 fallback for SC8180X SLPI
      arm64: dts: qcom: sc8180x: Add the SLPI
      arm64: dts: qcom: sc8180x-primus: Enable the SLPI

 .../bindings/remoteproc/qcom,sm8150-pas.yaml       |  5 +-
 arch/arm64/boot/dts/qcom/sc8180x-primus.dts        | 12 ++++
 arch/arm64/boot/dts/qcom/sc8180x.dtsi              | 64 ++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/sdm845.dtsi               | 28 +++++-----
 drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c         | 28 +++++++++-
 drivers/iommu/arm/arm-smmu/arm-smmu-qcom.h         |  2 +
 drivers/iommu/arm/arm-smmu/arm-smmu.c              | 21 ++++---
 drivers/iommu/arm/arm-smmu/arm-smmu.h              |  1 +
 8 files changed, 139 insertions(+), 22 deletions(-)
---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261210-sdm845-slpi-1a462f5b7fe2

Best regards,
--  
With best wishes
Dmitry

