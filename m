Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797344424;
	b=TklqLS3S3jn7szDaL3n0Qum3MNVLIwGNgWD5dX9NyPGbssx11T4m8F1zzxp1HMouRwZT
	 u5viRJP9XE5oQKpOF0iCyqRS9He12DUu+yHk42j+UI7ExnpF+128C25L+CjxtXbBvPVG8
	 ls+c0jmAwkgap8Rc17s3pjQ4bQ10ycB0dvNcs8219bMFxMRqoUBryBAQ+l8O7EeIKADSo
	 S23sD5C1kAZMXQuhMCalPOgt/FKyyMbobCMrjn2Oo0Mq+kFa59OHvvsE3vUIwHG9aGlXw
	 3FL/xepuVh+4bxrwtEfIJv76Zm9KQlhyosImKhkzGMSjrrLjwO5c6n4CphzxlYE+f0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797344424;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4Qf+hP8VVbJcok98KdDOif9cAt6MUBhH468/IX9R+0g=;
	b=wX5JLJ1XyZSYO2Z+ysGumgsWDCocrZ2pB1EwLoVdsDaJ6gITkZ58dNyUWYtnIR41ZSFt
	 fCnmn+qhVo5Gig0tqBLkfonAEcQjMgPoNky08AcR0NCXjHSGCi/Ld0X1A93AitdlApnmH
	 Bznqj7/Y7BxBlmGR8B3qeJCNsbF8vHtSRjn3wL16laF3an5szdS08jM4IeBGVTak4vEx+
	 HR64YDFH8YkQNBOmaDsINcQ0TH28DsocKXJsiYWHOpqeDxrzGK98pIShNk4iIyLmOtkwF
	 XrkMFYX+UCZERwoQUWwWGp6Tjdir4tRYAcJwzAHooT/3Y3ImHWcfBC8AYVc9Sg4SLPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ABAlFWH3;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28F07606A334
	for <iommu@lists.linux.dev>; Tue, 15 Dec 2026 14:20:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28F07606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ABAlFWH3
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8c700d6cc0bso702013b3a.1
        for <iommu@lists.linux.dev>; Tue, 15 Dec 2026 06:20:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797344422; x=1797949222; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4Qf+hP8VVbJcok98KdDOif9cAt6MUBhH468/IX9R+0g=;
        b=ABAlFWH3zJfbeJMUnLuPO1JYVsHlj53yI3kVX188fOSQL8gzBqVZZ2JfBdDGOJPJdP
         Z3vjU10PLiME//pnNG+zxTlhW36eJcvpibI1l/uF/S4QQa4E+8+nsnuRLKNOKip2Lx8U
         UekfdUI6fytCRoyXpEoZPdUYBGGKo2/PczaWy+0FyJoz2+LISCoK2kuTfpp1vQAiaD//
         8J9LQRSBnOGsN+Cwa2JZXI32IAy6cP6idQT2X2q9W4RNd4TO7E/6+86+b9UyOPg0uRxB
         ET/cLdLBfh5wGFJlYfgcs84GvWOQa3GeBfufyMznYmA35HgDBLetwRplptmeWEpu9NfQ
         LVuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797344422; x=1797949222;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4Qf+hP8VVbJcok98KdDOif9cAt6MUBhH468/IX9R+0g=;
        b=nqbLHFFdaV0e9bpsPfO9VBmopS31iw0b9Rzm3ee1qhYdasS+lAIkCMq4+Vanmb2slS
         WWe7lYaxlY4cmxSXX75caijqaVsFT4Kgyy1X2MHXhRsnHiNRhlZ0YK/iBPv3j+qACyL6
         jnuEJlb3AGZ3Gl74yvPUA5//RX8UphS0qf/ykjSmFABoIrS9FwsZ3aIaRhkfno2U4cNz
         zTM35u9WFsnIX3USRgRVo+/abezK2C2SkX1m5U8nIUYSHEVdyeXML7u0mZCNpRVU8I7Y
         4oCcTXqBYQFeTIvrVQoYjUSZyVGSKwVEojypia4uuzQEwSatMlyo3HTaUVCjebnqYU7I
         dPNA==
