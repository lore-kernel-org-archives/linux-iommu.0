Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=124.126.103.232
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798684262;
	b=o5qnPdwrj80nRN1UcEsEL4/lui9amQl07TLNpP9bGW1Ygmje7bEGyIqdFD4DGHLxBoT6
	 49F0ju5M7W1Xa0cov4BPSzs/6dVs/OlhtLb1SkV7nqFamJ5uuFFv8rv2Lwap7+4YYse4m
	 yLnC0k/iFhQliX2KP4Zl/Tj2h8TB2GaKjVuw8qwjsJ8KxLop06V2Lk/Hxd8dtIdqnqWtX
	 okx18ATBF1NBIK1VmjG/6IYFjvyzcz1f17He8by4+5BdR5s/4t5RF6HPQrWOU1kHVC8/0
	 TVG67xsNkwjBCnAmZrf0mFerzO916RaATbHF1se20A3u5GUTqgGffB2Pu30ZO+x3EeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798684262;
	h=DMARC-Filter:X-UUID:X-CID-P-RULE:X-CID-O-INFO:X-CID-META:X-CID-BVR:
	 X-CID-BAS:X-CID-FACTOR:X-CID-RHF:X-UUID:X-User:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aI9WBDtaLoYh9YtzX2kp8O0yBl8ginLsj2fLJHBr8/4=;
	b=jSVxYMB/rSWrOvkMsbuaJWDDBG16CRNj1+wbW5BVlVlhyTBlY55026IwHq++Qx0ZBe7a
	 ld7Vm7RXOgmNTfKJQW+CcKwQ18I+Ug12BlSJCQCy/UCY5MbHFWR3M/IsymiXaUKvnRamj
	 6w4nYI2NSayhV74kFgxfbj9B7RThDz/Kxq35K/67IIzgJ99n61wsFT+CZXPGc4nBs/I/I
	 c8zA4jtI2Eb0V/W99LwGuk7SiR1S4fqmz/Kl/UeiacF1gfyKWU9Hr0CHR81EQQLsNWqFj
	 hW+OBVk5W9bYQ4BEZxMl7Lh2Pw3+kV7lwF5tu7XNjjQFb3JDSGhm6U9fp/lGw+aCsiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kylinos.cn;
	spf=pass smtp.mailfrom=kylinos.cn;
	arc=none smtp.remote-ip=124.126.103.232
Received: from mailgw.kylinos.cn (mailgw.kylinos.cn [124.126.103.232])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BA06606A31F
	for <iommu@lists.linux.dev>; Thu, 31 Dec 2026 02:31:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BA06606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kylinos.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kylinos.cn
X-UUID: 3553f6ac04c211f29a56ed5b684f684d-20261231
X-CID-P-RULE: Release_Ham
X-CID-O-INFO: VERSION:1.3.19,REQID:4f620630-d4fe-4410-903b-f00dd4ded4f9,IP:0,U
	RL:0,TC:0,Content:0,EDM:0,RT:0,SF:0,FILE:0,BULK:0,RULE:Release_Ham,ACTION:
	release,TS:0
X-CID-META: VersionHash:7db8b62,CLOUDID:a3d5d06fdd8c8e010ecedc95994b1e71,BulkI
	D:nil,BulkQuantity:0,SF:102|865|898,TC:nil,Content:0|15|50|99,EDM:-3,IP:ni
	l,URL:0,File:nil,RT:nil,Bulk:nil,QS:nil,BEC:nil,COL:0,OSI:0,OSA:0,AV:0,LES
	:1,SPR:NO,DKR:0,DKP:0,BRR:0,BRE:0,ARC:0
X-CID-BVR: 2,SSN|SDN
X-CID-BAS: 2,SSN|SDN,0,_
X-CID-FACTOR: TF_CID_SPAM_SNR
X-CID-RHF: D41D8CD98F00B204E9800998ECF8427E
X-UUID: 3553f6ac04c211f29a56ed5b684f684d-20261231
X-User: xiongweimin@kylinos.cn
Received: from xwm-tianyi510pro-14imb.. [(10.44.16.150)] by mailgw.kylinos.cn
	(envelope-from <xiongweimin@kylinos.cn>)
	(Generic MTA with TLSv1.3 TLS_AES_256_GCM_SHA384 256/256)
	with ESMTP id 678926365; Thu, 31 Dec 2026 10:30:56 +0800
From: Xiong Weimin <xiongweimin@kylinos.cn>
To: David Woodhouse <dwmw2@infradead.org>,
	Lu Baolu <baolu.lu@linux.intel.com>
Cc: "Joerg Roedel (AMD)" <joro@8bytes.org>,
	Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	iommu@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH] iommu/vt-d: keep the full sample count in latency averages
Date: Thu, 31 Dec 2026 10:30:56 +0800
Message-ID: <20261231023056.1446089-1-xiongweimin@kylinos.cn>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The latency snapshot computes the average from a nanosecond sum and the
number of samples. lstat[i].samples is u64, but div_u64() accepts a
32-bit divisor. Multiplying the sample count by 1000 before the call
therefore truncates large divisors and reports an inflated average.

Divide by the full sample count first, then convert the result to
microseconds.

Tested by building drivers/iommu/intel/perf.o with Intel IOMMU debug
support enabled.

Fixes: 55ee5e67a59a ("iommu/vt-d: Add common code for dmar latency performance monitors")

Signed-off-by: Xiong Weimin <xiongweimin@kylinos.cn>
---
 drivers/iommu/intel/perf.c |    8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/drivers/iommu/intel/perf.c b/drivers/iommu/intel/perf.c
index bec98dcbb9ec..be3a0821425b 100644
--- a/drivers/iommu/intel/perf.c
+++ b/drivers/iommu/intel/perf.c
@@ -147,10 +147,12 @@ void dmar_latency_snapshot(struct intel_iommu *iommu, char *str, size_t size)
 				val = div_u64(val, 1000);
 				break;
 			case COUNTS_SUM:
-				if (lstat[i].samples)
-					val = div_u64(val, (lstat[i].samples * 1000));
-				else
+				if (lstat[i].samples) {
+					val = div64_u64(val, lstat[i].samples);
+					val = div_u64(val, 1000);
+				} else {
 					val = 0;
+				}
 				break;
 			default:
 				break;
