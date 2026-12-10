Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916624;
	b=wRJud2yOsGPNr6Bu0A++65lT/dxqIVFeAjQAUj14ewzOjI+jmgiYphH5bKN+rdA0L2Lo
	 1ZmkYitURYAH4DQORzgMiDEL6ieE/dve/JYwwAaX7dQ+MKSEruTExt2wtsrxJH+c/kDow
	 +lwsWpx7272bEkXeAVBx3tnwTnlsj0USfxsumonx1xHBybXeFTpVTcPa6Nmou/2DP+n8o
	 Y12ktYVsGY4sSU21AuVMrPYZo5iyj5JEa/ylYxOJRq75jGQy777Alox7HL1THVnyilYNN
	 E7WZUQjg5HXwJC90Ji6K78dojtp1sx728XD0l6Slaqe/DNKSBkbrzCX+HR2pV4U0dcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916624;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=8VoAyRmtkekdUB9LJ6n+73jQB/GMbC+oACTu2hgGm/w=;
	b=d9XEyeAp+1fTek5KVWmhlZ0djS8ZTBLZwZYIztinDfyZAm56yNH/yA9X7FM/pZwgRhKv
	 GAIuzOpVus+7JX8PwkgKK/LgsWh9IsFx3dz9z1jDlSaAPkn4dS4bhohjesrmri8SjLuQH
	 aBPsJK6CSn5rhcd50tZlDLdWIUhooEgqX0v0jrLODKC9wTn4XMV6F5zuNNeV1ncMBp3Ti
	 p9o+hX51unhcZHIfpq6nKp8vze1oJggOCwJlHbqM7RQowU+7rEHzkpOBNg5sAyVNzvnd4
	 ATXs5y5Fesw1Ss4eY0fKWR5smGE+g+akxuWTcKFhz1N8FZrmztL+XM3FB9os9gpdIkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ejfKeSyq;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="X0qRm4D/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAD7C606A33C
	for <iommu@lists.linux.dev>; Thu, 10 Dec 2026 15:30:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAD7C606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ejfKeSyq;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X0qRm4D/
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BADUbnx2509712
	for <iommu@lists.linux.dev>; Thu, 10 Dec 2026 15:30:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=8VoAyRmtkekdUB9LJ6n+73
	jQB/GMbC+oACTu2hgGm/w=; b=ejfKeSyqBznu3v38y9EHAogWuXGWISq9kAoIQB
	E3cVm5EQfDWEPV3I5BHzgrVn2x6BG8xrzAT7dCGW7vwiu9qZMufUkirwR+Y5fyTT
	H8DqsTULAvbfDOGPudFTfp0X+SV+VgW7kAlrnVOKdZOsHqdC61vfGwVcGqFKlHbu
	Zq2z0ExqV/b0vBkHAu1UOHgcPpiIa0ngJKUN138JX4VjwOsG+fhrE9GDSstlHVyY
	9IniVteZ4fCEOcQg6p/+rZYD5+ka+jF3DdEzyumN7Gv0zLQ5VbFJjKpyzC7cEK5N
	oMSjbQRuFI0GGHfjZeQRbiLP6HXlx5S+XqaI62nrIDfeyBpA==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfw1eggmp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Thu, 10 Dec 2026 15:30:22 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-99089f9591aso489001241.0
        for <iommu@lists.linux.dev>; Thu, 10 Dec 2026 07:30:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796916622; x=1797521422; darn=lists.linux.dev;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=8VoAyRmtkekdUB9LJ6n+73jQB/GMbC+oACTu2hgGm/w=;
        b=X0qRm4D/O77Ot2ragJfCEBKQi9Yf81frKniRldMVjZQA8DBtghmQO/H63DjTZqbXq7
         /3LC4xGFJrAVE1eFW5LxZp9f+goOCJw0+qXhwessIekbmJhdGZg52a1MDzW+u+5goNKb
         PUVlViH+9R5s8LVKZhT28fwLmqyWq92xdoPpGmjWjk4o2ux1LJQoiWDZWuN0TlCe33FC
         KH0vGJCDgROrWycxLGTk7NHxIAWnK2Omq3ynmCrGOPGHuiEyaFhwPzmadL7/Pel3w6Ee
         /XBcl7lneQjM1xpfLRjLw4eJu+UBmK8Ich4FWFLiBn6bion33yVoeBs/0VnIxPJosxFt
         k9lQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796916622; x=1797521422;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=8VoAyRmtkekdUB9LJ6n+73jQB/GMbC+oACTu2hgGm/w=;
        b=IK5rHSzRmlW7YoUhKnKVXTJiuY1iD68JbRLs6Rrz9j0gQTSmAZ0tzKl+Tdbx2xgJF7
         KtiuZyPCvKfWz0xLITruRuK/TfJWf7BR+ZE/iGJyIC6Vsg05QLdqivrFyzUq6nJyKyav
         6AwynXwxbsVtxIwAdSOlX/pFIaA7c0usY3eM3Jbv5gM2mQkVyPFzJxOxo21TTsN6NFby
         17R/ZAWXhRxYKMFixAUgPxXaQLbBhX18/30qV8PewUG10HJlSykfJb+9WIeOaOqCdBsA
         +PV+S7GFR7hZuFec0EVVOsmO0il5W/dNXHjvYr7iHQ9Gd5mESUxOd6Ap+/zdlYeP+ClA
         Ms+g==
