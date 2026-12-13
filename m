Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797123365;
	b=BbhgXPwl9bLFRfNU9HAhu8Kve0icWYym+xC8CpJ5yMCW08HiMWF6FfZ0D+rFnOvT898X
	 KH9pp8FCNvyx7RDFDXOd0yyRYWf+XliBb84N6JmzwCh388Q1vDqD8IHxnPw3jPaQfEu14
	 5StjZ9Txp3BdX8eRR4+gVe0x463MK6PGhl86Udy7P597ALJxXFOq7Chg+FyGH1Wgsaf5n
	 3bZ0STDsyzB6u69Zz8z4AMJEOXMvy7Sgw+XdtGg4uMDiJm9MJviZMyupLuORYt50xmv47
	 MXtm/PkGgLOV9LN+/PG7a08NqkBjvud12KWRIkeIpqkpw4zkez3qpqFDLJY5G5JzBhA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797123365;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zsJbjHv8QmFmb3uv91fcryEK4uhSKLPjYNcrAnRb4vU=;
	b=fZPTayMoW2OevHm/I14uq02z2BvoPnlYz0A2CdJukEMjL9f/crYkI4fcWemlwRJ5Z8kN
	 KWZo1tDLWmzTRJUiYztERQJgLv28yTq+PcLTambblZ1TMaAFK+FJ5cfiq2tnnV/SswGTK
	 jfkfEopWwRdEPIWDLG7X4NZaCqr8ORZVIps/7c2iQotcaiOBD5aFSliAuEmm2SD3zWZ+U
	 zqhVuzKsVDBhuVznyoqUPpHfQtWeJS84fp1fCqcgqbtFqgmn0Eo8uheu3H3vjybpR796B
	 whif/HeIhuxFY0fov26sB6aY4hkqASp9BYpYc8bT9TfXCGJJudrfRU5U+xCDZjxzZ4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NEqksdwq;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CB27606A31D
	for <iommu@lists.linux.dev>; Sun, 13 Dec 2026 00:56:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CB27606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NEqksdwq
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-ce1babf0ab1so58591a12.1
        for <iommu@lists.linux.dev>; Sat, 12 Dec 2026 16:56:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797123364; x=1797728164; darn=lists.linux.dev;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=zsJbjHv8QmFmb3uv91fcryEK4uhSKLPjYNcrAnRb4vU=;
        b=NEqksdwqFMN2j2VYcNizSLh6maqdm4szPE3LALl36wb8GoW4vSCGMWnU1UUq7zY6Wn
         k4Aa93LShU9VvbvCfAhiSNAcpVUc1oNLPalvr/V7aTcH4nWvaLFYqGJTH52ndZ5z/T8g
         GaHY/qCPkfLJ2gavaiWvAbKc0gDkIz7vtY1dqXCuRjGmyy2dFzfHoDU5n47vkWjpZt6O
         ElfnkPYK79uN2z2uhZ4JGUBSs4Mkxlmp0yvi/Wj/c/41H71ZCXOVpPGSTKhQrPRFUVeR
         yo2N4Ii5/cXQSqc7u59CGm0Zg4xPItSy3UAV4sBDicFNLQhd4ZNJZp7+D5JWXfENYCFP
         Tuew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797123364; x=1797728164;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zsJbjHv8QmFmb3uv91fcryEK4uhSKLPjYNcrAnRb4vU=;
        b=1KQwPKubx+ITS/OkdwuY2hbfrA0Jw8ha5icztuhkkcQ4P66S/9mXbNDPK7GH1+qaCl
         86DAIBvYnIFQen+fmnNEI7baTIQ+w9T6BOAPrMmfQurYnTm2rJaMT04GLrxCBB6u9TAm
         h9gpCEKiDuqW7PORMlx/SOddwTwJBM2+EQjQw4iiW5HojMt+ynRAvaROGwGY2W0fEL7F
         JZNWU2pym70d3tVQG51hD9Z6gTWUI3abXBMhAqKYzriXc6JbJpyru+EsAa//n+/mm2eh
         U7tdyp6BS6ci/+PSaBJzxIRUsp+evJlR2xTUOzfxLout0FW17Ku1KLFC/njeu3REWBZP
         ITJQ==
X-Forwarded-Encrypted: i=1; AL+hErFqWyO6+D5RDffz0DF51mWwbObDzmerG8L4ANipExAdMxg0Kk9JLDDQRhkXNYDK0JQ4s7mwWg==@lists.linux.dev
X-Gm-Message-State: AB4q+uEPOD5ofsOvNw1txQEMzarrGY7bYNcgX4hMDs6ho16V5znsTOBS
	i8GolkM5z+GuKLGwbFOLwdAqZnmynvlFoC1SpCAhDyx8nRbRwNz/MCd5
