Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798112908;
	b=we5hMnZzjGIswxmCrtax9gD8I7O+N+W8mNC6L7vjlUFFxevy5azlbPfaes13O5N+L9B2
	 tyBgL01dB6FaehcXySSoQz/ESkz9gE/1imHCPA0Vz7VfDhyCTGdofytFqjlbmfiqFa+4j
	 kCoEWbbEJHNGIEZ1wqRaBpMg9vTEIvfzjJDPq+5B5giaywBVI8bfdS33Ub2QXhw9blSxn
	 DK6vtSK/r88PK853uLGOX7hIHLwZKtmRoPA52y2hHenRJAkAcBgniXaSMTJ58ZxrUbQfQ
	 nCBNoXxtLf318zG1K/HJSkJm5z8yVoXOo4f7Fyr8Ojrf5rPn/uPJqQvlElmo6Aucrdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798112908;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=9dnAbQfuklhQTy5hPFGNdihrcWavhQVW0mlIP/jZdso=;
	b=BhH/L5Pcb+R5SUEoJS4DWpwhpiT6C7rTdVef/JIG/8H1rtp4DcwK3w2NxEPee6cQ62uk
	 gaWmxGtXgajr6eNpfv/cGK1QHGeFWhVoBdKI7EvMTEqvEBWtXZzObPH+p4faJvAwx/BZo
	 CQOs53qehQmIIxMlx22BCPZdeErrTWLpjn5uUZvvzvsjl3kLVMW9WYCFtl5mzuV/JSOFd
	 a2JL7Vm+1CZnXIiASdJCxrz+Ugl5E37cA7SNZpL2f0fJuOzpACpyJhxep4aEgaqb5E93w
	 klXXW3VuHUekcFQy97Sm6hMVtBZsQpaHTS+kiWCAjoe0pAMbcB4WIBJRCZCHU2MxfDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WktlQfAu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OwDglCov;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6B4F606A320
	for <iommu@lists.linux.dev>; Thu, 24 Dec 2026 11:48:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6B4F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WktlQfAu;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OwDglCov
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO93WON1000252
	for <iommu@lists.linux.dev>; Thu, 24 Dec 2026 11:48:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=9dnAbQfuklhQTy5hPFGNdi
	hrcWavhQVW0mlIP/jZdso=; b=WktlQfAug6NUaAG78wX3wMtzmA+eyepmklLMtl
	XXYsNp/f/3lHCewu5Ue3UJoQuMyrAoYS0nutTnVO6gUSaUJajVZZ6akDgxjQOEUq
	KVaoQ28PTlMe0aF8BmpZ4kQJTb+64dz7Fygu+v8buzvn11FjI75SrhZto0zTGsLT
	hxabOjyO9pixcZ9vcFKTcFO+DTFlZahE05nWrS+7BXmBBgrVhQAA4KeYO3N9HJEn
	6RfYCEiLUJb2ZXluKxo6YpakuFTvNe7qiNghL762mIRlFXGxianLVPoFFWWJRZ4j
	xHh0qie5f1EwlAMpVTkMdBZAwupCDIphpcd517kedgadhXKw==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrmamtmue-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <iommu@lists.linux.dev>; Thu, 24 Dec 2026 11:48:26 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-341eff9e381so2886095eec.1
        for <iommu@lists.linux.dev>; Thu, 24 Dec 2026 03:48:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798112906; x=1798717706; darn=lists.linux.dev;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=9dnAbQfuklhQTy5hPFGNdihrcWavhQVW0mlIP/jZdso=;
        b=OwDglCov8snQkKwSHSkieRkJ0N//VDgxr2wJH5HsGBwZT+njJ9NH4bAz0x9uPGMVpM
         fuBQoXf56rErRwq9Ub/v2Vd/eBkg1EM0kpqI7KUt44oxVgWs10J93g2b8iWzeH/04s9B
         rb0SXr/sgYHK4rX6E0kuV1sYZ7bZwUlVU/vix2R6xW6Yb5LXRe21btlMwLLM7oMXIzem
         AjLsFqZyvuUC6hRgeNUwoZX6ICfLjStDWwqVRGlFkQvWrvRFi3HSKU2Eq+N1B43Rrt90
         H7JD4yjn6/D3B9TfLXzBgaD1TZRw1vr18zAoB32fAR4+C7HajLNyZwt+pRFWSsCCimtr
         5UPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798112906; x=1798717706;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=9dnAbQfuklhQTy5hPFGNdihrcWavhQVW0mlIP/jZdso=;
        b=R+ol2ew9YM5vL+hfU6E9eCNlZOBguLx5Yl5KpEX8fjnTp06eVByjirHbI2hsT1H6wB
         uoqeoyyY2A71fW3lukoz8H04AJQFRFXjuC2c1cfnWE8AnOYjNXv8Wp2mrGcln5ToVUCR
         TQNZNZ2tfXbbJfuYFqnS48su++u9HhCLPNACUK34nFRYWIwpY9aoybhQTy0Je9MFi/2A
         pfixO0gh8ZJ7wsJCkqvIIvVxuhjYEd6d1jlumLMoUkyugASYzzb8MNNcaDLFbUrdWBl8
         /m4tFAUz6K0g95LKN0poP7W7xq5VTdU/baoae9jOY7rKSEUCPi1wTLh3dGDwPJA5ykWX
         lvkA==
