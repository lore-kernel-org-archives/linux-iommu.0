Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797444730;
	b=zmkYLL1F+H+/OnpL/PSg6GoSbYv4+CvRn5ePPOy612xwjch+6BBhSR3OW4OFn1xo7+7/
	 AEpaXWikjhG9B1CEzrdVQ9UpxlWAJ3C/Ywipi58u7uCtGTPM7Kk5w+Hyy6caOdk2D2egm
	 2BZrrO/bC/b0FGTKo/mmyErSd0OHOIUdeYMT4pBWWylsI+Tll+CH94IbmJmmu7V8FxesE
	 0b0u0XbbAupDXPrbArR/NIYalSJte5XInHSScm9s7JzIGg1FBs24PZELWIUlUkhFCA0BI
	 efyc+2d9358CFsjRAHU8WC8CBHHa52pHUiJLZG8VdYWKMsUU3GmlQ+eJ0eh0IOTv3gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797444730;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=wVUJcXdFCASIixozb5wwxpQHMr6jBrxQ25ArEpW3RTM=;
	b=Cry9cfNMtWCUg1nayCu4jwrivpXLlX0JMIZIeqT4EiIDVKdBxi9Y/XfG+MJ4Pk7Yt/XA
	 KCSRtiFoRA+JpZ+KxCfVU6O/yrRJk3ly6J9/gyb5GG9xbdSSEhi3Yn1xlTTjUoIjH/g5L
	 DNpsNBIsgRxUWJA+Xbh+FjLtPEF9I0k/AOkImbZVG+Kws0Eu3kv+H908s29oa6h5WWwRQ
	 0m82pYKRXYMDDFpyiCXO6cbwhLGtAQL2ucWQhpaCKpPQF/tNFx/gxjqDf6TotZxMGAole
	 d8X0Ygf7h/aJxU2Md1/oDSCimm3qRCfprR7enkS/sxgJieZe1bpcbN4wAyTYpuRWC+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="J49/PwVm";
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4F1C9606A6A8
	for <iommu@lists.linux.dev>; Wed, 16 Dec 2026 18:11:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4F1C9606A6A8
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J49/PwVm
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8f0c6476ba5so674888b3a.2
        for <iommu@lists.linux.dev>; Wed, 16 Dec 2026 10:11:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797444717; x=1798049517; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wVUJcXdFCASIixozb5wwxpQHMr6jBrxQ25ArEpW3RTM=;
        b=J49/PwVmeEXOa4S21E3Y31zCP5xnYnptZlYfgp0FA1ohJs1yd3pyjvwY2qbtnkP0BA
         nVK8KyuDkN67Nv6KS56SKhWvNbJ7mhWMeBvchcdhMgvf7XGlYFtRmikiThOSTnlhf/7g
         +nu4IS1ZWYEF4kwwyP3HxG+p7on9tcB5pP7C2z9Zj//1zQnvXLMoDtVPQ1Abj5HHv7Gy
         dqkv/xH5pWyg9uu6l7pKqQS3s0cghkexdTOp+fJmfZI/hENAQDGGq8cSmizZChNyWS5j
         3R/DEJsp8ujEmYup4D4/MP+T/DBU96FxMfXslCx3rp79ScnemsfNsZDZsRHWVlVg0r6g
         atgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797444717; x=1798049517;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wVUJcXdFCASIixozb5wwxpQHMr6jBrxQ25ArEpW3RTM=;
        b=Uh0k9eOA5t1+02qYInlzHMczVhDC6ylUsHGFEF2Fb29rerp40tdfew5UzeY66Cvvvh
         5vXST7JOcnY1M2r9TGce1wzUVc/izohQ6qitYzlc9H/fWxx2QzL33hpb4voYLO6lEaAF
         rF0ug3Ak+2QxX0vMv8esQ4f+yRBl8lRv1tZWRIr+meJf+U7qdyufOed6oDL+SLa94BC4
         k7XRp5rlyBzhX6RQa4jkvH30d6fdG+IboE0C+Eml/GtlwbmFLBNYMfYOFVXw5WSAaIW8
         pnX2JvAVetEyFDD6CKN34YKPR0fBoKONuoCbBazSsIPJuITYoEMugq/2Po3nd75GXKRT
         50oQ==