X-Forwarded-Encrypted: i=1; AL+hErHKvHa8ejB0M0FlLl/8RJP3pWhH1fE94t9DpXoDU1V30Kh3NSGUsa3pQmnRyJUfcgfjn+Y+NQ==@lists.linux.dev
X-Gm-Message-State: AB4q+uHB/crKGiVwfN+d1FqkIoZsUcGFAUOxnHasliYuMn+E0JRY3oSO
	i26tJ8E/VDQsH4NOJuZQlMSQpcEnwFy3/ZevETXDpK1W518HjGCUsDf31joc/XRqrQ3+2Fkcgx2
	07dmfLJka2IDih9xgEYkwto6zMqLOTbby5CHf4hgNSnjkvF/25GRba0bzqw==
X-Gm-Gg: AZFdTZcnxEUHVkgGjt+Zm5dmOaC22MhuYifAYuCO000ykSoSt5Ahblh5WclrLnI5RBW
	jKhuVgAOwuzO5GYOR+8+pPdBAlEu7X8mOqENuaUVjjqpVBh5vpOmtI7xdcinB8pxvqf9oagCJsb
	KQLiwL0slxOOgVkEzWCd8JvzqU2L40IIRV2Kit11HtO2iAjnGw2FKOtJUtv5/SRhpDoQWpITMow
	AZiOWJYiNbutBNNcRan1Vff0WOcCJ1i6G8tt+FS+Lbx5X7b2TW6iOcWaWk+g2FlmIDSgKcEAcyn
	BXkC3Ft89HVXs9ykfQ/+DnO03qi8NAY6t77RT1N+Pev8IMnjOGcrbcXI9f2mRW6Q6ZpQ2R6deCI
	lUVVsnFBxPzgg32QCeQ6YcrR6sLk/rqv3LdKWeav61S739ZJ6/OttZAh+
X-Received: by 2002:a05:6102:2912:b0:7db:d7c:d5d5 with SMTP id ada2fe7eead31-7db488787f6mr3790444137.0.1796916621706;
        Thu, 10 Dec 2026 07:30:21 -0800 (PST)
X-Received: by 2002:a05:6102:2912:b0:7db:d7c:d5d5 with SMTP id ada2fe7eead31-7db488787f6mr3790385137.0.1796916620990;
        Thu, 10 Dec 2026 07:30:20 -0800 (PST)
Received: from [127.0.1.1] ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e167dce64dsm8656755f8f.15.2026.12.10.07.30.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 07:30:20 -0800 (PST)
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
Subject: [PATCH v2 0/2] drm/msm/a6xx: Set the GPU up again after
 hibernation
Date: Thu, 10 Dec 2026 17:30:09 +0200
Message-Id: <20261210-b4-drm-msm-a6xx-rsc-restore-hibernation-v2-0-8926bd171780@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42OWwrCMBBFtyL5dkqSan18uQ/pRx5TGzGNZtpSK
 d27SbsBYbhw4XLOzIwwOiR23c0s4ujIhS4Vud8x06rugeBs6kxyWQkuS9AHsNGDJw+qmiaIZCA
 i9SEitE5j7FSfGHAR8lRylDYdS7R3xMZNq+leb50G/UTTZ3xetC5Tvusro8i7zSr4/9ZRgIBSH
 nljz4iNrm6BqPgM6mWC90UKVi/L8gNAe7he9wAAAA==
