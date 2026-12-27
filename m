Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798360296;
	b=tGn4FhOM8yBo/66MtmXnwOiZDTjeLNUoo7ZbyOC55qNj5GJHQhF6g8YG+ZJmGX76HEfe
	 gTxzJ2v/2PSjoRdOxlXExQ6nJ9+d3XProM8eMhmZ6TWjg8ICK9s2L/36WhlF0JwKOwe5N
	 LrLBuGXXPBsfvkVJ7GHDc4LeKs9tn9QTeqRi0BZvX7lsSMEZOLjdRtglAByp1PkvkozNr
	 vXEv9STP5+PmavzDDFDozddPvbNIrzdHJ4T6nTWDHAW4Mae331BvvP6JYg0jOzSg6VYcV
	 ohkd6nmTJ54O5n6pzS3ngdDBkWYh3KnbpJH0tUVz4972jE0La2LjUJaxtH0ajB7o6Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798360296;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=KH1jSmKQvAZX0br9XjgZKwzUQ2TqNcGrt7xB+shV6lo=;
	b=pyWQO4btf6KzbWiBhYxmCvubrkGeCLPXOQa2SYO1nWVWGhECdHpDskWktUe2D7GrYRtB
	 rjtb3/ZgW2Lao/lQifyOEoeZj3uTi1hhWyGk1+iiKbKsD8sbYPkLW6DRqB0Tu4/MXEdK9
	 2OivjfHe6bZQXRMGRlOl5gKwfMG+AuvILDM9JQhTJdUgm8W9llHPfebfOGH1bLhQii7+z
	 A5qGULCap5rGlIVZvJBkRlTOBYT4LdSRZVkqjF6N//dDBVItz3pjEAt7GZ1GhY1Ax/Suc
	 Qdbc986eQP5lVj0L4bp4RcL8j+WPlh5jjgSfnpiXbYorfA9i+vqweegm5dMF5c+aH9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Fzi02Hg9;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ktMJva9g;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDA41606A31F
	for <iommu@lists.linux.dev>; Sun, 27 Dec 2026 08:31:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CDA41606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Fzi02Hg9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ktMJva9g
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BR7wGEB1815096
	for <iommu@lists.linux.dev>; Sun, 27 Dec 2026 08:31:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=KH1jSmKQvAZX0br9XjgZKw
	zUQ2TqNcGrt7xB+shV6lo=; b=Fzi02Hg9LBtkKF0XdvlYLfOSb0Y6kZo5sYskbY
	xiDG8heprLCYBppZSfo1bjozB2zJzYi57hrkAkYiFfE1OQRk2wYEbJ8DVPI53AdG
	7RzEsKy1NRw97U1dWdYWqMMHOh5HnTgYPFloiBSCYKn3hzVzhZSnbU4o7dYgDN5x
	3fdabNpXP3MiSSAZh1Y3j6y428DbrxWCdWAWPsDazsTgP+59ikJ08v1fxg+c5vjQ
	GXqnun33DJDtvjEmFyN+urjrTM/rruwcld0rPxR5UOo/1+FmoUkBgVk3iK8fACth
	esAW4FKpyiM03UjMItScuHNxDJvhJYs56LCJAaHK2XfvZOcA==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt2xp2d0r-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Sun, 27 Dec 2026 08:31:34 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-95306fbeb58so227144085a.0
        for <iommu@lists.linux.dev>; Sun, 27 Dec 2026 00:31:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798360294; x=1798965094; darn=lists.linux.dev;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=KH1jSmKQvAZX0br9XjgZKwzUQ2TqNcGrt7xB+shV6lo=;
        b=ktMJva9g5OO1z/aZyIr+6THj/wQyJfYsb1Z72oDn8sxnxuN4HjbNs0TAKqXOqSxecp
         on5HPmseAZDlpHG1FdGfJYWss+8woBojSaljVELKJv2FcckVWSH5wrq2Un3YMSdCPSV6
         6XAis5eW/O+eJ7zPdipfDuykNYwwfHwRUUtp4QsKM2WDJYEdGBOki2jxPmoiiXidVLoJ
         +b8loBPb/KQQjNCaK+gDA0rEBwi+ELcZ+3ybPfK85OP7wxnPWsbuoDJN6l4+XVFkombn
         84a/TKOqjhMX70AxLTR5aFug+jKOYdwjzwNfsetpilzjlcSXXaH46evpPZuaaoEhbWiZ
         KHpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798360294; x=1798965094;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=KH1jSmKQvAZX0br9XjgZKwzUQ2TqNcGrt7xB+shV6lo=;
        b=bkad3SQWYeJ23IYyHQfT3NvYL//bnF6qDH6CFL/S0g6xhGedBUD6vrKTCrvn00NUma
         nvFVZo0ZpEitUXamWWiXyiPlIeyeiQt202nas0iaEHFaDMxT4eXtPvoVpFlhDZV7MTnI
         xKNMHAApU5KsJsEi59vjwoZfpgaAIg1Em+jyobs6jx+emD99PGV5gffs7bOk7AW33HHa
         01LrD0OTY5oYn1mocGE1gQsaOFQjRJ5h8IagROiZYxbFmrVHvpRO7++dOFf/KOnElly6
         x3ftHuPXJj26H4sW5yYKKJ+JP8qj1SmA0U2rUTW8aZkDbbf5xJWRoHJzUf+CFLmNpyKz
         3grg==