X-Forwarded-Encrypted: i=1; AL+hErH+OLnAlXy4FtEPDnjzheP1oOsDo4prQFpZ5cm65Bj9Cd2ahe+00HBdOR1I3/JtWFyaI0c9ag==@lists.linux.dev
X-Gm-Message-State: AB4q+uHKgWKHCyNNEkvam8/V4QiFcRyLh265KxBsjwBMDhcRAkwyMV0V
	7KFWCrj1E4zpcpO/xZoXK7O6Rs/2KbVmITpmvCEKDSXL0sWdGVeqiOGh
X-Gm-Gg: AZFdTZerRPwku4qSoRSZ2dlj95JkIe0frqLWxrW/wNOvGyQRsJAKiLYJIn6Z8dpPm/4
	HgpDF8YQX6XgsqIOcziONVP0nPpDw6ijzKB1KElr6F5oFLFJZHS01KsD67JIxFOAtERIpOjYddb
	G6mmHys3P0WC0wZ1kv1hTpPvMq6tiV1mbH3mencCiguGzgkoWZ90wETVktij/EE8iw0A8aHZ2Av
	a2eLwN2L7u/CorEIfN5gqYoQF4saMmInWoew2jZClQV7sn8tb9fY80pF9Oy6ERaMcZlTGEPASz7
	0efEkOFlo5viUGIukG2QalTDOi53ynCX6I0z0dYNeNf9iBam66oF35jlpEDJxDu29WC5VCajgdb
	ukqesH+UH/gXF6u16XbJy7OjcjN8vXzhYAokobpzD7/XFHVJjjsV4VSB0sLfVn9nt68thlA5bEL
	hgfJOLMfQIBJMkEnrq/GmYfIrwulXn5K5zKVXOoQ1pmMwwBDPF6yOEDwXJmLAWe7AzyXkeyeMEg
	NMlPFFUs8sgbRSMgPyo7/YmKZbPSlMhVBJYMpZkdr1jGY0phJkS9HsySKHJ8KpEK9AW2QzTbLJH
	g16CFecKxm4Io/b0aTgwJFPIqQPMEA5acjNjKNgh0wTEkbDEpSA=
X-Received: by 2002:a17:90b:3ec8:b0:3ac:36c7:c144 with SMTP id 98e67ed59e1d1-3b931cfded8mr1502508a91.28.1797344422039;
        Tue, 15 Dec 2026 06:20:22 -0800 (PST)
Received: from localhost.localdomain ([2a09:bac5:55f0:137d::1f1:1d1])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934dbba1asm4473302a91.15.2026.12.15.06.20.11
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 15 Dec 2026 06:20:21 -0800 (PST)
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
Subject: [PATCH v2] mm/gup: check write access in memfd_pin_folios()
Date: Tue, 15 Dec 2026 22:20:06 +0800
Message-ID: <20261215142008.23424-1-dingf3ng@gmail.com>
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
Content-Transfer-Encoding: 8bit

memfd_pin_folios() pins the folios of a shmem or hugetlbfs file, but does not
know whether its caller is going to write to them. udmabuf does, and so does
iommufd for a writable IOMMU_IOAS_MAP_FILE. Neither of them checks that the
file is open for writing, and iommufd does not check the write seals.

Add a flag, MEMFD_PIN_WRITE, for callers that write. With it, the rules of a
new shared writable mapping apply: the call fails with EACCES if the file is
not open for writing, and with EPERM if it is sealed against writing.

Raising i_mmap_writable during the call keeps F_SEAL_WRITE from being added
before the folios are pinned. After that, memfd_add_seals() sees the pins.

Both users now refuse a file that is open read-only. iommufd still accepts
one for a mapping that is only readable.

