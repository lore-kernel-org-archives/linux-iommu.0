Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.220
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796391130;
	b=C4yY60HDBuKMHEzOdj5CGZ7Ovw0ZAzRJeBGV8uc96Qj5RSMB4AVTaOrMKY0353JB3AER
	 WCYmCxcFD/lp1lGINK69zff9NDmSTigE+PAWZ9qozOu9NIrRjSNrLulFS1y4y8JT/ASfY
	 pYc0bLk8k4dVU3y/JM8u/3ZVP6R0De4g8x0yrstJRoBKd1QGoGiA6pFcguA43aYfPKdFc
	 V2pqQ4RAtCz24rpJ6+KyPrD5kmiE5ovAJ2o7I22UAjzv/iNu2BB2V1QyWMknqmzjy8vX5
	 nS6I1ZnJboLm1rXKludrDJIxBcm5ulkHgrfgHxgQN3ABzsdIuac/c00NQ8FQ79psWag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796391130;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=N35iJXXzHgtLyZFnASmQr34nbhhlPzHcAErIraT8g9U=;
	b=LT6ZVd7ApP4jptp04vdqWkpAHifE5lgDRRuIB6hgXQs9B4cPUtpxGaE5tD/Vww7sleca
	 iaLWdQDmiCqaRmNSGyKUQ7KvdONt5Om+j/pDBd+Oa/EOrCFXp7KouZkNHD8pCVOs1Gw7o
	 lQKzPruLLDbC99F6zcDzGow3r5wmeORr6YpQ3dqp5KFd1E9SzctZnlsOdzekdLZM9Xi9T
	 Ibl2ETinSRb5vOobgBdJ7zEiQdI1jnBaZmb4pUCX9jv8xPblKbsSIyY9mSvWIhXv9xKht
	 eLjoFnh0CeWB7tv3a7ozhxag2HFc/vxUgtpojL2LxRyfGVw/j2rQRIcB1doQez+l2+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=r6+XOyY9;
	arc=none smtp.remote-ip=91.218.175.220
Received: from mta0.migadu.com (out-220.mta0.migadu.com [91.218.175.220])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A99C9606A686
	for <iommu@lists.linux.dev>; Fri,  4 Dec 2026 13:32:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A99C9606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=r6+XOyY9
X-Envelope-To: iommu@lists.linux.dev
DKIM-Signature: a=rsa-sha256; bh=my9uD77m6GcN68AmjCJD9CZcsoc5E1YQ7e4U/UNpkg0=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1796391127; v=1; x=1796995927;
 b=r6+XOyY9g+NgID34fQNi55/mBmuiK+3ItL2z17NMvMUsJm3Gy07MEnjXXYIzBBggA085p8KA
 VeQFYj95iw5zPUgQXwn6KnmA8KigyoWf+tqV6FXqIPe0/OaGv29cZHdsWYz2dS4LtBCWXZ9lgzm
 R2Hkxez+eVQ6QjoZ2r3XFl4Y=
X-Envelope-To: iommu@lists.linux.dev
Received: by smtp.migadu.com with ESMTPS id df975fd7877a1d81;
	Fri, 04 Dec 2026 13:32:07 +0000
X-Mizu-Trace-ID: df975fd7877a1d81
X-Migadu-Flow: FLOW_OUT
From: Andrew Jones <andrew.jones@linux.dev>
To: linux-riscv@lists.infradead.org,
	iommu@lists.linux.dev
Cc: linux-kernel@vger.kernel.org,
	tomasz.jeznach@linux.dev,
	jgg@ziepe.ca,
	jgg@nvidia.com,
	joro@8bytes.org,
	will@kernel.org,
	robin.murphy@arm.com,
	pjw@kernel.org,
	palmer@dabbelt.com,
	anup@brainfault.org,
	tglx@kernel.org,
	kevin.tian@intel.com,
	fangyu.yu@linux.alibaba.com,
	nutty.liu@hotmail.com
Subject: [PATCH v8 3/6] genirq/msi: Add msi_msg_set_addr_iova_offset()
Date: Fri,  4 Dec 2026 14:31:03 +0100
Message-ID: <20261204133106.664239-4-andrew.jones@linux.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204133106.664239-1-andrew.jones@linux.dev>
References: <20261204133106.664239-1-andrew.jones@linux.dev>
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

IMSIC's MSI targets are mapped into one contiguous IOVA range and only
the base IOVA is cached in the MSI descriptor. Add a variant of
msi_msg_set_addr() that takes the target's offset from that base.

Signed-off-by: Andrew Jones <andrew.jones@linux.dev>
---
 include/linux/msi.h | 25 +++++++++++++++++--------
 1 file changed, 17 insertions(+), 8 deletions(-)

diff --git a/include/linux/msi.h b/include/linux/msi.h
index a4613de11960..2f672a58bed8 100644
--- a/include/linux/msi.h
+++ b/include/linux/msi.h
@@ -303,22 +303,25 @@ static inline void msi_desc_set_iommu_msi_iova(struct msi_desc *desc, u64 msi_io
 }
 
 /**
- * msi_msg_set_addr() - Set MSI address in an MSI message
+ * msi_msg_set_addr_iova_offset() - Set MSI address in an MSI message
  *
- * @desc:	MSI descriptor that may carry an IOVA base address for MSI via @iommu_msi_iova/shift
- * @msg:	Target MSI message to set its address_hi and address_lo
- * @msi_addr:	Physical address to set the MSI message
+ * @desc:		MSI descriptor that may carry an IOVA base address for MSI via
+ *			@iommu_msi_iova/shift
+ * @msg:		Target MSI message to set its address_hi and address_lo
+ * @msi_addr:		Physical address to set the MSI message
+ * @iova_offset:	Offset of the target's page from the IOVA base address in the @desc
  *
  * Notes:
- *  - Override @msi_addr using the IOVA base address in the @desc if @iommu_msi_shift is set
+ *  - Override @msi_addr using the IOVA base address in the @desc plus @iova_offset
+ *    if @iommu_msi_shift is set
  *  - Otherwise, simply set @msi_addr to @msg
  */
-static inline void msi_msg_set_addr(struct msi_desc *desc, struct msi_msg *msg,
-				    phys_addr_t msi_addr)
+static inline void msi_msg_set_addr_iova_offset(struct msi_desc *desc, struct msi_msg *msg,
+						phys_addr_t msi_addr, u64 iova_offset)
 {
 #ifdef CONFIG_IRQ_MSI_IOMMU
 	if (desc->iommu_msi_shift) {
-		u64 msi_iova = desc->iommu_msi_iova << desc->iommu_msi_shift;
+		u64 msi_iova = (desc->iommu_msi_iova << desc->iommu_msi_shift) + iova_offset;
 
 		msg->address_hi = upper_32_bits(msi_iova);
 		msg->address_lo = lower_32_bits(msi_iova) |
@@ -330,6 +333,12 @@ static inline void msi_msg_set_addr(struct msi_desc *desc, struct msi_msg *msg,
 	msg->address_lo = lower_32_bits(msi_addr);
 }
 
+static inline void msi_msg_set_addr(struct msi_desc *desc, struct msi_msg *msg,
+				    phys_addr_t msi_addr)
+{
+	msi_msg_set_addr_iova_offset(desc, msg, msi_addr, 0);
+}
+
 int msi_domain_insert_msi_desc(struct device *dev, unsigned int domid,
 			       struct msi_desc *init_desc);
 /**
-- 
2.56.1