X-Forwarded-Encrypted: i=1; AL+hErHURFGvDA65MiPpOn4dQ+AtS7C36/XSjA0LqwusccGH0RWxlqXXJ1e72Ns1N8m39B06e4s0zw==@lists.linux.dev
X-Gm-Message-State: AB4q+uEeM/R3+K2228feugx+7WM2UJQgw0d9JKP2kBbE+ihl+gu+YvM6
	urbbPbiQN6vxiBs/fg9u7cgCGXlZl1vbc4nn3iIYwSeZrLrZ2BgcAj92BvLS+KE+Roc74IO87Jm
	1cd+GJl95e9iYfIRKbdEQXl8NzmBZ429pv7bDi8zu3G8FBWkGq0Rkd9USLg==
X-Gm-Gg: AZFdTZcd3QffDfzXFib0OrQm1Xx69EPUTbx1w86YsYaJoIDsFD/F0RrEpXFOH+00n0L
	FAR7HmL57gXxr8++0QOz+IhBaY2X9/EzCg/c6cCHiUJZ5M/NDvGR7obWiU6/GHVLxLJ8Yl+ex2J
	3Df2Oh/mzXkPoX9Z/6VXWnOsZ4E0c9J0EbqvKUlWh8lV1LmJXQacN06AXMPCqn49+pLo9EXldpA
	krIN8rMU88aTxnUILe/Obti/qPhquxti1pb5dYRqG2YVcL7XjF0/8ksjIsq8+5KqWjj24CeCrkc
	M1SRbQPzxCISnPRkKACm1RfASnrrPkQHvqVkvPfhZNS2zak5M5s8NwbzcvOTviLXKk+bIPdwFpK
	HQbTHXlHAd5WqFeEoiVWMGSQbzC4XDXnruvZmLs3BOqdrtbcUKasC2rpEQO68BM4DZ0e3HM4X6d
	qE0dKkrPPAeCq+6Ye2R04s692GIHvfIMa/jZsrB11FAiGx6SczPKTT/zkc3eGgbXTZ0nMLA0WX
X-Received: by 2002:a05:620a:f03:b0:93e:c12c:f147 with SMTP id af79cd13be357-9562c0043f2mr3137629985a.81.1798360293790;
        Sun, 27 Dec 2026 00:31:33 -0800 (PST)
X-Received: by 2002:a05:620a:f03:b0:93e:c12c:f147 with SMTP id af79cd13be357-9562c0043f2mr3137627485a.81.1798360293363;
        Sun, 27 Dec 2026 00:31:33 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c7ea2cdb19sm10231521fa.23.2026.12.27.00.31.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 00:31:30 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH v3 0/5] Fix the SLPI fastrpc sessions on SDM845 and SM8150