X-Forwarded-Encrypted: i=1; AL+hErGYB4zknBSPCWN1OV9CoZ9H23jQpWH0HGbEO59KGziYwTrU7j/mQjfhrpu9RfQrRNNwyJKeFg==@lists.linux.dev
X-Gm-Message-State: AB4q+uE6DYSeBTvgIrwh2IsCqg8DQEFp0s/xFxtuPJ5tMjOXS/0Lix96
	SCkUrrVUfcGfOVUxgIOZYCeJ3P4RV+gS5gAcBYmYnO6tPc05unC7EL31
X-Gm-Gg: AZFdTZfiaIdCJaFyW4GF8h2wJ5P850cJaQa+wru7E+A/+GDBHYSu0gxxN3ODHIKrB8X
	7DqSap6rptC4IzAEAPafVuZiHd/oJkn4xgSwOaDZpuUi6BylElIcNcs51TrBBqB3i61Zlnl4EDi
	KfPqrPN5ikTQcCzKP10vAVFhvIHXi8Fyw589PyE+Pae7KlKqXRW/uoxUd0/D0BGuduyeeot+XnB
	LEkYRlYxVyRDgodPw91YAO4KIYLmqP4EGtyReZbei9BCSbV4m4FpvxOZ7/IqJ5EFI12sQribtqg
	4RRVefBRvCF/MdqSq4YqjAS9ORu2OYpd4Hwao/xjBSr98XbCYxliudILWcOMUMjpKYwai9QPsCo
	7Yq3DeOQhv9FOXuBbzWPxOApX+guE+MvuqR7xdPhxhQ+zLeJI+2sxGccUZeo1PmnHSlBvunzAN4
	HiK0PkhlWrnC3z42sgxtOlFyiLMqOfyvBbmhWv8VHmpWzvmJuUMuULVGYZB6VsmonUkVSg44gXg
	Hbtgg+qYju4G0gif2YJkA1YPCcdQeKLjbzS50qEqSRDmu7y9v/hjS/7iyfN2IWFLFYjTbYf4RNI
	rxvW6I+XOnBzW+7Z7O3okgD1mtkhShurgZT+8dDHhFIMGsGx
X-Received: by 2002:a17:90b:1c07:b0:3b5:c67f:1aad with SMTP id 98e67ed59e1d1-3b94c96d77bmr2798874a91.21.1797444716492;
        Wed, 16 Dec 2026 10:11:56 -0800 (PST)
Received: from localhost.localdomain ([2a09:bac5:55f0:25cd::3c4:16])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9352ef7e7sm11611360a91.13.2026.12.16.10.11.45
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 16 Dec 2026 10:11:56 -0800 (PST)
From: Ding Feng <dingf3ng@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>,
	David Hildenbrand <david@kernel.org>,
	Jason Gunthorpe <jgg@nvidia.com>
Cc: Yiming Qian <yimingqian591@gmail.com>,
	Keenan Dong <keenanat2000@gmail.com>,
	John Hubbard <jhubbard@nvidia.com>,
	Peter Xu <peterx@redhat.com>,
	"Liam R . Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Gerd Hoffmann <kraxel@redhat.com>,
	Vivek Kasireddy <vivek.kasireddy@intel.com>,
	Sumit Semwal <sumit.semwal@linaro.org>,
	=?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
	Philipp Stanner <phasta@kernel.org>,
	Kevin Tian <kevin.tian@intel.com>,
	Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	linux-mm@kvack.org,
	iommu@lists.linux.dev,
	dri-devel@lists.freedesktop.org,
	linux-media@vger.kernel.org,
	linaro-mm-sig@lists.linaro.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3] mm/gup: check write access in memfd_pin_folios()
