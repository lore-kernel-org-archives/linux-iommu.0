Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797940875;
	b=bSYZ5h0cRavE/Jv0jkCafdXKgzdqTCv8FyA+b6LUPL8jg2wy32U+0s4ha5h8O7qG/50Q
	 SKTgeAL6NUJmZP7j7pFeIfsn+ljtdtb2eybAFsOnIWWVrXqo1HIfgWtwGu6KaT2beFnPb
	 c40R6qO06Hw3bZEOOUjpq8VEpcVVm6wDgwCnGldXR9vos4Nh40tHlGCGHGMg+5jqExvaV
	 SuWo3TGXnaUIyOtvniyZGn6hlXKgp4aLuahjOxNSoNJWJ8dGfff0M0yeED3eGzQrY0QYC
	 oeZjmjUWVktNnMG2nI0EeKMe4N8g4WlNTBlTYTaBHVfUhjZ7LjRAgBzrbAJ4CifzDdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797940875;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-CM-SenderInfo:
	 X-Coremail-Antispam;
	bh=WC3kTnLQhN3c3e0vwOhN6wpPGE+kAKj74E++U7pV9JI=;
	b=Ymz9adt9J3lb/1cKxShPi5ZXLMUOhPieJiTztlOCujpTS3mIaTsI3Quf20QosVxffWXm
	 Z1DMcf+xAEp7GkklXyFrZ8pAQW8UBgXh/hFcy4aafS8OHX1DjdMsL6C+0lM2/bb895Ppz
	 p3Euf5X6F7yhmYTXChXnYB+qfMkH8/Qy6MbGgpjOyEcK7bXJ+ELhqxmgnw5f6f3gepfNu
	 0KGyx3LDIjFBoOciEoALUMZa6XOr/xA9u3ZCxhUYgh2QR0/sDZ1pTK+FfdJLme3arxHtS
	 HacqTTOed4Y+OArEMpe+eJjQ/Wm+sza/2TPp/Eb1FSqB3r/+/5QTrqAYKKIJiW+ZEEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 2076F606A33A;
	Tue, 22 Dec 2026 12:01:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2076F606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [10.2.5.213])
	by gateway (Coremail) with SMTP id _____8BxuLWHZiprxTcrAA--.23916S3;
	Tue, 22 Dec 2026 20:01:11 +0800 (CST)
Received: from localhost.localdomain (unknown [127.0.0.1])
	by front1 (Coremail) with SMTP id qMiowJCxe86DZiprjVFAAA--.59352S5;
	Tue, 22 Dec 2026 20:01:10 +0800 (CST)
From: Bibo Mao <maobibo@loongson.cn>
To: Joerg Roedel <joro@8bytes.org>,
	Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	Huacai Chen <chenhuacai@kernel.org>
Cc: linux-kernel@vger.kernel.org,
	iommu@lists.linux.dev,
	loongarch@lists.linux.dev
Subject: [PATCH 3/5] iommu/loongarch: Add page table mapping support
Date: Tue, 22 Dec 2026 20:00:55 +0800
Message-Id: <20261222120057.2134283-4-maobibo@loongson.cn>
X-Mailer: git-send-email 2.39.3
In-Reply-To: <20261222120057.2134283-1-maobibo@loongson.cn>
References: <20261222120057.2134283-1-maobibo@loongson.cn>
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
X-CM-TRANSID:qMiowJCxe86DZiprjVFAAA--.59352S5
X-CM-SenderInfo: xpdruxter6z05rqj20fqof0/
X-Coremail-Antispam: 1Uk129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7KY7
	ZEXasCq-sGcSsGvfJ3UbIjqfuFe4nvWSU5nxnvy29KBjDU0xBIdaVrnUUvcSsGvfC2Kfnx
	nUUI43ZEXa7xR_UUUUUUUUU==

Add the page table walker and the map/unmap/iova_to_phys operations,
including huge page support and page table teardown.

Signed-off-by: Bibo Mao <maobibo@loongson.cn>
---
 drivers/iommu/loongarch/iommu.c | 308 +++++++++++++++++++++++++++++++-
 1 file changed, 307 insertions(+), 1 deletion(-)

