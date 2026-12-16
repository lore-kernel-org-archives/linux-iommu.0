Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=52.13.214.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415758;
	b=S50R9XX4+QcrXivBi2ZeZWFUoZ63tBFqtyOFjB9MqNMcDJ5rS1NBFGvXrMTnxyG8xMfo
	 IB3HsR91DgYvMtKAPD4zOajzamEeIKzp1zyKewk0sjadqRyVBDIpayosCMQpTXhQQttlf
	 qMDEY8nyRX8J2JbWzB67Ov5kwr/sYCexqYssDFOyVS9dpvyOUUXrDm+qvepQ/GUCJie/J
	 Zl2FdYpwq09Q8paeqGsVhW6VsfJGvns+jIX78f7eh0DUbyHA6n4y/BxKyD8uCFmO2v83z
	 XeQx7CxK74Z20290CTbazHXEcuyXAJe8TpjCYcaRqBU91sfK3NmtLV4t3McMxjphfzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415758;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:Received:Received:X-Farcaster-Flow-ID:Received:Received:
	 From:To:CC:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy;
	bh=0M1hPpHEiJ1+pX3ArWreLhq4vIawLmhJVk3SGyzCCgo=;
	b=Q9LBYxlnVOoIVEyadidDW7dIGtVJ6gen2gPw6wHT7w5s+7y77xMkfOea9bBmYr89npJx
	 pBbFHzcLo0XB1gcXbJLpLIeloDyPfc0zjOswSLqbWEHEa+Vy2XP5LPLYkYIr1D9bPyG5f
	 RwK0dLD5Dc8Yu7h7gGxIsM3eWLY1U78T9V2EFhfLEMprtSKu5oYJyd/roZhVTWWwjHt4m
	 LrEmh3PKAGHFqQn1SlmhKyTM7BdWVvjgukr0lDazpYEc8OKxxMzrKgc4IhGYr+6AK1tnx
	 IU5WCEe4/8d0I+P76r2nlzAGelAQ81QDd5SvFtrt1jvJEqxptMtV9aE91m0MzvOdaEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amazon.com;
	spf=pass smtp.mailfrom=amazon.de;
	dkim=pass header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=m+B7uTrp;
	arc=none smtp.remote-ip=52.13.214.179
Received: from pdx-out-005.esa.us-west-2.outbound.mail-perimeter.amazon.com (pdx-out-005.esa.us-west-2.outbound.mail-perimeter.amazon.com [52.13.214.179])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27D07606A31F;
	Wed, 16 Dec 2026 10:09:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27D07606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amazon.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=amazon.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=amazon.com header.i=@amazon.com header.a=rsa-sha256 header.s=amazoncorp2 header.b=m+B7uTrp
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=amazon.com; i=@amazon.com; q=dns/txt; s=amazoncorp2;
  t=1797415757; x=1828951757;
  h=from:to:cc:subject:date:message-id:in-reply-to:
   references:mime-version:content-transfer-encoding;
  bh=0M1hPpHEiJ1+pX3ArWreLhq4vIawLmhJVk3SGyzCCgo=;
  b=m+B7uTrpvSNTj1QRb7JMMd5tDkTnu+Ib7xgUnuuoCfSCcuLZqR3meJeq
   9adgXMoFli6a7Rhji9dQSW8a7yJwcyOb2lj2bQNTvUpTuPrfww21A4pE8
   67Aqvb+C4ZbLCBoogwrlqu2+p7MP8Uj+jl2ndk9LDUbko28+Ad4Mucqse
   e80ZjHxFfbANiChKMHPrT5ePYaD+P7ALn0dx5Ms5N9gmn1UcREmklSKBu
   PT0pj0vGUbu375Y0ROl3bRFnqeEXwe/0nxs6CHes4FvFyDW08q5hsSlJP
   ofrAsRIWPSh7IieDP1G+AXiJ+S38tXIt7AkNY9ZlftoUZ62J2Seb4iVg6
   g==;
X-CSE-ConnectionGUID: uvPa/o0nT6K6wNOqwjwB3w==
X-CSE-MsgGUID: OXtCk4UyTGyGYp/qnkC6yw==
X-IronPort-AV: E=Sophos;i="6.29,106,1794873600"; 
   d="scan'208";a="37097704"
Received: from ip-10-5-9-48.us-west-2.compute.internal (HELO smtpout.naws.us-west-2.prod.farcaster.email.amazon.dev) ([10.5.9.48])
  by internal-pdx-out-005.esa.us-west-2.outbound.mail-perimeter.amazon.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 10:09:14 +0000
Received: from EX19MTAUWB002.ant.amazon.com [205.251.233.111:14426]
 by smtpin.naws.us-west-2.prod.farcaster.email.amazon.dev [10.0.48.71:2525] with esmtp (Farcaster)
 id c9d18cbd-135e-4bbb-963d-944d059615c7; Wed, 16 Dec 2026 10:09:14 +0000 (UTC)