X-Gm-Gg: AZFdTZeko5YSINLpiSuemURAtzYycQuxjRz61Mm35J6qdc0qavpLnBBnJ/gHcrtReAS
	WxEaxfbhKa7U4uuc61jUgTXclXstzIbNSgpBJD4w8ZTmlTqBUn/8hZOkqCosm3Lm0yVJPWgYVev
	1KSGk6zuX2HlIOLMz3O/xFq2jU27gChLJ68UX2yEwSW1Rx4dTOuukmJKE0VGKL8SrGE3JhUGx8l
	jK44Q6uk4vP5ccfb1oSwoVS3Vhfet1icrvQK9BYza/fS9OL1bfL3dgVQ6loRhawNgrmew1sqdmU
	guYmIKU6IEVNZtR8NlSpAIK3+Q8Ry+fr9LCUCHpBCNXBqMMhujecY9Q8+DpZAHZgmhm48Zm9MjW
	IelCqfa4PEN7SWnswXNU/CTU9bB5rn4US9/4bAGt8b5xd1oyZLho4YfVdEnMh8s7nyNgJIqIsdI
	n5zXp+T7nZU5ohzkbIl+XPU650Arg6g6OLQv2s9dm5PAoLn+BtGCfmHIeVdQb9fZgAiGh8tbtM3
	EpQPDe2o0zn+M66jKpcyFnRFhfmSHubHm68bgZtZ8Q3b+lgK3KuQflD2Pdlk32hbHHcOzOuOemJ
	SwsaTEN1uNt8P1A9ABCGeRESG8VRkHYFskHWFiwhdHw9/Vz2
X-Received: by 2002:a17:90a:e70f:b0:3b0:9f53:e8a8 with SMTP id 98e67ed59e1d1-3b8ea00e80dmr1651850a91.52.1797123363837;
        Sat, 12 Dec 2026 16:56:03 -0800 (PST)
Received: from localhost.localdomain ([2a09:bac5:55f0:18be::277:27])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf4d7b7dsm10377833a91.11.2026.12.12.16.55.52
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 12 Dec 2026 16:56:03 -0800 (PST)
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
	linux-kernel@vger.kernel.org
Subject: [PATCH] mm/gup: check write access in memfd_pin_folios()
Date: Sun, 13 Dec 2026 08:55:48 +0800
Message-ID: <20261213005548.9685-1-dingf3ng@gmail.com>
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
Yiming, Keenan, are you still working on this? I did not find a v2. If you
have one, please ignore this patch.

Based on next-20261211. Tested in QEMU with the udmabuf and iommufd
selftests. The results are the same with and without the patch: udmabuf
passes tests 1 to 5 and then stops in the hugetlb test, and iommufd passes
236 tests, including all that map a file, and fails 5 (area_auto_iova in
four variants and reserved_overflow).

I also have a test case for each of the two, which check that a read-only
file is refused with EACCES. Both pass with the patch. I can send them to the
maintainers privately. The check for write seals in iommufd is not tested.

The check runs when the folios are pinned. From reading the code, an
IOMMU_IOAS_MAP_FILE on an IOAS without a domain still succeeds for a
read-only file, and the error comes when a domain is attached. If you prefer
the error in the ioctl, iommufd needs a check of its own as well.

Kernels before v6.11 have no memfd_pin_folios(), so udmabuf needs a
different patch there.

 drivers/dma-buf/udmabuf.c     |  3 ++-
 drivers/iommu/iommufd/pages.c |  6 +++++-
 include/linux/mm.h            |  6 +++++-
 mm/gup.c                      | 34 ++++++++++++++++++++++++++++++----
 4 files changed, 42 insertions(+), 7 deletions(-)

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
index 7187a3f..096fc54 100644
--- a/drivers/iommu/iommufd/pages.c
+++ b/drivers/iommu/iommufd/pages.c
@@ -836,6 +836,10 @@ static long pin_memfd_pages(struct pfn_reader_user *user, unsigned long start,
 	struct page **upages = user->upages;
 	unsigned long end = start + (npages << PAGE_SHIFT) - 1;
 	long nfolios = user->ufolios_len / sizeof(*user->ufolios);
+	unsigned int pin_flags = 0;
+
+	if (user->gup_flags & FOLL_WRITE)
+		pin_flags |= MEMFD_PIN_WRITE;
 
 	/*
 	 * todo: memfd_pin_folios should return the last pinned offset so
@@ -843,7 +847,7 @@ static long pin_memfd_pages(struct pfn_reader_user *user, unsigned long start,
 	 * if upages == NULL.
 	 */
 	nfolios = memfd_pin_folios(user->file, start, end, user->ufolios,
-				   nfolios, &offset);
+				   nfolios, &offset, pin_flags);
 	if (nfolios <= 0)
 		return nfolios;
 