diff --git a/drivers/iommu/loongarch/iommu.c b/drivers/iommu/loongarch/iommu.c
index d396dc94bd12..3ab7776541ce 100644
--- a/drivers/iommu/loongarch/iommu.c
+++ b/drivers/iommu/loongarch/iommu.c
@@ -261,6 +261,12 @@ static void loongarch_iommu_flush_iotlb_all(struct iommu_domain *domain)
 	spin_unlock(&ldomain->lock);
 }
 
+static void loongarch_iommu_iotlb_sync(struct iommu_domain *domain,
+				struct iommu_iotlb_gather *gather)
+{
+	loongarch_iommu_flush_iotlb_all(domain);
+}
+
 static void loongarch_domain_attach_dev(struct loongarch_iommu_info *info,
 					struct loongarch_iommu_dev_info *dev_data)
 {
@@ -371,6 +377,34 @@ static void loongarch_iommu_remove_domain(struct loongarch_iommu *iommu,
 	kfree(info);
 }
 
+static void loongarch_iommu_free_pagetable(void *pgdir, int level)
+{
+	int i;
+	unsigned long *ptep, *pgtable, pte;
+
+	if (level == IOMMU_PGDIR_LEVEL1) {
+		iommu_free_pages(pgdir);
+		return;
+	}
+
+	ptep = pgdir;
+	for (i = 0; i < IOMMU_PTRS_PER_LEVEL; i++, ptep++) {
+		pte = READ_ONCE(*ptep);
+		if (!iommu_pte_present(pte))
+			continue;
+
+		if (iommu_pte_huge(pte)) {
+			WRITE_ONCE(*ptep, 0);
+			continue;
+		}
+
+		pgtable = phys_to_virt(*ptep & IOMMU_PAGE_MASK);
+		loongarch_iommu_free_pagetable(pgtable, level - 1);
+		WRITE_ONCE(*ptep, 0);
+	}
+	iommu_free_pages(pgdir);
+}
+
 static struct iommu_domain *loongarch_iommu_domain_alloc(struct device *dev)
 {
 	struct loongarch_iommu_domain *domain;
@@ -442,7 +476,7 @@ static void loongarch_iommu_domain_free(struct iommu_domain *domain)
 		kfree(info);
 	}
 
-	iommu_free_pages(ldomain->pgd);
+	loongarch_iommu_free_pagetable(ldomain->pgd, IOMMU_LEVEL_MAX);
 	ldomain->pgd = NULL;
 	kfree(ldomain);
 }
@@ -650,6 +684,274 @@ static int loongarch_iommu_attach_dev(struct iommu_domain *domain, struct device
 	return 0;
 }
 