X-Gm-Message-State: AB4q+uH3D9g4nrULauOXjSpanwNuBTS6fdRY5/DuVZPJE/K1SCLBldI7
	azcKWvSXgYDaRm87TGxdgIWFKHjHSmKkrmRU0uC8YKcIotrJ0aBzKNnPOs+O6g1XA85oyqJR51v
	mWzWSKaAe7Crx7bbJl27L1ntAlVfiaIAcxUc/EQTNiHnWL47ee9iWhJlN3g==
X-Gm-Gg: AZFdTZclJD1dnZJ+I/eDIg/swLjcvGfikwtD+CmicS/wI2Zg/TSu+UzwXvAwamFfTtS
	wSjYZvJ+B3s85vm3EKW+psXA2tEc0F4zpfODt9GaVOPjB1cBdTg22dO+BlEhmrDH6kAYDkY3laG
	HF2kKJX24MtkLuTKYm5PlC/BaPzs8wbf0/FGevqnKECO0kEeVNKQnaTKx+lSlL0I0W72NP+GlUn
	Mf8kFi527Me27/BSbdE6oJv+dBI5G89XnzYUAHZ/2erj38jPr/YpU6CKuAJ48rqrYRjqhx7hhcq
	AAJvJSJZ6itOoOcU4hx+yGlUVzWh5CtsEkY238eek9SNP/3ewkAhqMbPlUhVjese7kssSnJfcSS
	mQCPkjuLA7ypeM0d4QiiRXWjY6/tnzpAVJ1sstmak5/K4JybGrSzs9Pg4Qyme9+IMCCIpRrZLjI
	VM19jrMAQa32kAPbTnUJQ=
X-Received: by 2002:a05:7301:e81:b0:38a:7078:1c21 with SMTP id 5a478bee46e88-38b277ea270mr12733085eec.20.1798112905603;
        Thu, 24 Dec 2026 03:48:25 -0800 (PST)
X-Received: by 2002:a05:7301:e81:b0:38a:7078:1c21 with SMTP id 5a478bee46e88-38b277ea270mr12733033eec.20.1798112905052;
        Thu, 24 Dec 2026 03:48:25 -0800 (PST)
Received: from hu-vgarodia-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d1f6b7ad0sm6405806eec.12.2026.12.24.03.48.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 03:48:24 -0800 (PST)
From: Vikash Garodia <vikash.garodia@oss.qualcomm.com>
Subject: [PATCH v9 0/4] of_iommu: add support for "iommu-ranges"
Date: Thu, 24 Dec 2026 17:17:37 +0530
Message-Id: <20261224-add_iommu_ranges-v9-0-9bf2b7ef71c7@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAFkGLWsC/33OSQ6CMBQG4KuYri3pAB1ceQ9jCHSQJkK1lUZDu
 LuFFQt00+R/w/c6gWiCMxGcDhMIJrno/JCDPB6A6prhZqDTOQOCCMMYUdhoXTvf92MdlnaEVSm
 VpbZFgnGQ1x7BWPdeycs1587Flw+f9UJiS/UPlhhEkDJsqSS4wZSefYzFc2zuKo8V+QGLmfjWY
 TsOz06lkOUECWoq8sMRG4egHUdkR0tUCiY5bfnef+Z5/gJL1NrYRwEAAA==
