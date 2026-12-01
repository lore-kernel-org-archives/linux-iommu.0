Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796140616;
	b=OAtUNoS/gOGK7o7wL0qgrx10hoVOS1qq5UJ0jKYNBZZcSKIvZfOtnOOvSgJ2z8Q4+DVO
	 8IjyGJpMUjJxKUsWDAXgrIiknxWeFX9bYBTtzrMehU5eO1kadmOav8F6awxOdb9CraMj3
	 fGAOWYP29Hcr7GDI7ZZBFpb4G6Vv0hEIojo4o0d4dwgdHwOhQOvb64jjAqTvSnKPhBFOW
	 ruVZeaWEwsqO8Fz1kE9zFvqiASvsGHMNBqN/C+xAK4XgNHbu2gpg3KruEey0NsqdmiJnR
	 7o9bvYuXDR5Y23l74G6g+ot4EjEGHZKIHeBox2ujbKWA8APoJJ5kVU/w5ObH9AfMgSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796140616;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Fv33X9BdN4wMlIycWQgoPSUAibjsITdasjB8iHqtYGo=;
	b=ZEs6vPbcS9oZi48tv3Bry2RsgGOR1RWJug0iexol70otBVuQQnY5T2Lnt7MCJ//X2eZW
	 moSFkghGV2slFrz4sKxlmkYFWPq+3/whn1t46ankVR8rmOknR9PUsvP/7cTQfy35m77Rw
	 r5ofPTK+Mzt9I8gn6DDhZcap5yP59wyamUsjy5+cN46/DtBIH9aEZkPr5KdinkFpTA5Y6
	 558LldL+HFvns+GJgdybP9dpzAlVlK/UiO2CTIspklhZV79/Z4a+n2Nannc5fHUe6p15r
	 FQu6n/KyJOPCrFACh9ZfN4Led2TDyiscPCEPqO6FnTGCpkScoz/D3gdHNG8UsytPlhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HyOvrIru;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UI7QltY5;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27562606A322
	for <iommu@lists.linux.dev>; Tue,  1 Dec 2026 15:56:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27562606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HyOvrIru;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UI7QltY5
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F7SAg2750190
	for <iommu@lists.linux.dev>; Tue, 1 Dec 2026 15:56:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=Fv33X9BdN4wMlIycWQgoPS
	UAibjsITdasjB8iHqtYGo=; b=HyOvrIru846e6TPLWX3va8uWfUgoaqltwY1yss
	8kO4DoAMZRu0vMGqbRZfBTF19MfvePsVMbKMVxFK5YxetTYhLL/ER3fD6QlQOUI2
	nlgyb2Lq7ZXPvI2mnpUEPGei0opwdxzQ9WCCzvKEIcQmCndBG8jzefYSRg1xDJuY
	IdpjqMNDwF6f79ooPyqocOTRv6+9+5X5ZmBgQKI9hAkbrsqSzRASN3M2h4J0Yoaz
	UIiDXgb2wKxOc8dxX4T0kiNsQUq9QJ8thIiMZ+c37xjBwj71lgLBaclkVmJPwqSo
	frm9qjrRcsXcgJnB6DCfZLfVKqXC2cdiZYfe6gUuCbBHjvNw==
