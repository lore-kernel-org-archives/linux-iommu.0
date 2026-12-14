Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=13.77.154.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797285525;
	b=FIwFgfcJQmCCHBx8QzXHET48T4RIVDfNGmkQC1MsDYOhShXtKuNqaPW/QwmXp5+f2gNe
	 UjjxwQBfuBWKFDUUHR6WOCQLjubiW288KrqoGXu1oZFJmq2Z8KJ+eGqrytiKjMg3WfOjb
	 LU7KaK6rMN8u+XpayBAGzSzgjcvEKchldN8hjNDcVEfaaQ4sgbCW5AW/z2DFZtE4fpgyW
	 QIa098vmnraY2R2e3G88J2I8PShrl4bBv/F+hw+zCouOcnQLlhyYs2RVkSv7dfj3ORpWs
	 CR6/vXyrZlpB4VNsxzrgoUGpZ/xtaRpaACylZp5BEyGYt5Imv5lIERLIg/aW/c69eRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797285525;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Spam-Status:X-Spam-Checker-Version;
	bh=8ZyHY4dBH1FSZ56PsNOjYyLJr/juoU+D9Gy5+tGAu+w=;
	b=jJJhu3a892Ws5h5v2VKPxjauyiF7CPz33VASPVt9qPXDyIzWK41iue3lhLyttoYik6J8
	 4bxhrSA7ILmtamm9JTZ2I6WaEeRnLZBi9uyPeU2CLzzXbFyHLk+2m8JEOmHxFGebRypGV
	 y0oSIbuvbRgDaNAu7IHGgHL/8jY96eYL/tt0OO9RF9Jyd8MG9ys5fY32s7x+PlcyDsaAI
	 ldUrWFtPeM5f9PDpyT3bc5AEzUqwIGcxcfsuDUtUMQHA0ZreXpJtm2jCewhxyt86+Gceg
	 8zDqCtSq7OvqIIfb9iBsRg64hs/tz7V+/taStVD2FEj+/MUjlFxu4mtMmDVXpIdUiFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.microsoft.com;
	spf=pass smtp.mailfrom=linux.microsoft.com;
	dkim=pass header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=eDd4D5Mp;
	arc=none smtp.remote-ip=13.77.154.182
Received: from linux.microsoft.com (linux.microsoft.com [13.77.154.182])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C1E75606A324
	for <iommu@lists.linux.dev>; Mon, 14 Dec 2026 21:58:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1E75606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.microsoft.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.microsoft.com header.i=@linux.microsoft.com header.a=rsa-sha256 header.s=default header.b=eDd4D5Mp
Received: from administrator-PowerEdge-R660.corp.microsoft.com (unknown [167.220.2.7])
	by linux.microsoft.com (Postfix) with ESMTPSA id B040C20B7168;
	Mon, 14 Dec 2026 13:58:37 -0800 (PST)
DKIM-Filter: OpenDKIM Filter v2.11.0 linux.microsoft.com B040C20B7168
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linux.microsoft.com;
	s=default; t=1797285517;
	bh=8ZyHY4dBH1FSZ56PsNOjYyLJr/juoU+D9Gy5+tGAu+w=;
	h=From:To:Cc:Subject:Date:From;
	b=eDd4D5Mp8dKPrKgQnz9cby5ToSspbk7U9WHiBivRYPOyjZrPpXzhh3bgGh3tADQ+/
	 nTDTP23iuJgl2/zzgTMBlYIUKeiMo1YyeBPp1ZwReKSn7W4YXc5j2KF8N0d98dbiAl
	 QQoM0ZO3//lMUg/61cTDQji/cLJUQqcb3vn9Wu1g=
From: Jacob Pan <jacob.pan@linux.microsoft.com>
To: "iommu@lists.linux.dev" <iommu@lists.linux.dev>,
	linux-kernel@vger.kernel.org,
	Robin Murphy <robin.murphy@arm.com>,
	Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>,
	Jason Gunthorpe <jgg@nvidia.com>
Cc: jroedel@suse.de,
	mrathor@linux.microsoft.com,
	Zhang Yu <zhangyu1@linux.microsoft.com>
Subject: [PATCH] iommu/dma: Check deferred flush cap for DMA-FQ runtime transition
Date: Mon, 14 Dec 2026 13:58:43 -0800
Message-ID: <20261214215843.2413410-1-jacob.pan@linux.microsoft.com>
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