X-Farcaster-Flow-ID: c9d18cbd-135e-4bbb-963d-944d059615c7
Received: from EX19D001UWA001.ant.amazon.com (10.13.138.214) by
 EX19MTAUWB002.ant.amazon.com (10.250.64.231) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 10:09:12 +0000
Received: from ip-10-253-83-51.amazon.com (172.19.99.218) by
 EX19D001UWA001.ant.amazon.com (10.13.138.214) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA) id 15.2.2562.57;
 Wed, 16 Dec 2026 10:09:08 +0000
From: Alexander Graf <graf@amazon.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Arnd Bergmann
	<arnd@arndb.de>
CC: The AWS Nitro Enclaves Team <aws-nitro-enclaves-devel@amazon.com>,
	Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>, Marek Szyprowski
	<m.szyprowski@samsung.com>, Robin Murphy <robin.murphy@arm.com>,
	<linux-kernel@vger.kernel.org>, <linux-doc@vger.kernel.org>,
	<iommu@lists.linux.dev>, Paolo Bonzini <pbonzini@redhat.com>, "Stefano
 Garzarella" <sgarzare@redhat.com>, Stefan Hajnoczi <stefanha@redhat.com>,
	Andrew Morton <akpm@linux-foundation.org>, David Hildenbrand
	<david@kernel.org>, Mike Rapoport <rppt@kernel.org>, <diapop@amazon.com>,
	<mancio@amazon.com>, <mknaust@amazon.com>, <nh-open-source@amazon.com>,
	<kvm@vger.kernel.org>, <virtualization@lists.linux.dev>, <linux-mm@kvack.org>
Subject: [PATCH v2 23/40] nitro_enclaves: Add the device add command
Date: Wed, 16 Dec 2026 09:54:59 +0000
Message-ID: <172a22aa494a239275e66c00befe39d49b3d34a7.1797067767.git.graf@amazon.com>
X-Mailer: git-send-email 2.47.1
In-Reply-To: <cover.1797062402.git.graf@amazon.com>
References: <cover.1797062402.git.graf@amazon.com>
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
Content-Type: text/plain
X-ClientProxiedBy: EX19D031UWA002.ant.amazon.com (10.13.139.96) To
 EX19D001UWA001.ant.amazon.com (10.13.138.214)

In preparation to support Nitro Sandboxes, which allow the parent to
back arbitrary virtio devices, add the command definition for adding
devices to a slot.

The device add command specifies the virtio device shape (type, nr VQs,
features, config space), but also allows to specify backing ranges for
DMB or SHM regions.

The full response with the device information is part of the info page
at the returned offset.

Signed-off-by: Alexander Graf <graf@amazon.com>
---
 drivers/virt/nitro_enclaves/ne_pci_dev.h | 88 ++++++++++++++++++++++++
 1 file changed, 88 insertions(+)

diff --git a/drivers/virt/nitro_enclaves/ne_pci_dev.h b/drivers/virt/nitro_enclaves/ne_pci_dev.h
index f43a89810117d..8bc0c34b38c98 100644
--- a/drivers/virt/nitro_enclaves/ne_pci_dev.h
+++ b/drivers/virt/nitro_enclaves/ne_pci_dev.h
@@ -163,6 +163,7 @@
  * @SLOT_ADD_BULK_VCPUS:	Add a number of vCPUs, not providing CPU ids.
  * @SLOT_ADD_INFO_PAGE:		Give a slot the info page, a memory region the
  *				device writes.
+ * @SLOT_ADD_DEVICE:		Give a slot a device the enclave will drive.
  * @SLOT_POOL_DONATE:		Donate one page of parent memory to the slot
  *				pool.
  * @SLOT_POOL_SHUTDOWN:		Give the whole slot pool back.