diff --git a/include/linux/mm.h b/include/linux/mm.h
index f5c9519..b4323c8 100644
--- a/include/linux/mm.h
+++ b/include/linux/mm.h
@@ -3637,9 +3637,13 @@ long get_user_pages_unlocked(unsigned long start, unsigned long nr_pages,
 		    struct page **pages, unsigned int gup_flags);
 long pin_user_pages_unlocked(unsigned long start, unsigned long nr_pages,
 		    struct page **pages, unsigned int gup_flags);
+
+/* memfd_pin_folios(): the folios will be written to through the pins */
+#define MEMFD_PIN_WRITE		0x1
+
 long memfd_pin_folios(struct file *memfd, loff_t start, loff_t end,
 		      struct folio **folios, unsigned int max_folios,
-		      pgoff_t *offset);
+		      pgoff_t *offset, unsigned int pin_flags);
 bool file_is_memfd_compatible(struct file *file);
 int folio_add_pins(struct folio *folio, unsigned int pins);
 
diff --git a/mm/gup.c b/mm/gup.c
index ace9e68..2b73e8e 100644
--- a/mm/gup.c
+++ b/mm/gup.c
@@ -3606,6 +3606,7 @@ EXPORT_SYMBOL_GPL(file_is_memfd_compatible);
  * @folios:     array that receives pointers to the folios pinned
  * @max_folios: maximum number of entries in @folios
  * @offset:     the offset into the first folio
+ * @pin_flags:  MEMFD_PIN_WRITE if the folios will be written to, or 0
  *
  * Attempt to pin folios associated with a memfd in the contiguous range
  * [start, end]. Given that a memfd is either backed by shmem or hugetlb,
@@ -3620,13 +3621,17 @@ EXPORT_SYMBOL_GPL(file_is_memfd_compatible);
  * would be controlled by the userspace. This behavior is effectively the
  * same as using FOLL_LONGTERM with other GUP APIs.
  *
+ * With MEMFD_PIN_WRITE, the rules of a new shared writable mapping apply:
+ * @memfd must be open for writing (-EACCES) and must not be sealed against
+ * writing (-EPERM).
+ *
  * Returns number of folios pinned, which could be less than @max_folios
  * as it depends on the folio sizes that cover the range [start, end].
  * If no folios were pinned, it returns -errno.
  */
 long memfd_pin_folios(struct file *memfd, loff_t start, loff_t end,
 		      struct folio **folios, unsigned int max_folios,
-		      pgoff_t *offset)
+		      pgoff_t *offset, unsigned int pin_flags)
 {
 	unsigned int flags, nr_folios, nr_found;
 	unsigned int i, pgshift = PAGE_SHIFT;
@@ -3648,6 +3653,23 @@ long memfd_pin_folios(struct file *memfd, loff_t start, loff_t end,
 	if (end >= i_size_read(file_inode(memfd)))
 		return -EINVAL;
 
+	if (pin_flags & MEMFD_PIN_WRITE) {
+		int seals = memfd_get_seals(memfd);
+
+		if (!(memfd->f_mode & FMODE_WRITE))
+			return -EACCES;
+		if (seals > 0 && (seals & F_SEAL_FUTURE_WRITE))
+			return -EPERM;
+		/*
+		 * Fails if F_SEAL_WRITE is set, and keeps it from being added
+		 * until the folios are pinned. From then on memfd_add_seals()
+		 * sees the pins.
+		 */
+		ret = mapping_map_writable(memfd->f_mapping);
+		if (ret)
+			return ret;
+	}
+
 	if (is_file_hugepages(memfd)) {
 		h = hstate_file(memfd);
 		pgshift = huge_page_shift(h);
@@ -3745,11 +3767,15 @@ long memfd_pin_folios(struct file *memfd, loff_t start, loff_t end,
 		ret = check_and_migrate_movable_folios(nr_folios, folios);
 	} while (ret == -EAGAIN);
 
-	memalloc_pin_restore(flags);
-	return ret ? ret : nr_folios;
+	if (!ret)
+		ret = nr_folios;
+	goto out;
 err:
-	memalloc_pin_restore(flags);
 	unpin_folios(folios, nr_folios);
+out:
+	memalloc_pin_restore(flags);
+	if (pin_flags & MEMFD_PIN_WRITE)
+		mapping_unmap_writable(memfd->f_mapping);
 
 	return ret;
 }
-- 
2.56.1