X-Change-ID: 20261103-add_iommu_ranges-549cf3fb0867
To: "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Vasant Hegde <vasant.hegde@amd.com>,
        Suravee Suthikulpanit <suravee.suthikulpanit@amd.com>,
        Will Deacon <will@kernel.org>, Robin Murphy <robin.murphy@arm.com>,
        David Woodhouse <dwmw2@infradead.org>,
        Lu Baolu <baolu.lu@linux.intel.com>,
        Jean-Philippe Brucker <jpb@kernel.org>, Rob Herring <robh@kernel.org>,
        Saravana Kannan <saravanak@kernel.org>,
        Tomasz Nowicki <tomasz.nowicki@caviumnetworks.com>,
        Eric Auger <eric.auger@redhat.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Joerg Roedel <jroedel@suse.de>,
        Srinath Mannam <srinath.mannam@broadcom.com>,
        Oza Pawandeep <quic_poza@quicinc.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Bjorn Helgaas <bhelgaas@google.com>,
        Alex Williamson <alex@shazbot.org>,
        Marek Szyprowski <m.szyprowski@samsung.com>,
        Simon Song <xinmengs@nvidia.com>, Danilo Krummrich <dakr@kernel.org>
Cc: iommu@lists.linux.dev, linux-kernel@vger.kernel.org,
        virtualization@lists.linux.dev, devicetree@vger.kernel.org,
        kvm@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-media@vger.kernel.org,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org,
        Krzysztof Kozlowski <krzk@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Vishnu Reddy <busanna.reddy@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798112894; l=3869;
 i=vikash.garodia@oss.qualcomm.com; s=20241104; h=from:subject:message-id;
 bh=Vmccxr/JU99a4g23lIqcCJ85a0+fabiuO5x0C02eQ1s=;
 b=cj0oI2wqj/zeuVNky/OwUCSuDhNpV+bE/9MsN8C1CEbUnDawEsuvWtaPd0AbESoEBU8uQzWSW
 BhVMsF1TmIfCTQD+wzWvmIFHLFxtnfMsYSFsFIvwn8SzPfJz5epmACY
X-Developer-Key: i=vikash.garodia@oss.qualcomm.com; a=ed25519;
 pk=LY9Eqp4KiHWxzGNKGHbwRFEJOfRCSzG/rxQNmvZvaKE=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA0NiBTYWx0ZWRfX90kT/x76Utq2
 0ryEVvF4EIdiPnWoqQrBkJ6S3WwpilKhCsP8Ohw1ocVnv5xCJZzHUoPROc9G5xGCpJ4j6kQl73B
 YY8Np3Nb9w533pHoOGPUn5z0ITB0HOQ=
X-Authority-Analysis: v=2.4 cv=ULBIjyfy c=1 sm=1 tr=0 ts=6b2d068a cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=NEAV23lmAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=18qFwLbqBIf2JpEd1ngA:9
 a=QEXdDO2ut3YA:10 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-GUID: u2QiYdyJMwBfu9xJurU5Hsbwu1K6H2p2
X-Proofpoint-ORIG-GUID: u2QiYdyJMwBfu9xJurU5Hsbwu1K6H2p2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA0NiBTYWx0ZWRfX1S/VwHMsXARg
 4k8hjgXHELocKKR+M/MIoFX3I6vV9d81Uml1xDlFHeB3eAuwMpLIykdZthTrslYqtbNHqiaY9kO
 Jjty16gFrhhvMfxw+65trmEF9d016PNrTRs0Guv1LgY3s6cBkjFsLGc3eI56/s/PRDhLt7kfuv9
 v3ONBW4fbazUQ4H6d0367L+Lxw5BQHEWf+C838NaEV/jxoVbRx9Ch+O/m5RUI/D8myeh1Gvuxvx
 /PtjhuQw7SQzu+hs7aaQaoSZjQaqWZcFBz9K2JFo/dLyR4xUFgsCvDLscAyE2XeWmMzI64fa1BG
 xloPbzNIDdOOoQRUiCTVAgnTLejPKPTIZxIAhDTG+50N9ABG9ja0Jm17a9wtkgSMADUgdMiHRP7
 vDzfsiNWMAd0rODdXLJ1+rLHenBpvbhKVzo2lgOZVH6bTIY+TESeFSPEbQXn4xHVn0dhcBLJL1f
 JiQ2KM7yVZMO0hGcwDQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 clxscore=1015 adultscore=0 lowpriorityscore=0
 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240046

