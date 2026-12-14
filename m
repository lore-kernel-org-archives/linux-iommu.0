Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.54.127.165
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797218170;
	b=0SiEH8im7CIwBC5yjpJUcC3HNBpPT15pQ3SjfJY6k3Gn1OTWxe3ktI7gA/EdmIhIiqht
	 Plx+w+Ei3fTusu54kB2uu9XCdkF9Ev5Eb9IHQN9c9zA72Q9Md5wN98eM4rHU4FM4MhDbK
	 NRHlM2tm2xWY6UnUxXcXaq3fgqrtksdIcAKgDiyixhy5bzeaoAkb4HNwwphxzvezVCR82
	 ANgzduBWUZ6SUJuR89Ju/IXWamjSsdcOBHbWk+G5+DfiSGWfMFLkeTj+BVp7Gp5//im17
	 aHSWbRIOHis3sOI2cFK6AICZM6nNOJaDfKXMIn2bbHy1SnvLRhxrvXK97j3nsIjC6wQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797218170;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Envelope-From;
	bh=TM2AimfxH6xKzVmO72/ndaBDG503/uav0C6vUOtyjM4=;
	b=DPMKshjHA6LLZBHPR7sdvrsugecgHuOXCThH+qtiO7jWudbYYDNPFkDxN5YRcbSmZOsK
	 CEBuABVSlqdv0dGKOFmrN6AtEcoF2Q202IsNDZYi8wEeNgNvgWmAFU/6ncrreOBrtyGyU
	 XXZL3O/WMoNQnnYZEIPvJMifvZ4rPlV0zGMKkJqusb4vxqO7JFYEjjUASqKe7GRyXFrQd
	 btQXRhgkXNt3CZnDx40nqt7lx6IkudbjuXzPFayZn0zRspBHbo2QmbE6I/bY5kMcZWy1r
	 UGvij1ungK1lhM5fRa+8+0fOjHGg4xba7bPunCtfCACbesNnSCNNAiLNhIT16v6VQAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=eltavine.com;
	spf=pass smtp.mailfrom=eltavine.com;
	arc=none smtp.remote-ip=198.54.127.165
Received: from out-2z4y-a165.jellyfish.systems (out-2z4y-a165.jellyfish.systems [198.54.127.165])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77EBE606A327
	for <iommu@lists.linux.dev>; Mon, 14 Dec 2026 03:16:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77EBE606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=eltavine.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=eltavine.com
Received: from localhost.localdomain (unknown [64.118.140.61])
	(using TLSv1.3 with cipher TLS_CHACHA20_POLY1305_SHA256 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA512)
	(No client certificate requested)
	by mail.spacemail.com (Postfix) with ESMTPSA id 4jnlgW4Xnbz2x98;
	Mon, 14 Dec 2026 03:15:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=eltavine.com;
	s=spacemail; t=1797218155;
	bh=TM2AimfxH6xKzVmO72/ndaBDG503/uav0C6vUOtyjM4=;
	h=From:To:Cc:Subject:Date:From;
	b=bqxNhDJg8iLqomJCcqI28wAUPWoLl49zM2qz+9FHDWbliRuRE13gVrpvk2LTi7Z58
	 Nim4StFR8AzwNtughRyebaMXAOHPBUweyy8qS5+gp+OjH+HMZaIQVPZ92y0ExsK9TO
	 C/d3peP4MDUDARgX5EzW/Qpj5UDPSQB94tE2wXj2zeYF0lBlRB6FfO3fxRjgdG4NDB
	 jptH/9q91lNhK7a/eXk/NmOUme2wHf3D6TADNOlirujsN2ts/VbvOjV0FGlBSyLPyE
	 mKQxfhD0vWUCCH0klfpK0+tigETvPpHI39vcOBZ09kFKn+iNZmttT3SuG+3O5fzG/1
	 JzbSGb+V+3iWQ==
From: eltavine <me@eltavine.com>
To: Jason Gunthorpe <jgg@ziepe.ca>,
	Kevin Tian <kevin.tian@intel.com>,
	Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>
Cc: Robin Murphy <robin.murphy@arm.com>,
	iommu@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] iommufd: Use wake_up_all() for destroy_wait in iommufd_put_object()
Date: Mon, 14 Dec 2026 11:15:47 +0800
Message-ID: <20261214031547.26538-1-me@eltavine.com>
X-Mailer: git-send-email 2.56.0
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
X-Envelope-From: me@eltavine.com

When iommufd_object_remove() waits in iommufd_object_dec_wait() for a
concurrent holder to call iommufd_put_object(), the waiter misses the
wakeup and stalls until the 60-second wait_event_timeout() expires.

iommufd_object_dec_wait() sleeps via wait_event_timeout() on
ictx->destroy_wait in TASK_UNINTERRUPTIBLE state, while
iommufd_put_object() calls wake_up_interruptible_all(), which only wakes
TASK_INTERRUPTIBLE tasks.

Use wake_up_all(&ictx->destroy_wait) in iommufd_put_object() so waiters
in iommufd_object_dec_wait() are woken when wait_cnt reaches zero.

Fixes: 6f9c4d8c468c ("iommufd: Do not UAF during iommufd_put_object()")
Cc: stable@vger.kernel.org
Signed-off-by: eltavine <me@eltavine.com>
---
 drivers/iommu/iommufd/iommufd_private.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/iommu/iommufd/iommufd_private.h b/drivers/iommu/iommufd/iommufd_private.h
index 86549f1e40..df06734d47 100644
--- a/drivers/iommu/iommufd/iommufd_private.h
+++ b/drivers/iommu/iommufd/iommufd_private.h
@@ -204,7 +204,7 @@ static inline void iommufd_put_object(struct iommufd_ctx *ictx,
 	 */
 	refcount_dec(&obj->users);
 	if (refcount_dec_and_test(&obj->wait_cnt))
-		wake_up_interruptible_all(&ictx->destroy_wait);
+		wake_up_all(&ictx->destroy_wait);
 }
 
 void iommufd_object_abort(struct iommufd_ctx *ictx, struct iommufd_object *obj);
-- 
2.43.0

