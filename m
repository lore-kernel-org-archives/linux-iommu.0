Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998330;
	b=AEyCWIVVlQTfUVx7TsXNfhfSSSI2sPlTLUXnaZZs1dv7NOozs7rX6qba4B/R9ny/R0mx
	 zjIywp4Q5jWls1pqCuVt7guax/3HBq/jidc7TCTPqIEAYBbDyByJ82E239ajTreMD2djg
	 2W7fQjcY/jPmudiPFBUz+RgKxK4MQwwUDQldZJx8CMPWDYuHBKqN/mW5CTezA9xuHCV8U
	 hwduSsTHVHZE3fp7U+i0Ad/9ywmoCrW58LBcWxkLWnKZOL/hoDyORIxPAPMQ9dNEa7MjR
	 4WYLYZHGtBgLricUAGUOk3AStyR62YK3vi+kmTO30pvQwdzqM68d4q+pNARICDfqWzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998330;
	h=DMARC-Filter:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:MIME-Version:X-Scanned-By:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Transfer-Encoding:content-type;
	bh=xAcElnnl1bgnk4bmS/WabBVHmfp2B5LmUXdxMESSK0M=;
	b=DcrupN+e9+vc0JWB3+zjSag0siXQ+Dfe2l2zXBg5cDlZ7uhMeWPBnIEHbwSMSaBtZ2U9
	 j3+J5hiYiwYigyqwCw+qiU1ZKydoZXk1OQv66p2iyam3vB3FoNgTszqbk84zEg6pfmAtu
	 pd7WYIFTOjD1cM7UmsaOMa+U4Nd7u4U1GyF0yfypGhee+nfyRk7pxsxv8z6D5281l1iy7
	 0iReX93hWWi7j/MwC95camAF0WelIPVJQBgfaKp28gvizZEyZvYTfd6WtNtNn/WBv/ppl
	 fU2H6Vxy0ywGAp6M3aYX83rvG1h4L5FWWhj3puPAz5JYlR1gmsDYIXJXLF/kX3zHc2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=io6JoL8l;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8746A606A329
	for <iommu@lists.linux.dev>; Fri, 11 Dec 2026 14:12:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8746A606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=io6JoL8l
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796998329;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=xAcElnnl1bgnk4bmS/WabBVHmfp2B5LmUXdxMESSK0M=;
	b=io6JoL8lyUQIHr2XjD4VGZycb641o2vh7XuEuVEa2S8mANutU1Ag58AdI36OcgH8gKehHu
	SMV3cPau/QBUijGiCBnEBRIMnY5FbZh8h/UEtt30KZ+RfMz8nivX6oYGbY27hRK3Rj3HuS
	uDEVrt+l02yZhxVT8sVQaxla+ShDY10=
X-MC-Rep: binary re single
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-292-b3ErIDx8MtuNqtnyV7TWcA-1; Fri,
 11 Dec 2026 14:12:04 +0000
X-MC-Unique: b3ErIDx8MtuNqtnyV7TWcA-1
X-Mimecast-MFC-AGG-ID: b3ErIDx8MtuNqtnyV7TWcA_1796998322
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id C50BC1955F6E;
	Fri, 11 Dec 2026 14:12:01 +0000 (UTC)
Received: from loberman-thinkpadp16gen3.rmtusma.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 06B1A1800352;
	Fri, 11 Dec 2026 14:11:58 +0000 (UTC)
From: Laurence Oberman <loberman@redhat.com>
To: baolu.lu@linux.intel.com,
	dwmw2@infradead.org,
	joro@8bytes.org,
	will@kernel.org
Cc: robin.murphy@arm.com,
	kevin.tian@intel.com,
	nirmal.patel@linux.intel.com,
	jonathan.derrick@linux.dev,
	iommu@lists.linux.dev,
	linux-pci@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mlombard@redhat.com,
	stable@vger.kernel.org