memfd_luo_preserve_folios() does not call memfd_pin_folios(). It takes its
own references to hand the contents to the next kernel, and nothing writes
to the file through them.

Yiming Qian and Keenan Dong reported this for iommufd and sent a fix there.
In that thread Jason Gunthorpe asked for the check to be in
memfd_pin_folios(), and David Hildenbrand suggested a flag for it.

The udmabuf part was found with the AI coding assistant Claude. Claude was
also used to write the patch and this text.

Fixes: fbb0de795078 ("Add udmabuf misc device")
Fixes: f4986a72d6e4 ("iommufd: Add IOMMU_IOAS_MAP_FILE")
Reported-by: Yiming Qian <yimingqian591@gmail.com>
Closes: https://ratatoskr.run/linux-iommu/2026/06/17098367/t
Reported-by: Keenan Dong <keenanat2000@gmail.com>
Closes: https://ratatoskr.run/linux-iommu/2026/06/17098367/t
Suggested-by: Jason Gunthorpe <jgg@nvidia.com>
Suggested-by: David Hildenbrand <david@kernel.org>
Cc: stable@vger.kernel.org
Signed-off-by: Ding Feng <dingf3ng@gmail.com>
---
v2:
- memfd_pin_flags_t, a __bitwise type for the flag (David)
- the comment on MEMFD_PIN_WRITE says "may be written to" (David)
- the checks are in memfd_pin_writable(); the pinning code is unchanged,
  renamed to __memfd_pin_folios(), and memfd_pin_folios() wraps it. The
  kernel-doc moves down to the wrapper (David)
- the commit message says why memfd_luo needs no change (David)
- v1: https://lore.kernel.org/all/20261213005548.9685-1-dingf3ng@gmail.com/

Based on next-20261211. Tested in QEMU with the udmabuf and iommufd
selftests. With the selftests as they are, the results are the same with and
without the patch: udmabuf passes tests 1 to 5 and then stops in the hugetlb
test, and iommufd passes 236 tests, including all that map a file, and fails
5 (area_auto_iova in four variants and reserved_overflow).

I also have tests, which I can send to the maintainers privately. A read-only
file is refused with EACCES by udmabuf and, for a writable mapping, by
iommufd; iommufd still maps it readable. iommufd refuses a file with
F_SEAL_FUTURE_WRITE or F_SEAL_WRITE with EPERM for a writable mapping and maps
it readable, and F_SEAL_WRITE fails with EBUSY while a writable mapping pins
the file. All pass with the patch; without it, the read-only cases fail.

The check runs when the folios are pinned. From reading the code, an
IOMMU_IOAS_MAP_FILE on an IOAS without a domain still succeeds for a
read-only file, and the error comes when a domain is attached. If you prefer
the error in the ioctl, iommufd needs a check of its own as well.

Kernels before v6.11 have no memfd_pin_folios(), so udmabuf needs a
different patch there.

 drivers/dma-buf/udmabuf.c     |  3 +-
 drivers/iommu/iommufd/pages.c |  6 ++-
 include/linux/mm.h            |  8 ++-
 mm/gup.c                      | 98 ++++++++++++++++++++++++-----------
 4 files changed, 83 insertions(+), 32 deletions(-)