X-Change-ID: 20261023-b4-drm-msm-a6xx-rsc-restore-hibernation-912730e2de2d
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Akhil P Oommen <akhilpo@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
        iommu@lists.linux.dev, linux-arm-kernel@lists.infradead.org,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=2833;
 i=abel.vesa@oss.qualcomm.com; h=from:subject:message-id;
 bh=Yalkq15dXK+7n9xL6j1NXquJj9jFkNJ4x5Pnnk8aJ7o=;
 b=owEBbQKS/ZANAwAKARtfRMkAlRVWAcsmYgBrGsWIleYmAdZD8KRLcBgiplg/9nM72cDu5PceA
 glutCicFguJAjMEAAEKAB0WIQRO8+4RTnqPKsqn0bgbX0TJAJUVVgUCaxrFiAAKCRAbX0TJAJUV
 VjGKD/0X+On3TuXq+976NYC7iQYQcyrhVSLfk0VDAWPEHtI0wwHECSYeSDsh47NIKj5ASGe+4Eh
 FAcLseeGYP04Ask1uk6Lk7o08qO6alWakrkJbgdrnZB2WENYP0549ez3oSCYaGPT3UyUjpstBaH
 ELYWIrmkD929RZ4nOB9AegQqmNMTyqiqVGQr9iuB5mW9HBMAMyHYh++Su8/xxOzY3utwyO0+ZkA
 PvgDsXPgekM8Fij4W7QzLkeHBqN/cv51gkql7HAP/uBcviRzrXL7j3eyBxdm6TQgNuhJC70m2uy
 p3xUOxRi3j0c0gKAIKD1cTkraF8o0fp00oUkdNOWV3hwX5/1XjrpOptpEL5TQkMUKj2z/zzlgt1
 X9vq9+bgUPMzf9pwlldJRb5Z97d5C0Ih3mb75b6Uzy60H+M20TFlo0DngvpADJzcXA2GUfiUtoo
 mjJKhmwB4JqZJXy08sHL0Coe+Ndx3ca/HzTSkupQFmlK627puzmqPcjUa/z9+cKS7auoDL341Rp
 Ym5OLcVlFcvb2c6OgknxL1I2oazk6njbkqkocGjpurnlWO34CM3GHvtr4Lk8MpIxgiS2l+WMkEE
 cR80w527Pu6BlMuZYo//DoPT8qDuP1QHGhGO9hvW1isnVoGi7B2S8+J1Qs6yo3AiAwLKR+BYSu2
 WBUbKK/2pjHzeBg==
X-Developer-Key: i=abel.vesa@oss.qualcomm.com; a=openpgp;
 fpr=6AFF162D57F4223A8770EF5AF7BF214136F41FAE
X-Authority-Analysis: v=2.4 cv=DLQacCNb c=1 sm=1 tr=0 ts=6b1ac58e cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=EZk6o64K8Jy0OVsj7LkA:9 a=QEXdDO2ut3YA:10
 a=TD8TdBvy0hsOASGTdmB-:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA2MSBTYWx0ZWRfX+EL+4c4siskf
 MHuXlawtXxa6jqygM//z+lThM2ncUrz6/X3mA9/9InT9yQQf8VSjZiI80pueW8AJ4/yepAg0ybU
 cNQOeGgi5ss96ZYrDzaexh1C3RzWR3M=