Received: from mail-dl1-f72.google.com (mail-dl1-f72.google.com [74.125.82.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ke33ja2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Tue, 01 Dec 2026 15:56:54 +0000 (GMT)
Received: by mail-dl1-f72.google.com with SMTP id a92af1059eb24-1b5bbce6a34so1004999c88.1
        for <iommu@lists.linux.dev>; Tue, 01 Dec 2026 07:56:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796140614; x=1796745414; darn=lists.linux.dev;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Fv33X9BdN4wMlIycWQgoPSUAibjsITdasjB8iHqtYGo=;
        b=UI7QltY5BDMn/O8Djq0CjrekH8bNUFvdzQAaQNfv6P/mi8X43MG/sjAMWUcTRWn/Q6
         V4eHPnOlzTHBIu9wPNYIe+YPEHeqFFyj2MmYORiPskG2vaLfFpK7I1EG+O48teSKbduy
         PuPHz81pNWrvRpa9sL87dXRmy3vlG79TADJl3yFYAxr0NJtQHqg4gnTwd0i8F2H1XYwQ
         toHw+jdTQ3CkCapabs9ryLyk8cSoDHnFVUkAU85M1th0i5hm9pDh2PhkJ8ywbXB4uxQl
         6HRYG4E7VO7faJIH8rE8kU+g7ccnVKGmftOQUPQ1ArNoQB6J4HQsdddDnFdP+pQjU6IG
         /Hwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796140614; x=1796745414;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=Fv33X9BdN4wMlIycWQgoPSUAibjsITdasjB8iHqtYGo=;
        b=FnTSoHsQ70fswYSbZfSBShlKUaOutBa+3eBsW1vWJI8IcKCntqYwjsmLzHOzKpQE+U
         bZOIGKAbKNK/Z0Y52Qb0n1om9zEbqiqw5gQ3pJk8CIyzExamld9irHA9UEBI6F/kQ+3X
         ACUwpEodSWiaaG9BKf7iZ/1032PZ12T5aEcNjSue36yFbNCTr5+FszjEaTOVaKs4PDnW
         t58/pPEddKtM1EUwB5/8A96BvI3NLsSDmpJOK475Uy/MSQBy4HYvGo0XZOk3ABLadw7h
         y1vKP7KsjdRBmy0fwA5/MzmAGXWr/UQbEPOFcxHaGL5s35ypqzPoD8YtxlQk8UyGhDAS
         5IfA==
X-Gm-Message-State: APuU4Z+ITYII40TcTjC9ZtZYQ6iAexXYtlrgQ9gFJqv48tdmIN3yGngw
	9gbYoPZQphCNkX2XhMEO/y0d57M5rpn2Bt3hIRvTi/A3z4yOCvvHX7L9+hoRkftY1SChYTcI4Ad
	rQCM1Zjuvg4m5AMrzmD72H+Rppcuv4gIJXH1CsmWMffOjsmcre39aRB3f9A==
X-Gm-Gg: AZFdTZeF7m0TBO/b3SwrsupPbHEg9aRdLpdBMlB+uuY5eKjvLLM9FAwsFsK76IchYVs
	IvUFL+YevLZ0GMM+jAi4yYRY699yPcA0N2vvfelvehWS94sPcl4aN3ceF0jXC9rWMpUZa0xFzTU
	GmCdXA7sM6mUAd9SjnTfN/5PtOm4iCGidgwTNE7RyU+X9dKIezkcl94l2mKPB9Gh9OA6qRQjClp
	zbRay/TDhtds1hc988c5Jq4jKvOqkgyZj3WlpV2pjY0hp0Uw67ju8Y7sHT8Uvvytd1Gs0IdfbkT
	FlAEliX0hL3z0wRcCZMFYd+LozYy9n1sHU64ryHKnOGPldFa988n+6A7sCwBK0TMQuP4l8bumT2
	OZlLj7N7HLDNjWmgwLZyFYVpRGPrXUGe9GFyoOwkpQV2KLjR/YB2EUCdxv000DkXj/cYEANq6DQ
	CwoBIl
X-Received: by 2002:a05:701b:4513:20b0:14a:d8fe:3390 with SMTP id a92af1059eb24-1b5568cf65bmr35002451c88.32.1796140613399;
        Tue, 01 Dec 2026 07:56:53 -0800 (PST)
X-Received: by 2002:a05:701b:4513:20b0:14a:d8fe:3390 with SMTP id a92af1059eb24-1b5568cf65bmr35002415c88.32.1796140612440;
        Tue, 01 Dec 2026 07:56:52 -0800 (PST)
Received: from hu-bibekkum-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b556829d31sm140940656c88.9.2026.12.01.07.56.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 07:56:52 -0800 (PST)
From: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 21:26:33 +0530
Subject: [PATCH RFC] iommu/arm-smmu: allow per-impl capability override and
 prot masking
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
Message-Id: <20261201-vfio_non_coherent-v1-1-0e6f78e111bb@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIADDuDmsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIwND3bK0zPz4vPy8+OT8jNSi1LwSXfPEFNNES0sDixTDVCWgvoKi1LT
 MCrCZ0UpBbs5KsRDB4tKkrNTkEpBpSrW1AAtunid6AAAA
X-Change-ID: 20261201-vfio_non_coherent-7ad5a9908d1e
To: Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>
Cc: iommu@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org,
        Prakash Gupta <prakash.gupta@oss.qualcomm.com>,
        Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796140609; l=13573;
 i=bibek.patro@oss.qualcomm.com; s=20260617; h=from:subject:message-id;
 bh=QVfKl5aeDGGdY/KNrrrfIbHy8GAxMEfzvbpiqvdUY3g=;
 b=fbEGMOxYzvnSmJC3Cr88Jzp2rbAIWNqbUWs5iduOuFIjxO13DjCcDhHZkOcuJSjZ1WjtUuNQX
 h/vZjedFxbXCgOP35nRLQq/ctlwtOOa8dcxifDi4oAJgAS5W45gwVy1
X-Developer-Key: i=bibek.patro@oss.qualcomm.com; a=ed25519;
 pk=DkrbE5dhskZJmBAKR5LygWRsAydEOSN+T0/YxNYxDLM=
X-Proofpoint-ORIG-GUID: eVvDhclFMsFqVP9FoZV3QsnHM7Rv263S
X-Proofpoint-GUID: eVvDhclFMsFqVP9FoZV3QsnHM7Rv263S
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2MyBTYWx0ZWRfXwQ2ZNz2SBPXd
 ShUXv0IZxDNVzh30ncopI6SaAxPahVXzSZNPKHSa51jI3+To49n0jWzmRDGl6nvIYlc8ZzWzE6o
 dihdrHIN5dfVNH63rgaxD+nlf+dJesl0vrFgwx8oXrnM7o4QcrpwS65SD9oXOYicaQ9WiknFB9G
 cyJcMyION/+CpKB4DhmBhbqfEssN19Vn22HEqMYA2Ah3hoL1T+SvHtRBrtUpaWaWJPxjd6J1Lkt
 AMiDO3KxBFPOs8yKqB6pCr5c3BSzuiGqXH3G4fc9B2UfRHp66CBlYq/4uZRFFkjlMTiSj6nkTzD
 P/wE/wALAqWbhdoDq8SiHQfNwOR1T6fCBOj/eSlmTfLmIoqjGBdvTE6U81HsrAZ/j3HkmGPdVj5
 G9o9FiYDGihhbXlXe2FQ3ijET/Ttwvz4PY/KYiwzHrxkekzMGh8jVjYcQ3qf19dUoMLCuD2qoFj
 fnTsAe1Ph1joBGX8/yA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2MyBTYWx0ZWRfX50nqzKK1jWby
 dhRIrgoTyhL6iNDs0G3yRVdFRConRW3LE1XylakhBerWSI0vo0sGUe3dYTKW/vVn8D0kNV47Ssq
 XB8VE4bCObMFsQYp1Mj3KThWiHuiDWI=
X-Authority-Analysis: v=2.4 cv=H8BOUOYi c=1 sm=1 tr=0 ts=6b0eee46 cx=c_pps
 a=bS7HVuBVfinNPG3f6cIo3Q==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=NEAV23lmAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=8rWy6zfcAAAA:8
 a=mzfiGyNUOvXjAaVSeYIA:9 a=QEXdDO2ut3YA:10 a=vBUdepa8ALXHeOFLBtFW:22
 a=YjdVzJdQTyZRADMV7wFX:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 priorityscore=1501
 bulkscore=0 adultscore=0 impostorscore=0 clxscore=1015 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010063

An SMMU can expose non-coherent translation interfaces while cache
coherency is managed outside the IOMMU driver. Such instances do not set
ARM_SMMU_FEAT_COHERENT_WALK, causing arm_smmu_capable() to reject
IOMMU_CAP_CACHE_COHERENCY and preventing VFIO and iommufd binding.

iommufd also sets IOMMU_CACHE for its mappings. On a non-coherent
interconnect, io-pgtable translates this into Normal WB-RA-WA,
Inner-Shareable attributes that request snoops the interconnect cannot
provide.

Add implementation hooks for overriding capability queries and masking
unsupported protection flags. Apply the protection mask only when
ARM_SMMU_FEAT_COHERENT_WALK is absent, preserving the existing behavior
for coherent instances.

Wire the hooks into qcom_smmu_500_impl and mask IOMMU_CACHE for
non-coherent instances. Export arm_smmu_capable() for use as the default
fallback.

Signed-off-by: Prakash Gupta <prakash.gupta@oss.qualcomm.com>
Signed-off-by: Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>
---
On QCOM devices that are not DMA-coherent: the interconnect between 
the device and memory does not keep CPU caches and device-visible memory
consistent. Such a device can still support valid IOMMU translation
and isolation, but the current VFIO/iommufd capability check requires
IOMMU_CAP_CACHE_COHERENCY, which these devices cannot report, so they
fail to bind. This is not specific to any one userspace framework;
any userspace driver capable of performing the required cache
maintenance faces the same restriction.

                  USERSPACE  (setup, one-time)
    +---------------------------------------------------+
    |              Userspace device driver              |
    +---------------------------------------------------+
        Discover / request              Request DMA
        non-coherent mode                mapping
             |                              |
             +--------------+   +-----------+
                            |   |
                   ioctl(VFIO / iommufd)
  -------------------------|----- USER / KERNEL --------
                            v
      +-------------------------------------------------+
      | VFIO / iommufd device binding                   |
      |  - authorize userspace-managed coherency (*)    |
      |  - pin pages, build DMA mapping                 |
      +-------------------------------------------------+
                            |
                 Programs translation and
                 access permissions
                            v
                      +--------------+
                      |     SMMU     |
                      |  IOVA -> PA  |
                      +--------------+

      (*) Only required when the device is not DMA-coherent;
          coherent devices bind without this step.

              USERSPACE  (steady state, per operation)
    +---------------------------------------------------+
    |              Userspace device driver              |
    +---------------------------------------------------+
        CPU load/store +              (DMA proceeds using
        DC CVAC / DC CIVAC             the mapping built
        - no further ioctl             above)
             |                              |
             v                              v
      +----------------+          +----------------------+
      |  CPU / CPU     |          |  Device -> SMMU ->   |
      |  cache         |          |  memory (translated  |
      |                |          |  DMA access)         |
      +-------+--------+          +----------+-----------+
              |                              |
              +---------------+--------------+
                              |
                              v
                  +-------------------------+
                  |  Memory / interconnect  |
                  +-------------------------+

Where coherency needs to be applied:

 - Before the device reads CPU-written data (including descriptor
   fields), the CPU must clean those cache lines, ordered ahead of
   publishing ownership (e.g. before a doorbell write).
 - Before the CPU reads device-written data or status/descriptor
   updates, it must invalidate its stale cache lines over that
   region.
 - Cache-line-shared objects cannot be blindly cleaned or
   invalidated while a neighbor on the same line is device-owned.

How coherent DMA handles this inherently:

A DMA-coherent device sits on an interconnect that snoops CPU caches,
so hardware keeps the CPU-cache and device-visible views consistent
without software cache maintenance. "dma-coherent" in firmware
describes this hardware property; it does not create it, and
declaring it on hardware that lacks it suppresses required
maintenance and causes stale reads. Coherent DMA still needs memory
barriers around ownership handoff - only the cache clean/invalidate
step becomes unnecessary.

IOMMU_CACHE is a separate, page-table-level attribute: it tells the
IOMMU what memory type and shareability to encode in a mapping, not
whether the device's DMA is cache-coherent. It must not be set on an
interconnect that cannot honor those attributes, regardless of
whether the device is DMA-coherent.

Existing alternatives fall short of a native, isolated userspace
driver:

 - AF_XDP: DMA sync stays in the kernel driver path; no native
   userspace driver with direct device access.
 - Generic UIO: MMIO/interrupt access only, no VFIO/iommufd-style
   IOVA mapping and isolation ABI.
 - VFIO no-IOMMU and out-of-tree non-cacheable remapping both drop
   IOMMU isolation or rely on an unsuitable production ABI:
   (https://github.com/nxp-qoriq/dpdk-extras/tree/main/linux/kpage_ncache)

VFIO/iommufd is not merely a conduit to the SMMU. It is the only
kernel mechanism giving userspace an isolated, pinned DMA mapping,
it owns the IOMMU_CAP_CACHE_COHERENCY check that blocks binding
today, and it sets the IOMMU page-table memory-type attributes for
the mapping - a kernel-only operation independent of what userspace
later does for its own cache lines. Any per-device opt-in
authorization has to live in VFIO/iommufd's binding lifecycle for
the same reason: it is the only place that decides whether the
device is exposed to userspace at all.

This proposal -
1. Keeps IOMMU page-table-walk coherency kernel-owned, unrelated to
   device DMA coherency.
2. Targets the VFIO/iommufd binding check, which requires
   cache-coherent DMA operation even for a device that supports valid
   translated, isolated DMA. Removing the check alone is insufficient,
   since the kernel must still mask mapping attributes (such as
   IOMMU_CACHE) that the interconnect cannot honor.
3. Needs a handshake so the kernel confirms and authorizes userspace
   coherency handling per device, instead of silently assuming
   coherence.

The attached patch implements only the SMMU side of point 2 above:
the capability override and IOMMU_CACHE masking. It does not
implement the opt-in handshake of point 3, or any userspace-side
cache maintenance (the CPU/cache path shown above) - that remains the
userspace driver's responsibility once authorized, as illustrated
by the examples below. This RFC is asking for direction on that
handshake before it is written.

We are seeking feedback on an explicit, per-device opt-in model:
1. No change for devices/drivers using coherent DMA.
2. VFIO/iommufd exposes whether a device needs userspace-managed
   coherency.
3. Userspace explicitly requests and is authorized for that mode
   before binding.
4. Without authorization, today's behavior and failure mode are
   unchanged.
5. Once authorized, the userspace driver owns all DMA-buffer and
   descriptor cache maintenance for that device.

Two examples of the userspace-side mechanism (neither implements
this opt-in contract, and this RFC is not DPDK-specific):
 - DPDK stmmac PMD, ARM64 DC CVAC/DC CIVAC at ownership transitions,
   under review:
   https://lore.kernel.org/all/20261114145539.2470711-1-pkiran@qti.qualcomm.com/
 - enetfec (DPDK + UIO) cache maintenance:
   https://mails.dpdk.org/archives/dev/2025-October/325443.html

To conclude, the intended outcome is not a general coherency bypass.
It is a narrowly scoped, explicit, per-device contract that preserves
IOMMU translation and isolation while allowing an authorized userspace
driver to manage DMA-buffer coherency on hardware that cannot provide
coherent DMA transactions.
---
 drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c | 16 ++++++++++++++++
 drivers/iommu/arm/arm-smmu/arm-smmu.c      | 18 +++++++++++++++++-
 drivers/iommu/arm/arm-smmu/arm-smmu.h      | 24 ++++++++++++++++++++++++
 3 files changed, 57 insertions(+), 1 deletion(-)

diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
index 795e8ec7e8fa..264f554ea7d3 100644
--- a/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
+++ b/drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c
@@ -608,6 +608,20 @@ static int qcom_sdm845_smmu500_reset(struct arm_smmu_device *smmu)
 	return ret;
 }
 
+static bool qcom_smmu_500_capable(struct device *dev, enum iommu_cap cap)
+{
+	struct arm_smmu_master_cfg *cfg = dev_iommu_priv_get(dev);
+
+	switch (cap) {
+	case IOMMU_CAP_CACHE_COHERENCY:
+		if (!(cfg->smmu->features & ARM_SMMU_FEAT_COHERENT_WALK))
+			return true;
+		fallthrough;
+	default:
+		return arm_smmu_capable_default(dev, cap);
+	}
+}
+
 static const struct arm_smmu_impl qcom_smmu_v2_impl = {
 	.init_context = qcom_smmu_init_context,
 	.cfg_probe = qcom_smmu_cfg_probe,
@@ -623,6 +637,8 @@ static const struct arm_smmu_impl qcom_smmu_500_impl = {
 	.reset = arm_mmu500_reset,
 	.write_s2cr = qcom_smmu_write_s2cr,
 	.tlb_sync = qcom_smmu_tlb_sync,
+	.capable = qcom_smmu_500_capable,
+	.prot_mask = IOMMU_CACHE,
 #ifdef CONFIG_ARM_SMMU_QCOM_DEBUG
 	.context_fault = qcom_smmu_context_fault,
 	.context_fault_needs_threaded_irq = true,
diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu.c b/drivers/iommu/arm/arm-smmu/arm-smmu.c
index 798ab2ed5369..324a9e729112 100644
--- a/drivers/iommu/arm/arm-smmu/arm-smmu.c
+++ b/drivers/iommu/arm/arm-smmu/arm-smmu.c
@@ -1271,6 +1271,11 @@ static int arm_smmu_map_pages(struct iommu_domain *domain, unsigned long iova,
 	if (!ops)
 		return -ENODEV;
 
+	/* Non-coherent walkers cannot safely use cacheable page-table attributes. */
+	if (smmu->impl && smmu->impl->prot_mask &&
+	    !(smmu->features & ARM_SMMU_FEAT_COHERENT_WALK))
+		prot &= ~smmu->impl->prot_mask;
+
 	arm_smmu_rpm_get(smmu);
 	ret = ops->map_pages(ops, iova, paddr, pgsize, pgcount, prot, gfp, mapped);
 	arm_smmu_rpm_put(smmu);
@@ -1394,7 +1399,7 @@ static phys_addr_t arm_smmu_iova_to_phys(struct iommu_domain *domain,
 	return ops->iova_to_phys(ops, iova);
 }
 
-static bool arm_smmu_capable(struct device *dev, enum iommu_cap cap)
+bool arm_smmu_capable_default(struct device *dev, enum iommu_cap cap)
 {
 	struct arm_smmu_master_cfg *cfg = dev_iommu_priv_get(dev);
 
@@ -1416,6 +1421,17 @@ static bool arm_smmu_capable(struct device *dev, enum iommu_cap cap)
 	}
 }
 
+bool arm_smmu_capable(struct device *dev, enum iommu_cap cap)
+{
+	struct arm_smmu_master_cfg *cfg = dev_iommu_priv_get(dev);
+
+	if (cfg->smmu->impl && cfg->smmu->impl->capable)
+		return cfg->smmu->impl->capable(dev, cap);
+
+	return arm_smmu_capable_default(dev, cap);
+}
+EXPORT_SYMBOL_GPL(arm_smmu_capable);
+
 static
 struct arm_smmu_device *arm_smmu_get_by_fwnode(struct fwnode_handle *fwnode)
 {
diff --git a/drivers/iommu/arm/arm-smmu/arm-smmu.h b/drivers/iommu/arm/arm-smmu/arm-smmu.h
index 26d2e33cd328..edeb08fb33cf 100644
--- a/drivers/iommu/arm/arm-smmu/arm-smmu.h
+++ b/drivers/iommu/arm/arm-smmu/arm-smmu.h
@@ -455,8 +455,32 @@ struct arm_smmu_impl {
 	void (*write_s2cr)(struct arm_smmu_device *smmu, int idx);
 	void (*write_sctlr)(struct arm_smmu_device *smmu, int idx, u32 reg);
 	void (*probe_finalize)(struct arm_smmu_device *smmu, struct device *dev);
+	/**
+	 * @capable: Per-implementation override for iommu_cap queries.
+	 *
+	 * When set, arm_smmu_capable() calls this hook instead of the
+	 * default COHERENT_WALK / DEV_DMA_COHERENT feature check. The
+	 * hook receives the full arm_smmu_master_cfg so it can inspect
+	 * smmu->features (e.g. ARM_SMMU_FEAT_COHERENT_WALK) to decide
+	 * whether to override or delegate back to arm_smmu_capable().
+	 */
+	bool (*capable)(struct device *dev, enum iommu_cap cap);
+	/**
+	 * @prot_mask: IOMMU_* protection bits to clear in
+	 * arm_smmu_map_pages() before the flags reach io-pgtable.
+	 *
+	 * Applied only when ARM_SMMU_FEAT_COHERENT_WALK is absent on the
+	 * SMMU instance, so coherent platforms that share the same impl
+	 * are not affected. Non-coherent instances set IOMMU_CACHE here
+	 * to prevent arm_lpae_prot_to_pte() from selecting WB+IS
+	 * attributes on an interconnect that cannot honour them.
+	 */
+	int prot_mask;
 };
 
+bool arm_smmu_capable(struct device *dev, enum iommu_cap cap);
+bool arm_smmu_capable_default(struct device *dev, enum iommu_cap cap);
+
 #define INVALID_SMENDX			-1
 #define cfg_smendx(cfg, fw, i) \
 	(i >= fw->num_ids ? INVALID_SMENDX : cfg->smendx[i])

---
base-commit: 253f86660c1f882fbf554db5eaa34bc5d66dc7e8
change-id: 20261201-vfio_non_coherent-7ad5a9908d1e

Best regards,
--  
Bibek Kumar Patro <bibek.patro@oss.qualcomm.com>