diff --git a/drivers/dma-buf/udmabuf.c b/drivers/dma-buf/udmabuf.c
index 0189374..b77ad3c 100644
--- a/drivers/dma-buf/udmabuf.c
+++ b/drivers/dma-buf/udmabuf.c
@@ -320,7 +320,8 @@ static long udmabuf_pin_folios(struct udmabuf *ubuf, struct file *memfd,
 
 	pgcnt = size >> PAGE_SHIFT;
 	end = start + (pgcnt << PAGE_SHIFT) - 1;
-	nr_folios = memfd_pin_folios(memfd, start, end, folios, pgcnt, &pgoff);
+	nr_folios = memfd_pin_folios(memfd, start, end, folios, pgcnt, &pgoff,
+				     MEMFD_PIN_WRITE);
 	if (nr_folios <= 0)
 		return nr_folios ? nr_folios : -EINVAL;
 
diff --git a/drivers/iommu/iommufd/pages.c b/drivers/iommu/iommufd/pages.c
index 7187a3f..dff0f04 100644
--- a/drivers/iommu/iommufd/pages.c
+++ b/drivers/iommu/iommufd/pages.c
@@ -836,6 +836,10 @@ static long pin_memfd_pages(struct pfn_reader_user *user, unsigned long start,
 	struct page **upages = user->upages;
 	unsigned long end = start + (npages << PAGE_SHIFT) - 1;
 	long nfolios = user->ufolios_len / sizeof(*user->ufolios);
+	memfd_pin_flags_t flags = 0;
+
+	if (user->gup_flags & FOLL_WRITE)
+		flags |= MEMFD_PIN_WRITE;
 
 	/*
 	 * todo: memfd_pin_folios should return the last pinned offset so
@@ -843,7 +847,7 @@ static long pin_memfd_pages(struct pfn_reader_user *user, unsigned long start,
 	 * if upages == NULL.
 	 */
 	nfolios = memfd_pin_folios(user->file, start, end, user->ufolios,
-				   nfolios, &offset);
+				   nfolios, &offset, flags);
 	if (nfolios <= 0)
 		return nfolios;
 
diff --git a/include/linux/mm.h b/include/linux/mm.h
index f5c9519..c719aa3 100644
--- a/include/linux/mm.h
+++ b/include/linux/mm.h
@@ -3637,9 +3637,15 @@ long get_user_pages_unlocked(unsigned long start, unsigned long nr_pages,
 		    struct page **pages, unsigned int gup_flags);
 long pin_user_pages_unlocked(unsigned long start, unsigned long nr_pages,
 		    struct page **pages, unsigned int gup_flags);
+
+typedef unsigned int __bitwise memfd_pin_flags_t;
+
+/* The pinned folios may be written to. */
+#define MEMFD_PIN_WRITE		((__force memfd_pin_flags_t)(1 << 0))
+
 long memfd_pin_folios(struct file *memfd, loff_t start, loff_t end,
 		      struct folio **folios, unsigned int max_folios,
-		      pgoff_t *offset);
+		      pgoff_t *offset, memfd_pin_flags_t flags);
 bool file_is_memfd_compatible(struct file *file);
 int folio_add_pins(struct folio *folio, unsigned int pins);
 
diff --git a/mm/gup.c b/mm/gup.c
index ace9e68..1b98aa9 100644
--- a/mm/gup.c
+++ b/mm/gup.c
@@ -3598,35 +3598,9 @@ bool file_is_memfd_compatible(struct file *file)
 }
 EXPORT_SYMBOL_GPL(file_is_memfd_compatible);
 
-/**
- * memfd_pin_folios() - pin folios associated with a memfd
- * @memfd:      the memfd whose folios are to be pinned
- * @start:      the first memfd offset
- * @end:        the last memfd offset (inclusive)
- * @folios:     array that receives pointers to the folios pinned
- * @max_folios: maximum number of entries in @folios
- * @offset:     the offset into the first folio
- *
- * Attempt to pin folios associated with a memfd in the contiguous range
- * [start, end]. Given that a memfd is either backed by shmem or hugetlb,
- * the folios can either be found in the page cache or need to be allocated
- * if necessary. Once the folios are located, they are all pinned via
- * FOLL_PIN and @offset is populatedwith the offset into the first folio.
- * And, eventually, these pinned folios must be released either using
- * unpin_folios() or unpin_folio().
- *
- * It must be noted that the folios may be pinned for an indefinite amount
- * of time. And, in most cases, the duration of time they may stay pinned
- * would be controlled by the userspace. This behavior is effectively the
- * same as using FOLL_LONGTERM with other GUP APIs.
- *
- * Returns number of folios pinned, which could be less than @max_folios
- * as it depends on the folio sizes that cover the range [start, end].
- * If no folios were pinned, it returns -errno.
- */
-long memfd_pin_folios(struct file *memfd, loff_t start, loff_t end,
-		      struct folio **folios, unsigned int max_folios,
-		      pgoff_t *offset)
+static long __memfd_pin_folios(struct file *memfd, loff_t start, loff_t end,
+			       struct folio **folios, unsigned int max_folios,
+			       pgoff_t *offset)
 {
 	unsigned int flags, nr_folios, nr_found;
 	unsigned int i, pgshift = PAGE_SHIFT;
@@ -3753,6 +3727,72 @@ err:
 
 	return ret;
 }