X-Proofpoint-ORIG-GUID: qSIN4s03DPqCuUIrU7oVfgyEYwewe-OS
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA2MSBTYWx0ZWRfX9nMBqDc2foqS
 0HW1rx7nxA05x9jMXDzIZHXK/jr1ZgUfbKFdekukLhdE6v75xXdPDEL3+mOzGWjF7KQj/D1/YQZ
 bGKoQTi/jAT+6OMYW18yT/PTldzVTg43VsFKQ8nd3yVzn8jG4xXFh9DGNxdS6ZvaOqWXqYtUR95
 VfsTF1PHff+kQi/BNLdmKsqZZit+43bMILFZ/98qV65JxwncE4j7P5MX8jS5oZOJ5ZdspCk8shC
 CzY8P5z8DgnQC4Is6ANL9Li/KzQBEYX/U/jIJpIdmLkiUkmIlS5qYImkF+TMyqT4axNc1Oie5WJ
 TgO3/yp2H0Px7pMwnX13l4IP2vSAdfj1xay90H3ROyS4ckRS/6iUB3vwDvu+l9ue5j7/rygH8H0
 wd7sZ7cGx8mH0cVbL81Jj1FRxDKIWknyBbM/eQ6RsOmkbrDLAINw0Gbt5W7y1B3tR4cyfCfcxUC
 T+HBHugnUDdHuziKPEw==
X-Proofpoint-GUID: qSIN4s03DPqCuUIrU7oVfgyEYwewe-OS
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 malwarescore=0 spamscore=0 bulkscore=0 priorityscore=1501
 suspectscore=0 clxscore=1015 lowpriorityscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100061

A hibernation image is restored after a power cycle, by a kernel that
may or may not have used the GPU. The restored kernel then resumes the
GMU as if nothing happened: it requests a wakeup from an RSC that was
never put to sleep, and relies on the secure init, the RSCC/PDC
sequences, the ACD state in the AOSS, the zap shader and the SMMU PRR
configuration still being there. The first GPU job then hangs.

The first patch programs the GPU PRR configuration again whenever the
SMMU is reset. The second one sets the GMU up again on restore. Since
the restore callbacks also run when hibernation is aborted, without a
power cycle, it decides on the RSC from its state in the hardware, and
only redoes what is harmless to redo otherwise.

Tested on the Glymur CRD (A8xx): hibernation with a power cycle,
chained hibernation, and hibernation aborted with pm_test=devices. The
GPU renders with vkcube after each of them, with no RSC, OOB or
hangcheck errors. The RSCC/PDC programming and the zap shader paths
are not exercised there, as the AOP sets the RSC up on A8xx and the
Glymur CRD does not use a zap shader.

Prepared with help from an LLM-based assistant.

Signed-off-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
---
Changes in v2:
- Add a patch programming the GPU PRR configuration again after an SMMU
  reset (Akhil).
- Skip GPUs with a GMU wrapper and drop the a6xx_gpu_power_cycled()
  wrapper (Akhil).
- Decide whether the RSC needs a wakeup from its state in the hardware,
  as the restore callbacks also run for an aborted hibernation, without a
  power cycle (sashiko).
- Program the RSCC/PDC sequences again on A6xx/A7xx and send the ACD state
  to the AOSS again (sashiko).
- Keep the zap shader state per GPU and load the zap shader again after
  a restore (Akhil, sashiko).
- Drop the RFC prefix.
- Link to v1: https://patch.msgid.link/20261103-b4-drm-msm-a6xx-rsc-restore-hibernation-v1-1-3250fd8eefb6@oss.qualcomm.com

---
Abel Vesa (2):
      iommu/arm-smmu-qcom: Program the GPU PRR again after a reset
      drm/msm/a6xx: Set the GMU up again when restoring from hibernation

 drivers/gpu/drm/msm/adreno/a6xx_gmu.c      | 167 ++++++++++++++++++++++-------
 drivers/gpu/drm/msm/adreno/a6xx_gmu.h      |   5 +
 drivers/gpu/drm/msm/adreno/a6xx_gpu.c      |  23 +++-
 drivers/gpu/drm/msm/adreno/a6xx_gpu.h      |   5 +
 drivers/gpu/drm/msm/adreno/adreno_device.c |  22 +++-
 drivers/gpu/drm/msm/adreno/adreno_gpu.h    |   2 +
 drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c |  93 +++++++++++-----
 drivers/iommu/arm/arm-smmu/arm-smmu-qcom.h |   3 +
 8 files changed, 249 insertions(+), 71 deletions(-)
---
base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a
change-id: 20261023-b4-drm-msm-a6xx-rsc-restore-hibernation-912730e2de2d

Best regards,
-- 

Abel