Date: Thu, 17 Dec 2026 02:11:36 +0800
Message-ID: <20261216181137.9736-1-dingf3ng@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: iommu@lists.linux.dev
List-Id: <iommu.lists.linux.dev>
List-Post: <mailto:iommu@lists.linux.dev>
List-Help: <mailto:iommu+help@lists.linux.dev>
List-Subscribe: <mailto:iommu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:iommu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:iommu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

memfd_pin_folios() pins the folios of a shmem or hugetlbfs file without
checking that its caller may write to them. udmabuf and a writable
IOMMU_IOAS_MAP_FILE both let the pinned folios be written, yet neither
checks that the file is open for writing, and iommufd ignores the write
seals.

Treat every pin as a write and apply the checks of a new shared writable
mapping: EACCES if the file is not open for reading and writing or is
append-only, EPERM if it is sealed against writing. i_mmap_writable
stays raised for the duration of the call, so F_SEAL_WRITE cannot be
added before the folios are pinned. After that, memfd_add_seals() sees
the pins.

udmabuf exports a dma-buf that its importers may write, and already
refuses write-sealed memfds. For iommufd, a read-only
IOMMU_IOAS_MAP_FILE of a file that is not open for writing, is
append-only or is write-sealed now fails too.

memfd_luo_preserve_folios() does not use memfd_pin_folios(). It takes
its own references to hand the contents to the next kernel and never
writes through them.

Yiming Qian and Keenan Dong reported the iommufd case and sent a fix
there, where Jason Gunthorpe asked for the check to live in
memfd_pin_folios(). David Hildenbrand and Christian König asked for
every pin to count as a write.

The udmabuf case was found with the AI coding assistant Claude, which
was also used to write the patch and this text.

Fixes: fbb0de795078 ("Add udmabuf misc device")
Fixes: f4986a72d6e4 ("iommufd: Add IOMMU_IOAS_MAP_FILE")
Reported-by: Yiming Qian <yimingqian591@gmail.com>
Closes: https://ratatoskr.run/linux-iommu/2026/06/17098367/t
Reported-by: Keenan Dong <keenanat2000@gmail.com>
Closes: https://ratatoskr.run/linux-iommu/2026/06/17098367/t
Suggested-by: Jason Gunthorpe <jgg@nvidia.com>
Suggested-by: David Hildenbrand <david@kernel.org>
Suggested-by: Christian König <christian.koenig@amd.com>
Cc: stable@vger.kernel.org # 6.11.x
Signed-off-by: Ding Feng <dingf3ng@gmail.com>
---
v3:
- no flag: every pin is checked as a write, so udmabuf, iommufd and
  include/linux/mm.h are unchanged (Christian, David)
- EACCES for an append-only file (Sashiko) and, as in do_mmap(), for a
  file not open for reading
- argument checks run first (Sashiko)
- v2: https://lore.kernel.org/all/20261215142008.23424-1-dingf3ng@gmail.com/
- v1: https://lore.kernel.org/all/20261213005548.9685-1-dingf3ng@gmail.com/

Jason, this means a read-only IOMMU_IOAS_MAP_FILE fails for a file that
is not open for writing, is append-only or is write-sealed. QEMU's
iommufd backend maps every shared, fd-backed RAM block with
IOMMU_IOAS_MAP_FILE, readable only for read-only sections, so a guest
with memory-backend-file,share=on,readonly=on on tmpfs or hugetlbfs
would fail to map its devices. If that has to keep working, I'll bring
back v2's flag.

Based on next-20261211 and tested in QEMU. The udmabuf and iommufd
selftests give the same results with and without the patch: udmabuf
passes tests 1 to 5 and stops in the hugetlb test, and iommufd passes
236 tests, every file mapping test among them, and fails 5
(area_auto_iova in four variants and reserved_overflow).