The series adds support for recently introduced property 
"iommu-ranges". It adds the required checks to error out for cases 
which are not following the schema definition.

Iommu-ranges was defined in schema with this PR
https://github.com/devicetree-org/dt-schema/pull/207

These changes are required for following clients
DCP display controller
https://lore.kernel.org/all/20261026-jshekhar-dcp-hlos-v2-0-7cf014efdee1@oss.qualcomm.com

fastrpc
https://lore.kernel.org/all/20261007-extended-mapping-v2-0-5dca3aa2c2d3@oss.qualcomm.com

Iris video
https://lore.kernel.org/all/20261103-vpu_iommu_iova_handling-v6-0-e4b6ad864f8f@oss.qualcomm.com

This patch series is being posted as revision v6 onwards, since the 
patches were initially part of the media series [1]. The patches were
moved out to get review comments from iommu reviewers, which was 
otherwise looking as a media series. Happy to move this back to media 
series if anyone have any concerns. 
[1] 
https://lore.kernel.org/linux-media/20260926-vpu_iommu_iova_handling-v5-0-0322ca5dc10c@oss.qualcomm.com

Dear IOMMU maintainers,

If there are no review comments, could you kindly apply the patches to a 
tree and share an immutable tag. Other media patches can proceed with 
that tag. Otherwise, if you prefer to have any other approach, kindly 
suggest.

Signed-off-by: Vikash Garodia <vikash.garodia@oss.qualcomm.com>
---
Changes in v9:
- Addressed handling of PROT (Will)
- Dropped iova_pfn() usage for handling pfn for IOVAs (Will)
  https://lore.kernel.org/all/20261223-remove_iova_pfn_helper-v1-1-86ba615ee43e@oss.qualcomm.com/
- Rebased on linux-next TOT.
- Link to v8: https://lore.kernel.org/r/20261120-add_iommu_ranges-v8-0-d90486973b73@oss.qualcomm.com

Changes in v8:
- Drop patch#4 to avoid ABI break (Krzysztof)
- Update commit description for #3 (Dmitry)
- Link to v7: https://lore.kernel.org/r/20261106-add_iommu_ranges-v7-0-5c0f72083e52@oss.qualcomm.com

Changes in v7:
- Move the "iommu-addresses" behaviour change ("reg" required, non-direct
  mappings rejected) into its own patch before the iommu-ranges patch (Bryan)
- Make OF_IOMMU depend on OF_ADDRESS and drop the #if guards (Rob)
- Use resource_size_t for the size in vfio_find_dma() (Sashiko)
- End the derived trailing reserved region at PHYS_ADDR_MAX - 1 to avoid
  overflow (Sashiko)
- Add a dma-iommu fix to protect the IOVA rbtree anchor on 32-bit with
  64-bit dma_addr_t (Sashiko)
- Use the "iommu/of:" prefix and fix the subject case
- Link to v6: https://lore.kernel.org/r/20261103-add_iommu_ranges-v6-0-361f3921a133@oss.qualcomm.com

Changes in v6:
- Addressed sashiko comments.
- Addressed comment from Bryan.
- Link to v5: https://lore.kernel.org/all/20260926-vpu_iommu_iova_handling-v5-4-0322ca5dc10c@oss.qualcomm.com/

---
Vikash Garodia (4):
      iommu/dma: Keep reserved regions below the IOVA rbtree anchor
      iommu: Use resource_size_t for reserved region length
      iommu/of: Make OF_IOMMU depend on OF_ADDRESS
      iommu/of: Add support for "iommu-ranges" on a device node

 drivers/iommu/Kconfig           |   2 +-
 drivers/iommu/amd/iommu.c       |   2 +-
 drivers/iommu/dma-iommu.c       |  29 +++++++----
 drivers/iommu/intel/iommu.c     |   2 +-
 drivers/iommu/iommu.c           |   2 +-
 drivers/iommu/of_iommu.c        | 112 ++++++++++++++++++++++++++++++++++++++--
 drivers/iommu/virtio-iommu.c    |   2 +-
 drivers/of/address.c            |   2 +-
 drivers/vfio/vfio_iommu_type1.c |   2 +-
 include/linux/iommu.h           |   4 +-
 include/linux/of_address.h      |   2 +-
 11 files changed, 136 insertions(+), 25 deletions(-)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261103-add_iommu_ranges-549cf3fb0867

Best regards,
-- 
Vikash Garodia <vikash.garodia@oss.qualcomm.com>

