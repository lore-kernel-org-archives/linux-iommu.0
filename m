Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.119
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798011848;
	b=ZxYod2ytSwY9TdKHGO5TqEVjlzuycLzPsdNG68gEYbmmgJJxsyZWpJyJieCK91Oce9SI
	 nxRfrQJFu6DaVvXLX89nki87rptSqh7m06BNXiS0GFzUU+iF+/VqOryVoKxKFd+ji61Of
	 guybIC2t2JLoSBREWoTRTEPz69xTYL6OomGIh0AUeJKsDZa+f9yVkM8jfFqhOvMUF2Y2I
	 rwsGru4LY3xtgGe5CUeZ0OWjATKarPaAmHL/26ZorJIiyVtXNec31EhEoQOnwMKkbZXD4
	 aAHE8mgBFfqyMNFf/CDpWwe7YF67fnFdi8ML94O1OW/NCDSIwlfoxNj96aBIuYDDsUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798011848;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SU2w2Jgbq9TQzZthqTi4kBTHCeh1isOC58ugFkM+wkE=;
	b=DvQZBcTEge6rq3AhuFt3Ez0TkYcDKDDSUV/H5qbetcXB2QrdJyBFsCv1ZqGNcac99a8v
	 hQ4qcGH9kq4mPY0MysyjqOuNFHeJjesGfQTSYd1wpDmNOM7O8XC5yyHeXLI6sIJxx11vL
	 ik1xHzp3kC3CDzhRB32DXXW6doxic5787PkmHwELeFpaf6lON5Tife9J1sLjZ74yRiH+n
	 2hAObbxEqwwiSyOXwFAGWBuoPrXxabYyVoikB/pgOlEKRHohzME6688Dp82+lLOFIbsMc
	 uJ2Mu1z3hd4DveBxGFSr0FYDPaoNVpO0aMX6ITqw3AoZW9ZVbqPnazXcsks+QGlLWaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=oD9JCOoT;
	arc=none smtp.remote-ip=115.124.30.119
Received: from out30-119.freemail.mail.aliyun.com (out30-119.freemail.mail.aliyun.com [115.124.30.119])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29A21606A69A
	for <iommu@lists.linux.dev>; Wed, 23 Dec 2026 07:44:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29A21606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=oD9JCOoT
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1798011844; h=From:To:Subject:Date:Message-ID:MIME-Version;
	bh=SU2w2Jgbq9TQzZthqTi4kBTHCeh1isOC58ugFkM+wkE=;
	b=oD9JCOoTZdJ7TfODdChKKSzOLFSn16wnSpbqCkcuXlRShxoXX88d4koFTGFdY+f2MtBVykjUBRrml2gjGrx2leXqhpTxrOKUhWYdN/6HBIb87hORRAt3nm/VOo2mWVwR8nwbodjVkZ3ua3VkrW8t78sr7i3h+uxtnmanihp6smU=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R101e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033032031034;MF=jiangtianfeng@linux.alibaba.com;NM=1;PH=DS;RN=37;SR=0;TI=SMTPD_---0XIEc0mq_1798011841;
Received: from h68d07384.sqa.eu95.tbsite.net(mailfrom:jiangtianfeng@linux.alibaba.com fp:SMTPD_---0XIEc0mq_1798011841 cluster:ay36)
          by smtp.aliyun-inc.com;
          Wed, 23 Dec 2026 15:44:02 +0800
From: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
To: linux-pci@vger.kernel.org
Cc: Sourabh Jain <sourabhjain@linux.ibm.com>,
	"Oliver O'Halloran" <oohall@gmail.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Niklas Schnelle <schnelle@linux.ibm.com>,
	Gerd Bayer <gbayer@linux.ibm.com>,
	Alex Williamson <alex@shazbot.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Alex Deucher <alexander.deucher@amd.com>,
	Suraj Kandpal <suraj.kandpal@intel.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Shuai Xue <xueshuai@linux.alibaba.com>,
	Kevin Tian <kevin.tian@intel.com>,
	Simon Song <xinmengs@nvidia.com>,
	Manish Honap <mhonap@nvidia.com>,
	Matt Evans <mattev@meta.com>,
	linuxppc-dev@lists.ozlabs.org,
	linux-kernel@vger.kernel.org,
	iommu@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-s390@vger.kernel.org,
	kvm@vger.kernel.org,
	Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
Subject: [PATCH v3 6/9] PCI: Serialize public bridge resets with rescan/remove
Date: Wed, 23 Dec 2026 15:43:32 +0800
Message-ID: <20261223074336.1022834-7-jiangtianfeng@linux.alibaba.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261223074336.1022834-1-jiangtianfeng@linux.alibaba.com>
References: <20261223074336.1022834-1-jiangtianfeng@linux.alibaba.com>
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

A bridge's subordinate pointer and bus slots are protected by the
rescan/remove topology lock. Require that lock in pci_reset_bridge()
and acquire it in the public error-reset and try-reset wrappers.

Host-common and PowerNV normal-event paths use the locked entry point
added earlier, while AER and sysfs retain the public wrappers.

Signed-off-by: Jiangtian Feng <jiangtianfeng@linux.alibaba.com>
---
 drivers/pci/pci.c | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index ce385c9b0478..a1119444239d 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -5905,6 +5905,8 @@ static int pci_try_reset_bus(struct pci_bus *bus)
  * This function will first try to reset the slots on this bus if the method is
  * available. If slot reset is not available, this will fall back to a
  * secondary bus reset.
+ *
+ * Context: The caller must hold pci_rescan_remove_lock.
  */
 static int pci_reset_bridge(struct pci_dev *bridge, bool restore)
 {
@@ -5914,6 +5916,7 @@ static int pci_reset_bridge(struct pci_dev *bridge, bool restore)
 	unsigned int nr_slots = 0, i;
 	int ret = 0;
 
+	lockdep_assert_held(&pci_rescan_remove_lock);
 	bus = pci_bus_get(bridge->subordinate);
 	if (!bus)
 		return -ENOTTY;
@@ -5983,7 +5986,12 @@ static int pci_reset_bridge(struct pci_dev *bridge, bool restore)
  */
 int pci_bus_error_reset(struct pci_dev *bridge)
 {
-	return pci_reset_bridge(bridge, PCI_RESET_NO_RESTORE);
+	int rc;
+
+	pci_lock_rescan_remove();
+	rc = pci_reset_bridge(bridge, PCI_RESET_NO_RESTORE);
+	pci_unlock_rescan_remove();
+	return rc;
 }
 EXPORT_SYMBOL_GPL(pci_bus_error_reset);
 
@@ -5995,7 +6003,12 @@ int pci_bus_error_reset_locked(struct pci_dev *bridge)
 EXPORT_SYMBOL_GPL(pci_bus_error_reset_locked);
 int pci_try_reset_bridge(struct pci_dev *bridge)
 {
-	return pci_reset_bridge(bridge, PCI_RESET_RESTORE);
+	int rc;
+
+	pci_lock_rescan_remove();
+	rc = pci_reset_bridge(bridge, PCI_RESET_RESTORE);
+	pci_unlock_rescan_remove();
+	return rc;
 }
 
 /**
-- 
2.47.3