I have more tests, which I can send privately. udmabuf refuses a file
not open for reading, a file not open for writing and an append-only
memfd with EACCES. iommufd refuses a read-only file with EACCES and a
file sealed with F_SEAL_FUTURE_WRITE or F_SEAL_WRITE with EPERM, and
F_SEAL_WRITE fails with EBUSY while a mapping pins the file. All pass
with the patch. Without it, the udmabuf cases and the read-only iommufd
case fail.

The check runs at pin time, so on an IOAS without a domain
IOMMU_IOAS_MAP_FILE still succeeds for a read-only file, and the error
comes when a domain is attached. An error from the ioctl itself would
need a separate check in iommufd.

Kernels before v6.11 have no memfd_pin_folios(), so udmabuf needs a
different fix there.

 mm/gup.c | 29 +++++++++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/mm/gup.c b/mm/gup.c
index ace9e68..6b920da 100644
--- a/mm/gup.c
+++ b/mm/gup.c
@@ -3598,6 +3598,24 @@ bool file_is_memfd_compatible(struct file *file)
 }
 EXPORT_SYMBOL_GPL(file_is_memfd_compatible);
 
+/*
+ * Applies the access and seal checks of a new shared writable mapping of
+ * @memfd. On success, i_mmap_writable is raised, so F_SEAL_WRITE cannot be
+ * added until the caller lowers it with mapping_unmap_writable(). After that,
+ * memfd_add_seals() fails with -EBUSY while the folios stay pinned.
+ */
+static int memfd_pin_writable(struct file *memfd)
+{
+	int seals = memfd_get_seals(memfd);
+
+	if (!(memfd->f_mode & FMODE_READ) || !(memfd->f_mode & FMODE_WRITE) ||
+	    IS_APPEND(file_inode(memfd)))
+		return -EACCES;
+	if (seals > 0 && (seals & F_SEAL_FUTURE_WRITE))
+		return -EPERM;
+	return mapping_map_writable(memfd->f_mapping);
+}
+
 /**
  * memfd_pin_folios() - pin folios associated with a memfd
  * @memfd:      the memfd whose folios are to be pinned
@@ -3620,6 +3638,11 @@ EXPORT_SYMBOL_GPL(file_is_memfd_compatible);
  * would be controlled by the userspace. This behavior is effectively the
  * same as using FOLL_LONGTERM with other GUP APIs.
  *
+ * The folios are pinned for writing, so the rules of a new shared writable
+ * mapping apply: the call fails with -EACCES if @memfd is not open for reading
+ * and writing or is append-only, and with -EPERM if it is sealed against
+ * writing.
+ *
  * Returns number of folios pinned, which could be less than @max_folios
  * as it depends on the folio sizes that cover the range [start, end].
  * If no folios were pinned, it returns -errno.
@@ -3648,6 +3671,10 @@ long memfd_pin_folios(struct file *memfd, loff_t start, loff_t end,
 	if (end >= i_size_read(file_inode(memfd)))
 		return -EINVAL;
 
+	ret = memfd_pin_writable(memfd);
+	if (ret)
+		return ret;
+
 	if (is_file_hugepages(memfd)) {
 		h = hstate_file(memfd);
 		pgshift = huge_page_shift(h);
@@ -3746,10 +3773,12 @@ long memfd_pin_folios(struct file *memfd, loff_t start, loff_t end,
 	} while (ret == -EAGAIN);
 
 	memalloc_pin_restore(flags);
+	mapping_unmap_writable(memfd->f_mapping);
 	return ret ? ret : nr_folios;
 err:
 	memalloc_pin_restore(flags);
 	unpin_folios(folios, nr_folios);
+	mapping_unmap_writable(memfd->f_mapping);
 
 	return ret;
 }
-- 
2.56.1