For IOMMU drivers do not support IOMMU_CAP_DEFERRED_FLUSH, sysfs
transition to DMA-FQ should be prohibited. Otherwise, it may cause null
pointer dereference when flush queue is used w/o driver provided
flush_iotlb_all(). One example is the hyperv pv iommu driver that
implements hypercall based map/unmap ops without direct IOTLB flush
control.

Fixes: a4fdd9762272 ("iommu: Use flush queue capability")
Signed-off-by: Jacob Pan <jacob.pan@linux.microsoft.com>
---
 drivers/iommu/dma-iommu.c | 11 ++++++++---
 drivers/iommu/dma-iommu.h |  5 +++--
 drivers/iommu/iommu.c     |  4 +++-
 3 files changed, 14 insertions(+), 6 deletions(-)

diff --git a/drivers/iommu/dma-iommu.c b/drivers/iommu/dma-iommu.c
index 78742aeba932..868f85d120f9 100644
--- a/drivers/iommu/dma-iommu.c
+++ b/drivers/iommu/dma-iommu.c
@@ -86,6 +86,9 @@ struct iommu_dma_msi_cookie {
 static DEFINE_STATIC_KEY_FALSE(iommu_deferred_attach_enabled);
 bool iommu_dma_forcedac __read_mostly;
 
+static bool iommu_domain_supports_fq(struct device *dev,
+				     struct iommu_domain *domain);
+
 static int __init iommu_dma_forcedac_setup(char *str)
 {
 	int ret = kstrtobool(str, &iommu_dma_forcedac);
@@ -331,11 +334,14 @@ static int iommu_dma_init_fq_percpu(struct iommu_dma_cookie *cookie)
 }
 
 /* sysfs updates are serialised by the mutex of the group owning @domain */
-int iommu_dma_init_fq(struct iommu_domain *domain)
+int iommu_dma_init_fq(struct iommu_domain *domain, struct device *dev)
 {
 	struct iommu_dma_cookie *cookie = domain->iova_cookie;
 	int rc;
 
+	if (!iommu_domain_supports_fq(dev, domain))
+		return -EOPNOTSUPP;
+
 	if (cookie->fq_domain)
 		return 0;
 
@@ -717,8 +723,7 @@ static int iommu_dma_init_domain(struct iommu_domain *domain, struct device *dev
 
 	/* If the FQ fails we can simply fall back to strict mode */
 	if (domain->type == IOMMU_DOMAIN_DMA_FQ &&
-	    (!iommu_domain_supports_fq(dev, domain) ||
-	     iommu_dma_init_fq(domain)))
+	    iommu_dma_init_fq(domain, dev))
 		domain->type = IOMMU_DOMAIN_DMA;
 
 	return iova_reserve_iommu_regions(dev, domain);
diff --git a/drivers/iommu/dma-iommu.h b/drivers/iommu/dma-iommu.h
index 040d00252563..208f952c46cf 100644
--- a/drivers/iommu/dma-iommu.h
+++ b/drivers/iommu/dma-iommu.h
@@ -15,7 +15,7 @@ int iommu_get_dma_cookie(struct iommu_domain *domain);
 void iommu_put_dma_cookie(struct iommu_domain *domain);
 void iommu_put_msi_cookie(struct iommu_domain *domain);
 
-int iommu_dma_init_fq(struct iommu_domain *domain);
+int iommu_dma_init_fq(struct iommu_domain *domain, struct device *dev);
 
 void iommu_dma_get_resv_regions(struct device *dev, struct list_head *list);
 
@@ -31,7 +31,8 @@ static inline void iommu_setup_dma_ops(struct device *dev,
 {
 }
 
-static inline int iommu_dma_init_fq(struct iommu_domain *domain)
+static inline int iommu_dma_init_fq(struct iommu_domain *domain,
+				    struct device *dev)
 {
 	return -EINVAL;
 }
diff --git a/drivers/iommu/iommu.c b/drivers/iommu/iommu.c
index b486b8bbd1fc..15fb580609ad 100644
--- a/drivers/iommu/iommu.c
+++ b/drivers/iommu/iommu.c
@@ -3277,7 +3277,9 @@ static ssize_t iommu_group_store_type(struct iommu_group *group,
 	/* We can bring up a flush queue without tearing down the domain. */
 	if (req_type == IOMMU_DOMAIN_DMA_FQ &&
 	    group->default_domain->type == IOMMU_DOMAIN_DMA) {
-		ret = iommu_dma_init_fq(group->default_domain);
+		gdev = list_first_entry(&group->devices,
+					struct group_device, list);
+		ret = iommu_dma_init_fq(group->default_domain, gdev->dev);
 		if (ret)
 			goto out_unlock;
 
-- 
2.43.0