+
+/*
+ * Checks what a new shared writable mapping of @memfd would check. On success,
+ * i_mmap_writable is raised, so F_SEAL_WRITE cannot be added until the caller
+ * lowers it with mapping_unmap_writable(). Once the folios are pinned,
+ * memfd_add_seals() waits for the pins instead.
+ */
+static int memfd_pin_writable(struct file *memfd)
+{
+	int seals = memfd_get_seals(memfd);
+
+	if (!(memfd->f_mode & FMODE_WRITE))
+		return -EACCES;
+	if (seals > 0 && (seals & F_SEAL_FUTURE_WRITE))
+		return -EPERM;
+	return mapping_map_writable(memfd->f_mapping);
+}
+
+/**
+ * memfd_pin_folios() - pin folios associated with a memfd
+ * @memfd:      the memfd whose folios are to be pinned
+ * @start:      the first memfd offset
+ * @end:        the last memfd offset (inclusive)
+ * @folios:     array that receives pointers to the folios pinned
+ * @max_folios: maximum number of entries in @folios
+ * @offset:     the offset into the first folio
+ * @flags:      MEMFD_PIN_WRITE if the folios may be written to, or 0
+ *
+ * Attempt to pin folios associated with a memfd in the contiguous range
+ * [start, end]. Given that a memfd is either backed by shmem or hugetlb,
+ * the folios can either be found in the page cache or need to be allocated
+ * if necessary. Once the folios are located, they are all pinned via
+ * FOLL_PIN and @offset is populatedwith the offset into the first folio.
+ * And, eventually, these pinned folios must be released either using
+ * unpin_folios() or unpin_folio().
+ *
+ * It must be noted that the folios may be pinned for an indefinite amount
+ * of time. And, in most cases, the duration of time they may stay pinned
+ * would be controlled by the userspace. This behavior is effectively the
+ * same as using FOLL_LONGTERM with other GUP APIs.
+ *
+ * With MEMFD_PIN_WRITE, the rules of a new shared writable mapping apply:
+ * @memfd must be open for writing (-EACCES) and must not be sealed against
+ * writing (-EPERM).
+ *
+ * Returns number of folios pinned, which could be less than @max_folios
+ * as it depends on the folio sizes that cover the range [start, end].
+ * If no folios were pinned, it returns -errno.
+ */
+long memfd_pin_folios(struct file *memfd, loff_t start, loff_t end,
+		      struct folio **folios, unsigned int max_folios,
+		      pgoff_t *offset, memfd_pin_flags_t flags)
+{
+	long ret;
+
+	if (!(flags & MEMFD_PIN_WRITE))
+		return __memfd_pin_folios(memfd, start, end, folios, max_folios,
+					  offset);
+
+	ret = memfd_pin_writable(memfd);
+	if (ret)
+		return ret;
+	ret = __memfd_pin_folios(memfd, start, end, folios, max_folios, offset);
+	mapping_unmap_writable(memfd->f_mapping);
+	return ret;
+}
 EXPORT_SYMBOL_GPL(memfd_pin_folios);
 
 /**
-- 
2.56.1