+static unsigned long *loongarch_iommu_get_ptep(void *pgdir, unsigned long vaddr, int level)
+{
+	int i;
+	unsigned long *ptep = NULL, *pgtable, pte;
+
+	pgtable = pgdir;
+	for (i = IOMMU_LEVEL_MAX - 1; i >= level; i--) {
+		ptep = iommu_pte_offset(pgtable, vaddr, i);
+		pte = READ_ONCE(*ptep);
+
+		/* vaddr is not mapped */
+		if (!iommu_pte_present(pte))
+			break;
+
+		if (iommu_pte_huge(pte))
+			break;
+
+		if (i == level)
+			break;
+
+		pgtable = phys_to_virt(pte & IOMMU_PAGE_MASK);
+	}
+
+	return ptep;
+}
+
+static int loongarch_iommu_alloc_pgdir(struct loongarch_iommu_domain *domain,
+				unsigned long *ptep, gfp_t gfp)
+{
+	void *addr;
+	unsigned long pte;
+
+	addr = iommu_alloc_pages_node_sz(domain->node, gfp, IOMMU_PAGE_SIZE);
+	if (!addr)
+		return -ENOMEM;
+
+	pte = virt_to_phys(addr) & IOMMU_PAGE_MASK;
+	pte |= IOMMU_PTE_RW;
+	/* update pdir entry after pte entry */
+	smp_wmb();
+	WRITE_ONCE(*ptep, pte);
+	return 0;
+}
+
+static int loongarch_iommu_split_huge(struct loongarch_iommu_domain *domain,
+				unsigned long *pdir, gfp_t gfp)
+{
+	unsigned long *ptep, pte;
+	void *addr;
+	int i;
+
+	addr = iommu_alloc_pages_node_sz(domain->node, gfp, IOMMU_PAGE_SIZE);
+	if (!addr)
+		return -ENOMEM;
+
+	pte = READ_ONCE(*pdir) & IOMMU_HPAGE_MASK;
+	pte |= IOMMU_PTE_RW;
+	ptep = (unsigned long *)addr;
+	for (i = 0; i < IOMMU_PTRS_PER_LEVEL; i++) {
+		WRITE_ONCE(*ptep, pte);
+		ptep++;
+		pte += IOMMU_PAGE_SIZE;
+	}
+
+	pte = virt_to_phys(addr) & IOMMU_PAGE_MASK;
+	pte |= IOMMU_PTE_RW;
+	/* update pdir entry after pte entry */
+	smp_wmb();
+	WRITE_ONCE(*pdir, pte);
+	return 0;
+}
+
+static size_t loongarch_iommu_vmap(struct loongarch_iommu_domain *domain, void *pgdir,
+				unsigned long start, unsigned long end,
+				phys_addr_t paddr, int level, gfp_t gfp)
+{
+	unsigned long next, old, step;
+	unsigned long pte, *ptep, *pgtable;
+	size_t size;
+	bool split, mkhuge, mayhuge;
+	int ret;
+
+	old = start;
+	level -= 1;
+	ptep = iommu_pte_offset(pgdir, start, level);
+	if (level == IOMMU_PGDIR_LEVEL0) {
+		do {
+			pte =  paddr | IOMMU_PTE_RW;
+			WRITE_ONCE(*ptep, pte);
+			ptep++;
+			start += IOMMU_PAGE_SIZE;
+			paddr += IOMMU_PAGE_SIZE;
+		} while (start < end);
+
+		return start - old;
+	}
+
+	if ((start ^ paddr) & (IOMMU_HPAGE_SIZE - 1))
+		mayhuge = false;
+	else
+		mayhuge = true;
+
+	do {
+		next = iommu_ptable_end(start, end, level);
+		step = next - start;
+		split = mkhuge = false;
+		pte = READ_ONCE(*ptep);
+		if (level == IOMMU_PGDIR_LEVEL1) {
+			if (mayhuge && !(step & (IOMMU_HPAGE_SIZE - 1))) {
+				if (!iommu_pte_present(pte) || iommu_pte_huge(pte))
+					mkhuge = true;
+			} else if (iommu_pte_present(pte) && iommu_pte_huge(pte))
+				split = true;
+		}
+
+		if (split) {
+			ret = loongarch_iommu_split_huge(domain, ptep, gfp);
+			if (ret < 0)
+				break;
+
+			pte = READ_ONCE(*ptep);
+		}
+
+		if (mkhuge) {
+			pte =  (paddr & IOMMU_HPAGE_MASK) | IOMMU_PTE_RW | IOMMU_PTE_HUGE;
+			WRITE_ONCE(*ptep, pte);
+		} else {
+			if (!iommu_pte_present(pte)) {
+				ret = loongarch_iommu_alloc_pgdir(domain, ptep, gfp);
+				if (ret < 0)
+					break;
+
+				pte = READ_ONCE(*ptep);
+			}
+
+			pgtable = phys_to_virt(pte & IOMMU_PAGE_MASK);
+			size = loongarch_iommu_vmap(domain, pgtable, start,
+						next, paddr, level, gfp);
+			if ((start + size) != next) {
+				start += size;
+				break;
+			}
+		}
+
+		ptep++;
+		paddr += step;
+		start = next;
+	} while (start < end);
+
+	return start - old;
+}
+
+static size_t loongarch_iommu_vunmap(struct loongarch_iommu_domain *domain, void *pgdir,
+				unsigned long start, unsigned long end, int level)
+{
+	unsigned long next, old;
+	unsigned long *ptep, *pgtable, pte;
+	size_t size;
+	int ret;
+
+	old = start;
+	level -= 1;
+	ptep = iommu_pte_offset(pgdir, start, level);
+	if (level == IOMMU_PGDIR_LEVEL0) {
+		do {
+			WRITE_ONCE(*ptep, 0);
+			ptep++;
+			start += IOMMU_PAGE_SIZE;
+		} while (start < end);
+		return start - old;
+	}
+
+	do {
+		next = iommu_ptable_end(start, end, level);
+		pte = READ_ONCE(*ptep);
+		if (!iommu_pte_present(pte))
+			continue;
+
+		if (iommu_pte_huge(pte) && (next - start) < IOMMU_HPAGE_SIZE) {
+			ret = loongarch_iommu_split_huge(domain, ptep, GFP_KERNEL_ACCOUNT);
+			if (ret < 0)
+				break;
+
+			/* reload PTE after split huge */
+			pte = READ_ONCE(*ptep);
+		}
+
+		if (iommu_pte_huge(pte))
+			WRITE_ONCE(*ptep, 0);
+		else {
+			pgtable = phys_to_virt(pte & IOMMU_PAGE_MASK);
+			size = loongarch_iommu_vunmap(domain, pgtable, start, next, level);
+			if ((start + size) != next) {
+				start += size;
+				break;
+			}
+
+			if (size == IOMMU_LEVEL_SIZE(level)) {
+				iommu_free_pages(pgtable);
+				WRITE_ONCE(*ptep, 0);
+			}
+		}
+	} while (ptep++, start = next, start < end);
+
+	return start - old;
+}
+
+static int loongarch_iommu_map_pages(struct iommu_domain *domain, unsigned long iova,
+				phys_addr_t paddr, size_t pgsize,
+				size_t pgcount, int prot, gfp_t gfp,
+				size_t *mapped)
+{
+	struct loongarch_iommu_domain *ldomain = to_loongarch_iommu_domain(domain);
+	size_t len = pgsize * pgcount, map_size;
+
+	paddr &= IOMMU_PAGE_MASK;
+	map_size = loongarch_iommu_vmap(ldomain, ldomain->pgd, iova,
+					iova + len, paddr, IOMMU_LEVEL_MAX,
+					gfp);
+	if (map_size != len)
+		return -EFAULT;
+
+	if (mapped)
+		*mapped = len;
+
+	return 0;
+}
+
+static size_t loongarch_iommu_unmap_pages(struct iommu_domain *domain,
+				unsigned long iova, size_t pgsize,
+				size_t pgcount,
+				struct iommu_iotlb_gather *gather)
+{
+	struct loongarch_iommu_domain *ldomain = to_loongarch_iommu_domain(domain);
+	size_t len = pgsize * pgcount, unmap_len;
+
+	unmap_len = loongarch_iommu_vunmap(ldomain, ldomain->pgd, iova, iova + len,
+					IOMMU_LEVEL_MAX);
+	return unmap_len;
+}
+
+static phys_addr_t loongarch_iommu_iova_to_phys(struct iommu_domain *domain,
+						dma_addr_t vaddr)
+{
+	struct loongarch_iommu_domain *ldomain = to_loongarch_iommu_domain(domain);
+	phys_addr_t phys;
+	unsigned long page_size, page_mask;
+	unsigned long *ptep, pte;
+
+	ptep = loongarch_iommu_get_ptep(ldomain->pgd, vaddr, IOMMU_PGDIR_LEVEL0);
+	pte = READ_ONCE(*ptep);
+
+	if (!iommu_pte_present(pte))
+		return 0;
+
+	if (iommu_pte_huge(pte)) {
+		page_size = IOMMU_HPAGE_SIZE;
+		page_mask = IOMMU_HPAGE_MASK;
+	} else {
+		page_size = IOMMU_PAGE_SIZE;
+		page_mask = IOMMU_PAGE_MASK;
+	}
+
+	phys = pte & page_mask;
+	phys |= vaddr & (page_size - 1);
+	return phys;
+}
+
 static int loongarch_iommu_def_domain_type(struct device *dev)
 {
 	return IOMMU_DOMAIN_IDENTITY;
@@ -739,7 +1041,11 @@ static const struct iommu_ops loongarch_iommu_ops = {
 	.owner = THIS_MODULE,
 	.default_domain_ops = &(const struct iommu_domain_ops) {
 		.attach_dev	 = loongarch_iommu_attach_dev,
+		.map_pages	 = loongarch_iommu_map_pages,
+		.unmap_pages	 = loongarch_iommu_unmap_pages,
+		.iova_to_phys	 = loongarch_iommu_iova_to_phys,
 		.flush_iotlb_all = loongarch_iommu_flush_iotlb_all,
+		.iotlb_sync	 = loongarch_iommu_iotlb_sync,
 		.free		 = loongarch_iommu_domain_free,
 	}
 };
-- 
2.39.3