Date: Sun, 27 Dec 2026 10:31:18 +0200
Message-Id: <20261227-sdm845-slpi-v3-0-7c8e1e575302@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIANbMMGsC/23Py27CMBAF0F+JvK5RPH6lrPofFQs/xsUVIeBJI
 irEv9cmm1ZiY+lK12dm7oywZCS27+6s4JopT+ca5FvHwtGdv5DnWDODHowA0XOK46A0p9Mlc+G
 UgaS9TQis/rgUTPn21D4PW6bFf2OYG9Eax0zzVH6e41bReq/lVfCee9Ob3jtv5OA+JqLddXGnM
 I3jrj6sDVjhL2H/E1CJJILEBGCtfH9BPLYlC16Xevm8bc68I+StlOd9ZxX4oH2FBEQV3GAiyqh
 0ClIqawchJcSoVcUev1liXedOAQAA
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
        devicetree@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3798;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=alPD0FecJVSKxh06Iu5cN1eb8QNTr8pOSuKvgLFJ2Rs=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMMzZvBYeKiM5+6ixnezCbURti2HUuxQC21kKR
 fG9SR5wtc+JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazDM2QAKCRCLPIo+Aiko
 1Q+9B/96TYxXBazcRqIUckWxs8ZguI1z53HD36elZamMK/r0ttqvab1qgsItP0Hsu5k971vUKl/
 7MqmSwCP9zVJMrgdAUnNFTZIje3ukDyiuFAVMOKtLjhYrF0ro8/gfZWn/svdzY0VM/GwYtrLWKH
 +J2pslLGwb+fLE5luuQTELcTcrwO9zYPM6hv0kfB6s19KLjSM7YFyvHlIrtfnqgw6f5prvlpRv+
 xgMt1DL1kPY99k7BEb60jnZAtBMvj/EE1BWjV7XX5Jtyj36XBTLi+HkaUbC9n9557HsZwmbWabK
 PE78RfsBH/wWWqmRtfTBd+Qt7XsM9uN+2hGdqiyPZ9P+hNtd
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: 0xwXoLgsvkmeyklqZM-OAUIYstXMasNB
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDAzMyBTYWx0ZWRfX+4W8pN3kP/mG
 nq7ktAOFKs+guCH99r4u9JU4jrVnFxV0rGyRfuhqPs/njo1hWd4wXipziQMiyfweVHaR8dbU6qW
 pW4baV4E/HF/DRVbPuoJDuI42cvwlTDvJvu+6CqK9RZkeZ+us3xFzLYdJ2RhbfVoHc5Iha0d0J+
 qoURxXjHykzHT931gjxRcP5qmoApz0mTwQUW59KUnsIEsz7zgC7HlrwX9hpLfLlEMiuj+Kg3HKM
 SDJO19jih/knn/LCRXIChC5HM+DRuTlOHbN/X9yi4UVXQhId0/kUMa8EPDfzKyq5QUsrct2OHVs
 LQebHyxx/rD3kc+9QNm83Zgk65iINPD87sqcaqJO9t9zkSpOUmoIvKrah50IroRuSaniOY29zsu
 r/bRNvW8XRqq1qWE73vhd6FcmFt1cDDxqKRUzNAUM9X/yk9bDUdDC3+TsfbZYg4TZ0RyBRtRgeH
 7bhVTXvKX99NhzP+J5A==
X-Proofpoint-GUID: 0xwXoLgsvkmeyklqZM-OAUIYstXMasNB
X-Authority-Analysis: v=2.4 cv=CrEq4X4D c=1 sm=1 tr=0 ts=6b30cce6 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=hVsSW4xiX6f57oF3qx0A:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDAzMyBTYWx0ZWRfXwTnr6jzVTDKg
 X6vRxLWaPlJyIfg10YDtpOgK4urFkBbhpTcwkMNREr0g43/Yxn2fylob8JYKNiEeM3bTmP9naem
 w7ZXTsWSeQmK5nfGKxFMCOCVZqGF62k=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 adultscore=0 clxscore=1015 malwarescore=0
 spamscore=0 bulkscore=0 lowpriorityscore=0 priorityscore=1501 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270033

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
Changes in v3:
- Rebased on next-20261221.
- Compute the IOVA offset through a new arm-smmu implementation hook when
  the domain is initialised, and refuse attaching a device which needs a
  different offset (Sashiko).
- Renamed the helper to qcom_smmu_slpi_iova_offset() (Konrad).
- Noted that the SLPI firmware stream gets no offset (Konrad).
- Dropped Abel's R-b from the SMMU patch, it changed.
- Wrapped the LCX/LMX conditional of the bindings in contains (Sashiko).
- sc8180x: QDSP6SS size 0x4040, one name per line (Konrad), fixed the
  commit message, explained the address, dma-coherent and
  qcom,non-secure-domain (Sashiko, Konrad).
- Primus: kept the fixed SLPI carveout, TZ refuses dynamically allocated
  ones; explained why in the commit message (Konrad).
- Link to v2: https://patch.msgid.link/20261217-sdm845-slpi-v2-0-f1c3ef227739@oss.qualcomm.com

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

 .../bindings/remoteproc/qcom,sm8150-pas.yaml       | 16 ++---
 arch/arm64/boot/dts/qcom/sc8180x-primus.dts        | 12 ++++
 arch/arm64/boot/dts/qcom/sc8180x.dtsi              | 68 ++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/sdm845.dtsi               | 28 ++++-----
 drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c         | 31 +++++++++-
 drivers/iommu/arm/arm-smmu/arm-smmu-qcom.h         |  2 +
 drivers/iommu/arm/arm-smmu/arm-smmu.c              | 33 ++++++++---
 drivers/iommu/arm/arm-smmu/arm-smmu.h              |  2 +
 8 files changed, 163 insertions(+), 29 deletions(-)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261210-sdm845-slpi-1a462f5b7fe2

Best regards,
--  
With best wishes
Dmitry