@@ -188,6 +189,7 @@ enum ne_pci_dev_cmd_type {
 	SLOT_ADD_BULK_VCPUS	= 11,
 	/* 12 is a command this driver does not implement. */
 	SLOT_ADD_INFO_PAGE	= 13,
+	SLOT_ADD_DEVICE		= 14,
 	SLOT_POOL_DONATE	= 16,
 	SLOT_POOL_SHUTDOWN	= 17,
 	SLOT_POOL_BASE_DONATE	= 25,
@@ -335,6 +337,73 @@ struct slot_add_info_page_req {
 	u64	info_size;
 };
 
+/**
+ * NE_MAX_VQS_PER_DEVICE - Highest number of virtqueues one device may have.
+ */
+#define NE_MAX_VQS_PER_DEVICE		(64)
+
+/**
+ * NE_MAX_BACKING_RANGES - Highest number of memory ranges one device may be
+ *			   backed by.
+ */
+#define NE_MAX_BACKING_RANGES		(4)
+
+/**
+ * struct ne_backing_range - One run of enclave memory a device works out of.
+ * @phys_addr:	Physical address of the run, in the parent's address space.
+ * @size:	Size, in bytes, of the run.
+ */
+struct ne_backing_range {
+	u64	phys_addr;
+	u64	size;
+};
+
+/**
+ * struct ne_vq_wiring - How the enclave reaches one virtqueue of a device.
+ * @msix_vector:		Interrupt vector the device raises for the queue.
+ * @notify_index:		Index the enclave writes to notify the device.
+ * @msix_entry:			Entry in the enclave's interrupt table holding
+ *				@msix_vector.
+ * @doorbell_offset:		Offset of the queue's doorbell in the device's
+ *				doorbell window.
+ */
+struct ne_vq_wiring {
+	u16	msix_vector;
+	u16	notify_index;
+	u16	msix_entry;
+	u16	doorbell_offset;
+};
+
+static_assert(sizeof(struct ne_vq_wiring) == 8);
+
+/**
+ * struct slot_add_device_req - SLOT_ADD_DEVICE request.
+ * @slot_uid:			Slot unique id mapped to the slot to give the
+ *				device to.
+ * @device_type:		Type of device to give the slot.
+ * @num_vqs:			Number of virtqueues the device has, at most
+ *				NE_MAX_VQS_PER_DEVICE.
+ * @device_features:		Feature bits the parent offers the enclave for
+ *				the device.
+ * @config_size:		Number of bytes of @device_config the device
+ *				reads.
+ * @num_backing_ranges:		Number of entries of @backing_ranges the
+ *				device reads, at most NE_MAX_BACKING_RANGES.
+ * @device_config:		Type-specific configuration of the device.
+ * @backing_ranges:		Runs of enclave memory the device works out of.
+ */
+struct slot_add_device_req {
+	u64	slot_uid;
+	u32	device_type;
+	u32	num_vqs;
+	u8	device_features[64];
+	u32	config_size;
+	u32	num_backing_ranges;
+	u8	device_config[64];
+	struct ne_backing_range backing_ranges[NE_MAX_BACKING_RANGES];
+} __packed;
+static_assert(sizeof(struct slot_add_device_req) <= NE_SEND_DATA_SIZE);
+
 /**
  * struct slot_pool_donate_req - SLOT_POOL_DONATE and SLOT_POOL_BASE_DONATE
  *				 request.
@@ -410,6 +479,15 @@ struct slot_pool_mem_donate_req {
  *				slot out of.
  * @limits.reserved14:		SLOT_POOL_GET_LIMITS. Bytes the device writes as
  *				zero.
+ * @add_device:			Fields SLOT_ADD_DEVICE fills.
+ * @add_device.device_uid:	SLOT_ADD_DEVICE. Unique id of the new device.
+ * @add_device.num_vqs:		SLOT_ADD_DEVICE. Number of entries of wiring
+ *				the device wrote to the info page.
+ * @add_device.reserved12:	SLOT_ADD_DEVICE. Bytes owned by other
+ *				commands.
+ * @add_device.vq_wiring_offset:	SLOT_ADD_DEVICE. Offset into the info
+ *				page at which @num_vqs entries of struct
+ *				ne_vq_wiring start.
  */
 struct ne_pci_dev_cmd_reply {
 	s32	rc;
@@ -445,6 +523,12 @@ struct ne_pci_dev_cmd_reply {
 			u16	slots_per_donation;
 			u16	reserved14;
 		} limits;
+		struct {
+			u64	device_uid;
+			u32	num_vqs;
+			u32	reserved12;
+			u64	vq_wiring_offset;
+		} add_device;
 	};
 };
 
@@ -454,6 +538,10 @@ static_assert(offsetof(struct ne_pci_dev_cmd_reply, start.enclave_cid) == 16);
 static_assert(offsetof(struct ne_pci_dev_cmd_reply, alloc.slot_uid) == 8);
 static_assert(offsetof(struct ne_pci_dev_cmd_reply, alloc.mem_regions) == 32);
 static_assert(offsetof(struct ne_pci_dev_cmd_reply, info.slot_uid) == 8);
+static_assert(offsetof(struct ne_pci_dev_cmd_reply, add_device.device_uid) == 8);
+static_assert(offsetof(struct ne_pci_dev_cmd_reply, add_device.num_vqs) == 16);
+static_assert(offsetof(struct ne_pci_dev_cmd_reply,
+		       add_device.vq_wiring_offset) == 24);
 static_assert(offsetof(struct ne_pci_dev_cmd_reply, info.enclave_cid) == 16);
 static_assert(offsetof(struct ne_pci_dev_cmd_reply, info.mem_regions) == 32);
 static_assert(offsetof(struct ne_pci_dev_cmd_reply, info.mem_size) == 40);
-- 
2.47.1