Subject: [PATCH] iommu/vt-d: Don't unassign cache tags for real DMA subdevices
Date: Fri, 11 Dec 2026 09:11:32 -0500
Message-ID: <20261211141132.635286-1-loberman@redhat.com>
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93
X-Mimecast-MFC-PROC-ID: CTPvlqoVSEzu9snSnYESFayKlu9nXRsLPYo-x8z0cM8_1796998322
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true

Devices behind Intel VMD are real DMA subdevices: their DMA carries the
requester ID of the VMD endpoint, so they share the VMD endpoint's
context entry and domain ID. dmar_domain_attach_device() returns early
for them, before context and PASID setup. Since commit 041be2717b19
("iommu/vt-d: Fix missed device TLB cache tag") moved
cache_tag_assign_domain() after ATS enabling, the assignment also sits
after that early return, so a subdevice never holds a cache tag
reference of its own.

device_block_translation() however calls cache_tag_unassign_domain()
for every device, subdevices included. IOTLB cache tags are matched on
domain ID, IOMMU and PASID only, not on the device. When a VMD subdevice
is detached, for example on hot-remove where the blocking release domain
is attached, the unassign matches the IOTLB tag taken by the VMD endpoint
and drops its only reference. The tag is freed, and from then on
cache_tag_flush_range() finds no tag for the domain: no IOTLB or
paging-structure cache invalidation is issued for any unmap in the
domain shared by every device behind the VMD. Re-adding the device does
not restore the tag, since attach again returns before assigning one.

The devices behind the VMD then DMA through stale translations. Reads
silently return wrong data, and DMA writes land in pages that have been
unmapped and reused, corrupting host memory. When a stale
paging-structure entry is hit instead, the result is a remapping fault
and a failed controller probe:

  DMAR: [DMA Read NO_PASID] Request device [20:05.5] fault addr 0xee7a6000 [fault reason 0x06] PTE Read access is not set
  nvme nvme1: I/O tag 28 (001c) QID 0 timeout, disable controller
  nvme nvme1: Identify Controller failed (-4)

iommu.strict=1 does not help, as there is no tag left to flush.
iommu=pt avoids the problem.

Reproduced on an HP Z6 G4 (Xeon Gold 6154, VT-d legacy mode) with four
NVMe drives behind VMD 0000:20:05.5, using a software remove and rescan
of one drive. After a single cycle, reads from all four drives returned
wrong data, including the three that were never removed. With the
intel_iommu tracepoints enabled, the remove shows:

  cache_tag_unassign: dmar1/dmar1 type iotlb did 2 pasid 0 ref 1

with no cache_tag_assign at rescan, and cache_tag_flush_range events for
did 2 drop from 20005 before the unassign to 0 after it.

Skip the unassign for real DMA subdevices, mirroring the attach path.
With this change the same test passes repeated remove/rescan cycles on
all four drives, no cache_tag_unassign is traced, and flushes for the
shared domain continue (44136 over three cycles).

An LLM was used to assist with troubeshooting and patch validation.

Fixes: 041be2717b19 ("iommu/vt-d: Fix missed device TLB cache tag")
Cc: stable@vger.kernel.org # v6.10+
Signed-off-by: Laurence Oberman <loberman@redhat.com>
---
 drivers/iommu/intel/iommu.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/iommu/intel/iommu.c b/drivers/iommu/intel/iommu.c
index 2e3b3ab216f8..7b6199cfff8b 100644
--- a/drivers/iommu/intel/iommu.c
+++ b/drivers/iommu/intel/iommu.c
@@ -2753,7 +2753,12 @@ void device_block_translation(struct device *dev)
 	if (!info->domain_attached)
 		return;
 
-	if (info->domain)
+	/*
+	 * Real DMA subdevices take no cache tag of their own on attach (see
+	 * dmar_domain_attach_device()). Unassigning one here would drop the
+	 * real DMA device's IOTLB tag, which the subdevices share.
+	 */
+	if (info->domain && !dev_is_real_dma_subdevice(dev))
 		cache_tag_unassign_domain(info->domain, dev, IOMMU_NO_PASID);
 
 	if (!dev_is_real_dma_subdevice(dev)) {

base-commit: 734bef548a96e8774d6eef5dfa2026c6edc4e80b
-- 
2.56.1

